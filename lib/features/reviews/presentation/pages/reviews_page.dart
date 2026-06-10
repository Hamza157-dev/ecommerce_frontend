import 'package:ecommerce_user/core/themes/app_colors.dart';
import 'package:ecommerce_user/core/utils/date_utils.dart';
import 'package:ecommerce_user/features/reviews/domain/entities/review_entity.dart';
import 'package:ecommerce_user/features/reviews/presentation/bloc/review_bloc.dart';
import 'package:ecommerce_user/features/reviews/presentation/bloc/review_event.dart';
import 'package:ecommerce_user/features/reviews/presentation/bloc/review_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ReviewsPage extends StatefulWidget {
  final String? productId;
  const ReviewsPage({super.key, this.productId});

  @override
  State<ReviewsPage> createState() => _ReviewsPageState();
}

class _ReviewsPageState extends State<ReviewsPage> {
  bool get _isMyReviews => widget.productId == null;

  void _reload() {
    if (_isMyReviews) {
      context.read<ReviewBloc>().add(const ReviewEvent.getMyReviews());
    } else {
      context.read<ReviewBloc>().add(
            ReviewEvent.getReviewsByProduct(productId: widget.productId!),
          );
    }
  }

  @override
  void initState() {
    super.initState();
    _reload();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Text(_isMyReviews ? 'My reviews' : 'Reviews'),
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back, size: 20),
        ),
      ),
      body: BlocConsumer<ReviewBloc, ReviewState>(
        listener: (context, state) {
          state.maybeWhen(
            reviewDeleted: (_) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(const SnackBar(content: Text('Review removed')));
              _reload();
            },
            error: (message) => ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(message))),
            orElse: () {},
          );
        },
        builder: (context, state) => state.maybeWhen(
          loading: () => const _LoadingState(),
          loaded: (reviews, _) => reviews.isEmpty
              ? const _EmptyState()
              : _ReviewList(
                  reviews: reviews,
                  showDelete: _isMyReviews,
                ),
          error: (message) => _ErrorState(message: message, onRetry: _reload),
          orElse: () => const SizedBox.shrink(),
        ),
      ),
    );
  }
}

// ── List ──────────────────────────────────────────────────────────────────────

class _ReviewList extends StatelessWidget {
  final List<ReviewEntity> reviews;
  final bool showDelete;
  const _ReviewList({required this.reviews, required this.showDelete});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      itemCount: reviews.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
      itemBuilder: (_, i) => _ReviewCard(
        key: ValueKey(reviews[i].id),
        review: reviews[i],
        showDelete: showDelete,
      ),
    );
  }
}

// ── Review Card ───────────────────────────────────────────────────────────────

class _ReviewCard extends StatelessWidget {
  final ReviewEntity review;
  final bool showDelete;
  const _ReviewCard({super.key, required this.review, required this.showDelete});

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
          // Top row: stars + delete
          Row(
            children: [
              _StarRow(rating: review.rating),
              const Spacer(),
              if (review.createdAt != null)
                Text(
                  AppDateUtils.formatYMD(review.createdAt!),
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppColors.muted),
                ),
              if (showDelete) ...[
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => _confirmDelete(context),
                  child: const Icon(
                    Icons.delete_outline,
                    size: 18,
                    color: AppColors.dangerText,
                  ),
                ),
              ],
            ],
          ),

          if (review.comment != null && review.comment!.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              review.comment!,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.espresso),
            ),
          ],

          const SizedBox(height: 10),
          Text(
            'Product #${review.productId.substring(0, 8).toUpperCase()}',
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(color: AppColors.muted),
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: AppColors.cream,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Text('Delete review?'),
        content: const Text('This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Keep'),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: AppColors.dangerText),
            onPressed: () {
              Navigator.pop(context);
              context
                  .read<ReviewBloc>()
                  .add(ReviewEvent.deleteReview(id: review.id));
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}

// ── Star Row ──────────────────────────────────────────────────────────────────

class _StarRow extends StatelessWidget {
  final int rating;
  const _StarRow({required this.rating});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(
        5,
        (i) => Icon(
          i < rating ? Icons.star_rounded : Icons.star_outline_rounded,
          size: 18,
          color: i < rating ? AppColors.amberClay : AppColors.sand,
        ),
      ),
    );
  }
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
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.linen,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(Icons.rate_review_outlined,
                size: 36, color: AppColors.amberClay),
          ),
          const SizedBox(height: 16),
          Text('No reviews yet',
              style: Theme.of(context)
                  .textTheme
                  .displaySmall
                  ?.copyWith(color: AppColors.espresso)),
        ],
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;
  const _ErrorState({required this.message, required this.onRetry});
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
            OutlinedButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }
}
