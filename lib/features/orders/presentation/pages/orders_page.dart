import 'package:ecommerce_user/core/routes/routes_names.dart';
import 'package:ecommerce_user/core/themes/app_colors.dart';
import 'package:ecommerce_user/features/orders/domain/entities/order_entity.dart';
import 'package:ecommerce_user/features/orders/presentation/bloc/order_bloc.dart';
import 'package:ecommerce_user/features/orders/presentation/bloc/order_event.dart';
import 'package:ecommerce_user/features/orders/presentation/bloc/order_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class OrdersPage extends StatefulWidget {
  const OrdersPage({super.key});

  @override
  State<OrdersPage> createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage> {
  String _selectedFilter = 'all';

  static const _filters = ['all', 'pending', 'paid', 'shipped', 'delivered', 'cancelled'];

  @override
  void initState() {
    super.initState();
    context.read<OrderBloc>().add(const OrderEvent.getOrders());
  }

  List<OrderEntity> _filtered(List<OrderEntity> orders) {
    if (_selectedFilter == 'all') return orders;
    return orders.where((o) => o.status.toLowerCase() == _selectedFilter).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text('My orders'),
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back, size: 20),
        ),
      ),
      body: BlocConsumer<OrderBloc, OrderState>(
        listener: (context, state) {
          state.maybeWhen(
            success: (message) {
              if (message != null) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(message)));
              }
            },
            error: (message) => ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(message))),
            orElse: () {},
          );
        },
        builder: (context, state) => state.maybeWhen(
          loading: () => const _LoadingState(),
          loaded: (orders) {
            final visible = _filtered(orders);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Filter chips
                _FilterBar(
                  filters: _filters,
                  selected: _selectedFilter,
                  onSelect: (f) => setState(() => _selectedFilter = f),
                  orders: orders,
                ),

                // List
                Expanded(
                  child: visible.isEmpty
                      ? const _EmptyState()
                      : RefreshIndicator(
                          color: AppColors.amberClay,
                          onRefresh: () async => context
                              .read<OrderBloc>()
                              .add(const OrderEvent.getOrders()),
                          child: ListView.separated(
                            padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
                            itemCount: visible.length,
                            separatorBuilder: (_, _) => const SizedBox(height: 10),
                            itemBuilder: (_, i) => _OrderCard(
                              key: ValueKey(visible[i].id),
                              order: visible[i],
                            ),
                          ),
                        ),
                ),
              ],
            );
          },
          error: (message) => _ErrorState(message: message),
          orElse: () => const SizedBox.shrink(),
        ),
      ),
    );
  }
}

// ── Filter Bar ───────────────────────────────────────────────────────────────

class _FilterBar extends StatelessWidget {
  final List<String> filters;
  final String selected;
  final ValueChanged<String> onSelect;
  final List<OrderEntity> orders;

  const _FilterBar({
    required this.filters,
    required this.selected,
    required this.onSelect,
    required this.orders,
  });

  int _count(String filter) => filter == 'all'
      ? orders.length
      : orders.where((o) => o.status.toLowerCase() == filter).length;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: filters.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final f = filters[i];
          final isSelected = f == selected;
          final count = _count(f);
          return GestureDetector(
            onTap: () => onSelect(f),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.bark : AppColors.linen,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: isSelected ? AppColors.bark : AppColors.sand,
                  width: 0.5,
                ),
              ),
              child: Text(
                '${_label(f)} ${count > 0 ? '($count)' : ''}',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: isSelected ? AppColors.parchment : AppColors.bark,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  String _label(String f) => f == 'all'
      ? 'All'
      : f[0].toUpperCase() + f.substring(1);
}

// ── Order Card ────────────────────────────────────────────────────────────────

class _OrderCard extends StatelessWidget {
  final OrderEntity order;
  const _OrderCard({super.key, required this.order});

  bool get _canCancel =>
      order.status == 'pending' || order.status == 'paid';

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = _statusColors(order.status);

    return GestureDetector(
      onTap: () => context.push(RoutesNames.orderDetails, extra: order),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.cream,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.sand, width: 0.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top row: order ref + status badge
            Row(
              children: [
                Expanded(
                  child: Text(
                    '#${order.id.substring(0, 8).toUpperCase()}',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.espresso,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
                _StatusBadge(status: order.status, bg: bg, fg: fg),
              ],
            ),

            const SizedBox(height: 10),

            // Date + items
            Row(
              children: [
                const Icon(Icons.calendar_today_outlined,
                    size: 13, color: AppColors.muted),
                const SizedBox(width: 4),
                Text(
                  order.createdAt != null
                      ? _fmt(order.createdAt!)
                      : '—',
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppColors.muted),
                ),
                const SizedBox(width: 14),
                const Icon(Icons.inventory_2_outlined,
                    size: 13, color: AppColors.muted),
                const SizedBox(width: 4),
                Text(
                  '${order.items.length} ${order.items.length == 1 ? 'item' : 'items'}',
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppColors.muted),
                ),
              ],
            ),

            const SizedBox(height: 10),
            const Divider(height: 1, thickness: 0.5, color: AppColors.sand),
            const SizedBox(height: 10),

            // Total + cancel
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Total',
                      style: Theme.of(context)
                          .textTheme
                          .bodySmall
                          ?.copyWith(color: AppColors.muted),
                    ),
                    Text(
                      '\$${order.finalTotal.toStringAsFixed(2)}',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.espresso,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ],
                ),
                if (order.discount > 0) ...[
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: AppColors.successBg,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      '-\$${order.discount.toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: AppColors.successText,
                      ),
                    ),
                  ),
                ],
                const Spacer(),
                if (_canCancel)
                  GestureDetector(
                    onTap: () => _showCancelDialog(context),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.dangerBg,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                            color: AppColors.dangerText.withValues(alpha: 0.3),
                            width: 0.5),
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: AppColors.dangerText,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showCancelDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.cream,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Text('Cancel order?'),
        content: const Text('This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Keep order'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<OrderBloc>().add(
                    OrderEvent.cancelOrder(orderId: order.id),
                  );
            },
            style: TextButton.styleFrom(
              foregroundColor: AppColors.dangerText,
            ),
            child: const Text('Cancel order'),
          ),
        ],
      ),
    );
  }

  String _fmt(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
}

class _StatusBadge extends StatelessWidget {
  final String status;
  final Color bg;
  final Color fg;

  const _StatusBadge({
    required this.status,
    required this.bg,
    required this.fg,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status[0].toUpperCase() + status.substring(1),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: fg,
        ),
      ),
    );
  }
}

// ── States ────────────────────────────────────────────────────────────────────

class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(
          strokeWidth: 2, color: AppColors.amberClay),
    );
  }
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
          Text('No orders here',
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
            const Icon(Icons.wifi_off_outlined, size: 40, color: AppColors.sand),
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
                  .read<OrderBloc>()
                  .add(const OrderEvent.getOrders()),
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
