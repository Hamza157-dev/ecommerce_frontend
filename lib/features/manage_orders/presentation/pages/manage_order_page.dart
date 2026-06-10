import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_user/core/themes/app_colors.dart';
import 'package:ecommerce_user/features/manage_orders/presentation/bloc/provider_order_bloc.dart';
import 'package:ecommerce_user/features/manage_orders/presentation/bloc/provider_order_event.dart';
import 'package:ecommerce_user/features/manage_orders/presentation/bloc/provider_order_state.dart';
import 'package:ecommerce_user/features/orders/data/models/update_order_status_request.dart';
import 'package:ecommerce_user/features/orders/domain/entities/order_entity.dart';
import 'package:ecommerce_user/features/orders/domain/entities/order_item_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ManageOrderPage extends StatefulWidget {
  const ManageOrderPage({super.key});

  @override
  State<ManageOrderPage> createState() => _ManageOrderPageState();
}

class _ManageOrderPageState extends State<ManageOrderPage> {
  @override
  void initState() {
    super.initState();
    context.read<ProviderOrderBloc>().add(const LoadMyOrders());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text('Manage orders'),
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back, size: 20),
        ),
      ),
      body: BlocConsumer<ProviderOrderBloc, ProviderOrderState>(
        listener: (context, state) {
          state.whenOrNull(
            orderUpdated: (_) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Order updated')),
              );
              context.read<ProviderOrderBloc>().add(const LoadMyOrders());
            },
            error: (msg) => ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(msg))),
          );
        },
        builder: (context, state) => state.when(
          initial: () => const SizedBox.shrink(),
          loading: () => const _LoadingState(),
          ordersLoaded: (orders) => orders.isEmpty
              ? const _EmptyState()
              : _OrderList(orders: orders),
          orderLoaded: (order) => _OrderDetail(order: order),
          orderUpdated: (order) {
            WidgetsBinding.instance.addPostFrameCallback(
              (_) => context.read<ProviderOrderBloc>().add(const LoadMyOrders()),
            );
            return _OrderDetail(order: order);
          },
          error: (msg) => _ErrorState(message: msg),
        ),
      ),
    );
  }
}

// ── Order List ────────────────────────────────────────────────────────────────

class _OrderList extends StatelessWidget {
  final List<OrderEntity> orders;
  const _OrderList({required this.orders});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.amberClay,
      onRefresh: () async =>
          context.read<ProviderOrderBloc>().add(const LoadMyOrders()),
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        itemCount: orders.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (_, i) => _OrderListCard(
          key: ValueKey(orders[i].id),
          order: orders[i],
        ),
      ),
    );
  }
}

class _OrderListCard extends StatelessWidget {
  final OrderEntity order;
  const _OrderListCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = _statusColors(order.status);

    return GestureDetector(
      onTap: () =>
          context.read<ProviderOrderBloc>().add(LoadOrderById(id: order.id)),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cream,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.sand, width: 0.5),
        ),
        child: Row(
          children: [
            // Status dot
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(color: bg, shape: BoxShape.circle),
              child: Icon(Icons.receipt_long_outlined, size: 20, color: fg),
            ),
            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '#${order.id.substring(0, 8).toUpperCase()}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.espresso,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  if (order.user != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      order.user!.fullName,
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: AppColors.muted),
                    ),
                  ],
                ],
              ),
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                _StatusBadge(status: order.status, bg: bg, fg: fg),
                const SizedBox(height: 4),
                Text(
                  '\$${order.finalTotal.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.espresso,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),

            const SizedBox(width: 4),
            const Icon(Icons.chevron_right, size: 18, color: AppColors.muted),
          ],
        ),
      ),
    );
  }
}

// ── Order Detail ──────────────────────────────────────────────────────────────

class _OrderDetail extends StatelessWidget {
  final OrderEntity order;
  const _OrderDetail({required this.order});

  List<String> get _nextStatuses {
    switch (order.status.toLowerCase()) {
      case 'pending':
        return ['paid', 'cancelled'];
      case 'paid':
        return ['shipped', 'cancelled'];
      case 'shipped':
        return ['delivered'];
      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = _statusColors(order.status);
    final canUpdate =
        order.status != 'cancelled' && order.status != 'delivered';

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          _SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '#${order.id.substring(0, 8).toUpperCase()}',
                        style:
                            Theme.of(context).textTheme.displaySmall?.copyWith(
                                  color: AppColors.espresso,
                                ),
                      ),
                    ),
                    _StatusBadge(status: order.status, bg: bg, fg: fg),
                  ],
                ),
                if (order.user != null) ...[
                  const SizedBox(height: 12),
                  const Divider(
                      height: 1, thickness: 0.5, color: AppColors.sand),
                  const SizedBox(height: 12),
                  _InfoRow(label: 'Customer', value: order.user!.fullName),
                  _InfoRow(label: 'Email', value: order.user!.email),
                ],
                const SizedBox(height: 4),
                _InfoRow(label: 'Payment', value: order.paymentMethod),
                _InfoRow(label: 'Address', value: order.shippingAddress),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Items
          _SectionLabel(
              '${order.items.length} ${order.items.length == 1 ? 'item' : 'items'}'),
          const SizedBox(height: 10),
          ...order.items.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _OrderItemCard(key: ValueKey(item.productId), item: item),
              )),

          const SizedBox(height: 4),

          // Price summary
          _SectionCard(
            child: Column(
              children: [
                _PriceRow(label: 'Subtotal',
                    value: '\$${order.totalPrice.toStringAsFixed(2)}'),
                _PriceRow(label: 'Shipping',
                    value: '\$${order.shippingPrice.toStringAsFixed(2)}'),
                _PriceRow(
                    label: 'Tax', value: '\$${order.tax.toStringAsFixed(2)}'),
                if (order.discount > 0)
                  _PriceRow(
                      label: 'Discount',
                      value: '-\$${order.discount.toStringAsFixed(2)}',
                      valueColor: AppColors.successText),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 8),
                  child:
                      Divider(height: 1, thickness: 0.5, color: AppColors.sand),
                ),
                _PriceRow(
                  label: 'Total',
                  value: '\$${order.finalTotal.toStringAsFixed(2)}',
                  bold: true,
                ),
              ],
            ),
          ),

          if (canUpdate) ...[
            const SizedBox(height: 14),
            const _SectionLabel('Update status'),
            const SizedBox(height: 10),
            ..._nextStatuses.map((s) => Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: _StatusActionButton(
                    status: s,
                    orderId: order.id,
                  ),
                )),
          ],
        ],
      ),
    );
  }
}

class _StatusActionButton extends StatelessWidget {
  final String status;
  final String orderId;
  const _StatusActionButton({required this.status, required this.orderId});

  bool get _isDanger => status == 'cancelled';

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: _isDanger
          ? OutlinedButton(
              onPressed: () =>
                  context.read<ProviderOrderBloc>().add(UpdateOrderStatus(
                        id: orderId,
                        request: UpdateOrderStatusRequest(status: status),
                      )),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.dangerText,
                side: BorderSide(
                    color: AppColors.dangerText.withValues(alpha: 0.5)),
              ),
              child: Text(
                  'Mark as ${status[0].toUpperCase()}${status.substring(1)}'),
            )
          : ElevatedButton(
              onPressed: () =>
                  context.read<ProviderOrderBloc>().add(UpdateOrderStatus(
                        id: orderId,
                        request: UpdateOrderStatusRequest(status: status),
                      )),
              child: Text(
                  'Mark as ${status[0].toUpperCase()}${status.substring(1)}'),
            ),
    );
  }
}

// ── Order Item Card ───────────────────────────────────────────────────────────

class _OrderItemCard extends StatelessWidget {
  final OrderItemEntity item;
  const _OrderItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final hasImage = item.productSnapshot.image.isNotEmpty;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.sand, width: 0.5),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: 56,
              height: 56,
              color: AppColors.linen,
              child: hasImage
                  ? CachedNetworkImage(
                      imageUrl: item.productSnapshot.image.first,
                      fit: BoxFit.cover,
                      placeholder: (_, _) => const _ImgPlaceholder(),
                      errorWidget: (_, _, _) => const _ImgPlaceholder(),
                    )
                  : const _ImgPlaceholder(),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.productSnapshot.name,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.espresso,
                        fontWeight: FontWeight.w500,
                      ),
                ),
                const SizedBox(height: 4),
                Wrap(spacing: 6, children: [
                  if (item.selectedSize != null)
                    _MiniChip(label: item.selectedSize!),
                  if (item.selectedColor != null)
                    _MiniChip(label: item.selectedColor!),
                  _MiniChip(label: 'x${item.quantity}'),
                ]),
              ],
            ),
          ),
          Text(
            '\$${item.priceAtPurchase.toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.espresso,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}

// ── Shared Widgets ────────────────────────────────────────────────────────────

class _SectionCard extends StatelessWidget {
  final Widget child;
  const _SectionCard({required this.child});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.linen,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.sand, width: 0.5),
      ),
      child: child,
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);
  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: Theme.of(context)
            .textTheme
            .labelLarge
            ?.copyWith(color: AppColors.muted, letterSpacing: 0.5));
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 76,
            child: Text(label,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: AppColors.muted)),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(value,
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: AppColors.espresso)),
          ),
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;
  final Color? valueColor;
  const _PriceRow(
      {required this.label,
      required this.value,
      this.bold = false,
      this.valueColor});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.muted,
                    fontWeight: bold ? FontWeight.w600 : null,
                  )),
          Text(value,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: valueColor ?? AppColors.espresso,
                    fontWeight: bold ? FontWeight.w600 : null,
                  )),
        ],
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String status;
  final Color bg;
  final Color fg;
  const _StatusBadge(
      {required this.status, required this.bg, required this.fg});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20)),
      child: Text(
        status[0].toUpperCase() + status.substring(1),
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: fg),
      ),
    );
  }
}

class _MiniChip extends StatelessWidget {
  final String label;
  const _MiniChip({required this.label});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.linen,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.sand, width: 0.5),
      ),
      child: Text(label,
          style: const TextStyle(
              fontSize: 10, color: AppColors.bark, fontWeight: FontWeight.w400)),
    );
  }
}

class _ImgPlaceholder extends StatelessWidget {
  const _ImgPlaceholder();
  @override
  Widget build(BuildContext context) => const Center(
        child: Icon(Icons.shopping_bag_outlined, size: 22, color: AppColors.sand),
      );
}

// ── States ────────────────────────────────────────────────────────────────────

class _LoadingState extends StatelessWidget {
  const _LoadingState();
  @override
  Widget build(BuildContext context) => const Center(
        child: CircularProgressIndicator(
            strokeWidth: 2, color: AppColors.amberClay),
      );
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.receipt_long_outlined,
              size: 48, color: AppColors.sand),
          const SizedBox(height: 12),
          Text('No orders yet',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.muted)),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  const _ErrorState({required this.message});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.wifi_off_outlined,
                size: 40, color: AppColors.sand),
            const SizedBox(height: 12),
            Text(message,
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColors.muted)),
            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: () => context
                  .read<ProviderOrderBloc>()
                  .add(const LoadMyOrders()),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Helpers ───────────────────────────────────────────────────────────────────

(Color, Color) _statusColors(String status) {
  switch (status.toLowerCase()) {
    case 'pending':
      return (AppColors.warningBg, AppColors.warningText);
    case 'paid':
      return (AppColors.successBg, AppColors.successText);
    case 'shipped':
      return (AppColors.linen, AppColors.amberClay);
    case 'delivered':
      return (AppColors.successBg, AppColors.successText);
    case 'cancelled':
      return (AppColors.dangerBg, AppColors.dangerText);
    default:
      return (AppColors.linen, AppColors.muted);
  }
}
