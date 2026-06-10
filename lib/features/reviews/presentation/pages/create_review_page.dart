import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_user/core/themes/app_colors.dart';
import 'package:ecommerce_user/features/orders/domain/entities/order_entity.dart';
import 'package:ecommerce_user/features/orders/domain/entities/order_item_entity.dart';
import 'package:ecommerce_user/features/reviews/data/models/create_review_request.dart';
import 'package:ecommerce_user/features/reviews/domain/entities/review_entity.dart';
import 'package:ecommerce_user/features/reviews/presentation/bloc/review_bloc.dart';
import 'package:ecommerce_user/features/reviews/presentation/bloc/review_event.dart';
import 'package:ecommerce_user/features/reviews/presentation/bloc/review_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CreateReviewPage extends StatefulWidget {
  final OrderEntity order;
  const CreateReviewPage({super.key, required this.order});

  @override
  State<CreateReviewPage> createState() => _CreateReviewPageState();
}

class _CreateReviewPageState extends State<CreateReviewPage> {
  final Map<String, int> _ratings = {};
  final Map<String, TextEditingController> _controllers = {};
  List<ReviewEntity>? _existing;
  bool _loadingReviews = true;

  @override
  void initState() {
    super.initState();
    for (final item in widget.order.items) {
      _controllers[item.productId] = TextEditingController();
      _ratings[item.productId] = 5;
    }
    context.read<ReviewBloc>().add(const ReviewEvent.getMyReviews());
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  List<OrderItemEntity> get _unreviewed {
    if (_existing == null) return widget.order.items;
    final reviewed = _existing!
        .where((r) => r.orderId == widget.order.id)
        .map((r) => r.productId)
        .toSet();
    return widget.order.items
        .where((i) => !reviewed.contains(i.productId))
        .toList();
  }

  void _submit(OrderItemEntity item) {
    context.read<ReviewBloc>().add(
          ReviewEvent.createReview(
            request: CreateReviewRequest(
              productId: item.productId,
              orderId: widget.order.id,
              rating: _ratings[item.productId] ?? 5,
              comment: _controllers[item.productId]?.text.trim().isEmpty ?? true
                  ? null
                  : _controllers[item.productId]!.text.trim(),
            ),
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text('Leave a review'),
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back, size: 20),
        ),
      ),
      body: BlocConsumer<ReviewBloc, ReviewState>(
        listener: (context, state) {
          state.maybeWhen(
            loaded: (reviews, _) {
              if (_loadingReviews) {
                setState(() {
                  _existing = reviews;
                  _loadingReviews = false;
                });
              }
            },
            reviewCreated: (review) {
              ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Review submitted!')));
              setState(() {
                _existing = [...(_existing ?? []), review];
              });
            },
            error: (msg) => ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(msg))),
            orElse: () {},
          );
        },
        builder: (context, state) {
          if (_loadingReviews) {
            return const Center(
              child: CircularProgressIndicator(
                  strokeWidth: 2, color: AppColors.amberClay),
            );
          }

          final items = _unreviewed;

          if (items.isEmpty) {
            return _AllReviewedState(onBack: () => context.pop());
          }

          final isLoading =
              state.maybeWhen(loading: () => true, orElse: () => false);

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
            itemCount: items.length,
            separatorBuilder: (_, _) => const SizedBox(height: 16),
            itemBuilder: (_, i) => _ReviewItemCard(
              key: ValueKey(items[i].productId),
              item: items[i],
              rating: _ratings[items[i].productId] ?? 5,
              controller: _controllers[items[i].productId]!,
              isLoading: isLoading,
              onRatingChanged: (r) =>
                  setState(() => _ratings[items[i].productId] = r),
              onSubmit: () => _submit(items[i]),
            ),
          );
        },
      ),
    );
  }
}

// ── Review Item Card ──────────────────────────────────────────────────────────

class _ReviewItemCard extends StatelessWidget {
  final OrderItemEntity item;
  final int rating;
  final TextEditingController controller;
  final bool isLoading;
  final ValueChanged<int> onRatingChanged;
  final VoidCallback onSubmit;

  const _ReviewItemCard({
    super.key,
    required this.item,
    required this.rating,
    required this.controller,
    required this.isLoading,
    required this.onRatingChanged,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.sand, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product header
          Row(
            children: [
              _ProductThumb(item: item),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.productSnapshot.name,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.espresso,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    if (item.selectedSize != null || item.selectedColor != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Wrap(
                          spacing: 6,
                          children: [
                            if (item.selectedSize != null)
                              _Chip(label: item.selectedSize!),
                            if (item.selectedColor != null)
                              _Chip(label: item.selectedColor!),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),
          const Divider(height: 1, thickness: 0.5, color: AppColors.sand),
          const SizedBox(height: 16),

          // Rating
          Text(
            'Your rating',
            style: Theme.of(context)
                .textTheme
                .labelLarge
                ?.copyWith(color: AppColors.espresso, letterSpacing: 0.5),
          ),
          const SizedBox(height: 10),
          _StarPicker(rating: rating, onChanged: onRatingChanged),

          const SizedBox(height: 16),

          // Comment
          Text(
            'Comment',
            style: Theme.of(context)
                .textTheme
                .labelLarge
                ?.copyWith(color: AppColors.espresso, letterSpacing: 0.5),
          ),
          const SizedBox(height: 4),
          Text(
            'Optional',
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: AppColors.muted),
          ),
          const SizedBox(height: 10),
          TextFormField(
            controller: controller,
            maxLines: 3,
            textInputAction: TextInputAction.done,
            style: const TextStyle(color: AppColors.espresso, fontSize: 15),
            decoration: const InputDecoration(
              hintText: 'Share your experience...',
              alignLabelWithHint: true,
            ),
          ),

          const SizedBox(height: 16),

          // Submit
          ElevatedButton(
            onPressed: isLoading ? null : onSubmit,
            child: isLoading
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: AppColors.parchment),
                  )
                : const Text('Submit review'),
          ),
        ],
      ),
    );
  }
}

// ── Star Picker ───────────────────────────────────────────────────────────────

class _StarPicker extends StatelessWidget {
  final int rating;
  final ValueChanged<int> onChanged;
  const _StarPicker({required this.rating, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(5, (i) {
        final filled = i < rating;
        return GestureDetector(
          onTap: () => onChanged(i + 1),
          child: Padding(
            padding: const EdgeInsets.only(right: 6),
            child: Icon(
              filled ? Icons.star_rounded : Icons.star_outline_rounded,
              size: 36,
              color: filled ? AppColors.amberClay : AppColors.sand,
            ),
          ),
        );
      }),
    );
  }
}

// ── Product Thumbnail ─────────────────────────────────────────────────────────

class _ProductThumb extends StatelessWidget {
  final OrderItemEntity item;
  const _ProductThumb({required this.item});

  @override
  Widget build(BuildContext context) {
    final hasImage = item.productSnapshot.image.isNotEmpty;
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 60,
        height: 60,
        color: AppColors.linen,
        child: hasImage
            ? CachedNetworkImage(
                imageUrl: item.productSnapshot.image.first,
                fit: BoxFit.cover,
                placeholder: (_, _) => const _ThumbPlaceholder(),
                errorWidget: (_, _, _) => const _ThumbPlaceholder(),
              )
            : const _ThumbPlaceholder(),
      ),
    );
  }
}

class _ThumbPlaceholder extends StatelessWidget {
  const _ThumbPlaceholder();
  @override
  Widget build(BuildContext context) => const Center(
        child: Icon(Icons.shopping_bag_outlined, size: 24, color: AppColors.sand),
      );
}

// ── Mini Chip ─────────────────────────────────────────────────────────────────

class _Chip extends StatelessWidget {
  final String label;
  const _Chip({required this.label});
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

// ── All Reviewed State ────────────────────────────────────────────────────────

class _AllReviewedState extends StatelessWidget {
  final VoidCallback onBack;
  const _AllReviewedState({required this.onBack});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppColors.successBg,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Icon(Icons.check_rounded,
                  size: 40, color: AppColors.successText),
            ),
            const SizedBox(height: 16),
            Text(
              'All done!',
              style: Theme.of(context)
                  .textTheme
                  .displaySmall
                  ?.copyWith(color: AppColors.espresso),
            ),
            const SizedBox(height: 6),
            Text(
              'Every item in this order has been reviewed.',
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.muted),
            ),
            const SizedBox(height: 24),
            OutlinedButton(onPressed: onBack, child: const Text('Go back')),
          ],
        ),
      ),
    );
  }
}
