import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_user/core/di/injection_container.dart';
import 'package:ecommerce_user/core/routes/routes_names.dart';
import 'package:ecommerce_user/core/services/error_display_service.dart';
import 'package:ecommerce_user/core/themes/app_colors.dart';
import 'package:ecommerce_user/features/orders/domain/entities/order_entity.dart';
import 'package:ecommerce_user/features/orders/domain/entities/order_item_entity.dart';
import 'package:ecommerce_user/features/orders/domain/repositories/order_repository.dart';
import 'package:ecommerce_user/features/reviews/domain/entities/review_entity.dart';
import 'package:ecommerce_user/features/reviews/presentation/bloc/review_bloc.dart';
import 'package:ecommerce_user/features/reviews/presentation/bloc/review_event.dart';
import 'package:ecommerce_user/features/reviews/presentation/bloc/review_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';

class OrderDetailsPage extends StatefulWidget {
  final OrderEntity order;
  const OrderDetailsPage({super.key, required this.order});

  @override
  State<OrderDetailsPage> createState() => _OrderDetailsPageState();
}

class _OrderDetailsPageState extends State<OrderDetailsPage> {
  bool _invoiceDownloading = false;

  OrderEntity get _o => widget.order;

  @override
  void initState() {
    super.initState();
    context.read<ReviewBloc>().add(const ReviewEvent.getMyReviews());
  }

  Future<void> _downloadInvoice() async {
    if (_invoiceDownloading) return;
    setState(() => _invoiceDownloading = true);
    try {
      final bytes = await sl<OrderRepository>().getOrderInvoice(_o.id);
      final dir = await getTemporaryDirectory();
      final file = File('${dir.path}/invoice-${_o.id}.pdf');
      await file.writeAsBytes(bytes);
      final result = await OpenFilex.open(file.path);
      if (!mounted) return;
      if (result.type != ResultType.done) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Invoice saved: ${file.path}')));
      }
    } catch (e) {
      if (!mounted) return;
      sl<ErrorDisplayService>().showError(e);
    } finally {
      if (mounted) setState(() => _invoiceDownloading = false);
    }
  }

  bool _hasUnreviewed(List<ReviewEntity> reviews) {
    final reviewed = reviews
        .where((r) => r.orderId == _o.id)
        .map((r) => r.productId)
        .toSet();
    return _o.items.any((i) => !reviewed.contains(i.productId));
  }

  @override
  Widget build(BuildContext context) {
    final isDelivered = _o.status.toLowerCase() == 'delivered';
    final isPendingNonCash = _o.status.toLowerCase() == 'pending' &&
        _o.paymentMethod.toLowerCase() != 'cash_on_delivery';
    final (statusBg, statusFg) = _statusColors(_o.status);

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: Column(
        children: [
          Expanded(
            child: CustomScrollView(
              slivers: [
                // ── Header ─────────────────────────────────────────────────
                SliverToBoxAdapter(
                  child: SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          IconButton(
                            onPressed: () => context.pop(),
                            icon: const Icon(Icons.arrow_back, size: 20),
                            style: IconButton.styleFrom(
                              backgroundColor: AppColors.linen,
                              padding: const EdgeInsets.all(8),
                              minimumSize: const Size(36, 36),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Order details',
                                      style: Theme.of(context)
                                          .textTheme
                                          .displayLarge
                                          ?.copyWith(color: AppColors.espresso),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '#${_o.id.substring(0, 8).toUpperCase()}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(color: AppColors.muted),
                                    ),
                                  ],
                                ),
                              ),
                              _StatusBadge(
                                  status: _o.status, bg: statusBg, fg: statusFg),
                            ],
                          ),
                          const SizedBox(height: 24),

                          // ── Status timeline ─────────────────────────────
                          if (_o.status.toLowerCase() != 'cancelled')
                            _StatusTimeline(status: _o.status),

                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ),
                ),

                // ── Items ───────────────────────────────────────────────────
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _SectionLabel(
                            text: 'Items (${_o.items.length})'),
                        const SizedBox(height: 10),
                        ..._o.items.map((item) => Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: _OrderItemCard(item: item),
                            )),
                        const SizedBox(height: 8),

                        // ── Shipping ────────────────────────────────────────
                        const _SectionLabel(text: 'Shipping'),
                        const SizedBox(height: 10),
                        _InfoTable(children: [
                          _InfoRow(label: 'Address', value: _o.shippingAddress),
                          _InfoRow(
                            label: 'Payment',
                            value: _o.paymentMethod
                                .replaceAll('_', ' ')
                                .toLowerCase()
                                .split(' ')
                                .map((w) => w[0].toUpperCase() + w.substring(1))
                                .join(' '),
                          ),
                          if (_o.trackingNumber != null)
                            _InfoRow(
                                label: 'Tracking',
                                value: _o.trackingNumber!),
                        ]),
                        const SizedBox(height: 20),

                        // ── Price breakdown ─────────────────────────────────
                        const _SectionLabel(text: 'Price breakdown'),
                        const SizedBox(height: 10),
                        _PriceCard(order: _o),
                        const SizedBox(height: 20),

                        // ── Order notes ─────────────────────────────────────
                        if (_o.orderNotes != null &&
                            _o.orderNotes!.isNotEmpty) ...[
                          const _SectionLabel(text: 'Notes'),
                          const SizedBox(height: 10),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: AppColors.linen,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                  color: AppColors.sand, width: 0.5),
                            ),
                            child: Text(
                              _o.orderNotes!,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(color: AppColors.bark),
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],

                        // ── Dates ───────────────────────────────────────────
                        const _SectionLabel(text: 'Timeline'),
                        const SizedBox(height: 10),
                        _InfoTable(children: [
                          _InfoRow(
                            label: 'Ordered',
                            value: _o.createdAt != null
                                ? _fmt(_o.createdAt!)
                                : '—',
                          ),
                          if (_o.updatedAt != null)
                            _InfoRow(
                              label: 'Updated',
                              value: _fmt(_o.updatedAt!),
                            ),
                        ]),

                        const SizedBox(height: 32),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Action bar ───────────────────────────────────────────────────
          BlocBuilder<ReviewBloc, ReviewState>(
            builder: (context, reviewState) {
              final showReview = isDelivered &&
                  reviewState.maybeWhen(
                    loaded: (reviews, _) => _hasUnreviewed(reviews),
                    orElse: () => true,
                  );

              if (!isDelivered && !isPendingNonCash && !showReview) {
                return const SizedBox.shrink();
              }

              return _ActionBar(
                isDelivered: isDelivered,
                isPendingNonCash: isPendingNonCash,
                showReview: showReview,
                invoiceDownloading: _invoiceDownloading,
                onDownloadInvoice: _downloadInvoice,
                onPayNow: () => context.push(RoutesNames.payment, extra: _o),
                onReview: () =>
                    context.push(RoutesNames.createReview, extra: _o),
              );
            },
          ),
        ],
      ),
    );
  }
}

// ── Status Timeline ──────────────────────────────────────────────────────────

class _StatusTimeline extends StatelessWidget {
  final String status;
  const _StatusTimeline({required this.status});

  static const _steps = ['pending', 'paid', 'shipped', 'delivered'];

  int get _currentIndex {
    final idx = _steps.indexOf(status.toLowerCase());
    return idx == -1 ? 0 : idx;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(_steps.length * 2 - 1, (i) {
        if (i.isOdd) {
          // connector
          final stepIndex = (i + 1) ~/ 2;
          final reached = stepIndex <= _currentIndex;
          return Expanded(
            child: Container(
              height: 2,
              color: reached ? AppColors.amberClay : AppColors.sand,
            ),
          );
        }
        // dot
        final stepIndex = i ~/ 2;
        final reached = stepIndex <= _currentIndex;
        final isCurrent = stepIndex == _currentIndex;
        return Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: reached ? AppColors.amberClay : AppColors.cream,
                border: Border.all(
                  color: reached ? AppColors.amberClay : AppColors.sand,
                  width: isCurrent ? 2 : 1,
                ),
              ),
              child: reached
                  ? const Icon(Icons.check, size: 11, color: AppColors.parchment)
                  : null,
            ),
            const SizedBox(height: 4),
            Text(
              _steps[stepIndex][0].toUpperCase() +
                  _steps[stepIndex].substring(1),
              style: TextStyle(
                fontSize: 10,
                fontWeight:
                    isCurrent ? FontWeight.w600 : FontWeight.w400,
                color: reached ? AppColors.espresso : AppColors.muted,
              ),
            ),
          ],
        );
      }),
    );
  }
}

// ── Order Item Card ───────────────────────────────────────────────────────────

class _OrderItemCard extends StatelessWidget {
  final OrderItemEntity item;
  const _OrderItemCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.sand, width: 0.5),
      ),
      child: Row(
        children: [
          // Image
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: item.productSnapshot.image.isNotEmpty
                ? CachedNetworkImage(
                    imageUrl: item.productSnapshot.image.first,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                    placeholder: (_, _) => const _ImgPlaceholder(),
                    errorWidget: (_, _, _) => const _ImgPlaceholder(),
                  )
                : const _ImgPlaceholder(),
          ),
          const SizedBox(width: 12),

          // Info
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
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 6,
                  children: [
                    if (item.selectedSize != null)
                      _MiniChip(label: item.selectedSize!),
                    if (item.selectedColor != null)
                      _MiniChip(label: item.selectedColor!),
                    _MiniChip(label: 'Qty ${item.quantity}'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),

          Text(
            '\$${item.priceAtPurchase.toStringAsFixed(2)}',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.espresso,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}

class _ImgPlaceholder extends StatelessWidget {
  const _ImgPlaceholder();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: 60,
      height: 60,
      child: ColoredBox(
        color: AppColors.linen,
        child: Center(
          child: Icon(Icons.image_outlined, size: 24, color: AppColors.sand),
        ),
      ),
    );
  }
}

// ── Price Card ────────────────────────────────────────────────────────────────

class _PriceCard extends StatelessWidget {
  final OrderEntity order;
  const _PriceCard({required this.order});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.linen,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.sand, width: 0.5),
      ),
      child: Column(
        children: [
          _PriceRow(label: 'Subtotal', value: '\$${order.totalPrice.toStringAsFixed(2)}'),
          if (order.discount > 0)
            _PriceRow(
              label: 'Discount',
              value: '-\$${order.discount.toStringAsFixed(2)}',
              valueColor: AppColors.successText,
            ),
          if (order.shippingPrice > 0)
            _PriceRow(
                label: 'Shipping',
                value: '\$${order.shippingPrice.toStringAsFixed(2)}'),
          if (order.tax > 0)
            _PriceRow(
                label: 'Tax',
                value: '\$${order.tax.toStringAsFixed(2)}'),
          const Divider(height: 1, thickness: 0.5, color: AppColors.sand),
          _PriceRow(
            label: 'Total',
            value: '\$${order.finalTotal.toStringAsFixed(2)}',
            isTotal: true,
          ),
        ],
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  final bool isTotal;

  const _PriceRow({
    required this.label,
    required this.value,
    this.valueColor,
    this.isTotal = false,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isTotal ? AppColors.espresso : AppColors.muted,
                  fontWeight: isTotal ? FontWeight.w600 : FontWeight.w400,
                ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: valueColor ??
                      (isTotal ? AppColors.espresso : AppColors.bark),
                  fontWeight: isTotal ? FontWeight.w600 : FontWeight.w500,
                  fontSize: isTotal ? 15 : 13,
                ),
          ),
        ],
      ),
    );
  }
}

// ── Action Bar ────────────────────────────────────────────────────────────────

class _ActionBar extends StatelessWidget {
  final bool isDelivered;
  final bool isPendingNonCash;
  final bool showReview;
  final bool invoiceDownloading;
  final VoidCallback onDownloadInvoice;
  final VoidCallback onPayNow;
  final VoidCallback onReview;

  const _ActionBar({
    required this.isDelivered,
    required this.isPendingNonCash,
    required this.showReview,
    required this.invoiceDownloading,
    required this.onDownloadInvoice,
    required this.onPayNow,
    required this.onReview,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
          20, 12, 20, MediaQuery.of(context).padding.bottom + 12),
      decoration: const BoxDecoration(
        color: AppColors.cream,
        border: Border(top: BorderSide(color: AppColors.sand, width: 0.5)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isDelivered)
            ElevatedButton.icon(
              onPressed: invoiceDownloading ? null : onDownloadInvoice,
              icon: invoiceDownloading
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(
                          strokeWidth: 2, color: AppColors.parchment),
                    )
                  : const Icon(Icons.receipt_long_outlined, size: 18),
              label: Text(
                  invoiceDownloading ? 'Downloading…' : 'Download invoice'),
            ),

          if (isPendingNonCash) ...[
            if (isDelivered) const SizedBox(height: 10),
            OutlinedButton(
              onPressed: onPayNow,
              child: const Text('Pay now'),
            ),
          ],

          if (showReview) ...[
            if (isDelivered || isPendingNonCash) const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: onReview,
              icon: const Icon(Icons.star_outline, size: 16),
              label: const Text('Leave a review'),
            ),
          ],
        ],
      ),
    );
  }
}

// ── Shared widgets ────────────────────────────────────────────────────────────

class _StatusBadge extends StatelessWidget {
  final String status;
  final Color bg;
  final Color fg;

  const _StatusBadge(
      {required this.status, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
          color: bg, borderRadius: BorderRadius.circular(20)),
      child: Text(
        status[0].toUpperCase() + status.substring(1),
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: fg),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context)
          .textTheme
          .labelLarge
          ?.copyWith(color: AppColors.espresso, letterSpacing: 0.5),
    );
  }
}

class _InfoTable extends StatelessWidget {
  final List<_InfoRow> children;
  const _InfoTable({required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.linen,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.sand, width: 0.5),
      ),
      child: Column(
        children: List.generate(children.length * 2 - 1, (i) {
          if (i.isOdd) {
            return const Divider(
                height: 1, thickness: 0.5, color: AppColors.sand);
          }
          return children[i ~/ 2];
        }),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 90,
            child: Text(label,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColors.muted)),
          ),
          Expanded(
            child: Text(value,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.bark,
                      fontWeight: FontWeight.w500,
                    )),
          ),
        ],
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
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.linen,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: AppColors.sand, width: 0.5),
      ),
      child: Text(label,
          style: const TextStyle(
              fontSize: 11, fontWeight: FontWeight.w400, color: AppColors.bark)),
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

String _fmt(DateTime d) =>
    '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
