import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_user/core/themes/app_colors.dart';
import 'package:ecommerce_user/core/utils/date_utils.dart';
import 'package:ecommerce_user/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:ecommerce_user/features/cart/presentation/bloc/cart_event.dart';
import 'package:ecommerce_user/features/favorites/presentation/bloc/favorite_bloc.dart';
import 'package:ecommerce_user/features/favorites/presentation/bloc/favorite_event.dart';
import 'package:ecommerce_user/features/favorites/presentation/bloc/favorite_state.dart';
import 'package:ecommerce_user/features/products/domain/entities/product_entity.dart';
import 'package:ecommerce_user/features/reviews/domain/entities/review_entity.dart';
import 'package:ecommerce_user/features/reviews/presentation/bloc/review_bloc.dart';
import 'package:ecommerce_user/features/reviews/presentation/bloc/review_event.dart';
import 'package:ecommerce_user/features/reviews/presentation/bloc/review_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetailsPage extends StatefulWidget {
  final ProductEntity product;
  const ProductDetailsPage({super.key, required this.product});

  @override
  State<ProductDetailsPage> createState() => _ProductDetailsPageState();
}

class _ProductDetailsPageState extends State<ProductDetailsPage> {
  bool _isFavorited = false;
  bool _showReviews = false;
  String? _selectedSize;
  int _imageIndex = 0;

  ProductEntity get _p => widget.product;

  double get _discountedPrice => _p.discount.isActive
      ? _p.price * (1 - _p.discount.discountPercentage / 100)
      : _p.price;

  @override
  void initState() {
    super.initState();
    if (_p.size.isNotEmpty) _selectedSize = _p.size.first;
    context.read<FavoriteBloc>().add(
      FavoriteEvent.checkFavorite(productId: _p.id),
    );
  }

  void _toggleFavorite() {
    if (_isFavorited) {
      context.read<FavoriteBloc>().add(
        FavoriteEvent.removeFromFavorites(productId: _p.id),
      );
    } else {
      context.read<FavoriteBloc>().add(
        FavoriteEvent.addToFavorites(productId: _p.id),
      );
    }
  }

  void _addToCart() {
    context.read<CartBloc>().add(
      CartEvent.addToCart(
        productId: _p.id,
        quantity: 1,
        selectedSize: _selectedSize ?? (_p.size.isNotEmpty ? _p.size.first : ''),
        selectedColor: _p.color,
      ),
    );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Added to cart')),
    );
  }

  void _toggleReviews() {
    setState(() {
      _showReviews = !_showReviews;
      if (_showReviews) {
        context.read<ReviewBloc>().add(
          ReviewEvent.getReviewsByProduct(productId: _p.id),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<FavoriteBloc, FavoriteState>(
      listener: (context, state) {
        state.maybeWhen(
          checked: (productId, isFavorited) {
            if (productId == _p.id) {
              setState(() => _isFavorited = isFavorited);
            }
          },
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
      child: Scaffold(
        backgroundColor: AppColors.cream,
        body: Column(
          children: [
            // Scrollable content
            Expanded(
              child: CustomScrollView(
                slivers: [
                  _ImageSliverAppBar(
                    product: _p,
                    isFavorited: _isFavorited,
                    imageIndex: _imageIndex,
                    onImageChanged: (i) => setState(() => _imageIndex = i),
                    onFavoriteTap: _toggleFavorite,
                  ),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Category + Brand chips
                          Wrap(
                            spacing: 8,
                            children: [
                              _SmallChip(label: _p.category),
                              _SmallChip(label: _p.brand),
                            ],
                          ),
                          const SizedBox(height: 12),

                          // Name
                          Text(
                            _p.name,
                            style: Theme.of(context)
                                .textTheme
                                .displayMedium
                                ?.copyWith(color: AppColors.espresso),
                          ),
                          const SizedBox(height: 12),

                          // Price row
                          _PriceRow(
                            price: _p.price,
                            discountedPrice: _discountedPrice,
                            hasDiscount: _p.discount.isActive,
                            discountPercent: _p.discount.discountPercentage,
                          ),
                          const SizedBox(height: 14),

                          // Rating + stock
                          _RatingStockRow(product: _p),
                          const SizedBox(height: 20),

                          const _SectionDivider(),

                          // Description
                          if (_p.description != null &&
                              _p.description!.isNotEmpty) ...[
                            const SizedBox(height: 16),
                            const _SectionLabel(text: 'Description'),
                            const SizedBox(height: 8),
                            Text(
                              _p.description!,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                      color: AppColors.bark, height: 1.7),
                            ),
                            const SizedBox(height: 16),
                            const _SectionDivider(),
                          ],

                          // Sizes
                          if (_p.size.isNotEmpty) ...[
                            const SizedBox(height: 16),
                            const _SectionLabel(text: 'Size'),
                            const SizedBox(height: 10),
                            _SizeSelector(
                              sizes: _p.size,
                              selected: _selectedSize,
                              onSelect: (s) =>
                                  setState(() => _selectedSize = s),
                            ),
                            const SizedBox(height: 16),
                            const _SectionDivider(),
                          ],

                          // Color
                          const SizedBox(height: 16),
                          const _SectionLabel(text: 'Colour'),
                          const SizedBox(height: 10),
                          _ColorSwatch(colorName: _p.color),
                          const SizedBox(height: 16),
                          const _SectionDivider(),

                          // Product info
                          const SizedBox(height: 16),
                          const _SectionLabel(text: 'Details'),
                          const SizedBox(height: 10),
                          _InfoTable(product: _p),
                          const SizedBox(height: 16),
                          const _SectionDivider(),

                          // Reviews toggle
                          const SizedBox(height: 16),
                          _ReviewsToggle(
                            showReviews: _showReviews,
                            onToggle: _toggleReviews,
                          ),

                          if (_showReviews) ...[
                            const SizedBox(height: 16),
                            _ReviewsSection(productId: _p.id),
                          ],

                          // Bottom padding for sticky button
                          const SizedBox(height: 32),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Sticky Add to Cart
            _AddToCartBar(
              inStock: _p.stock > 0,
              onAddToCart: _addToCart,
            ),
          ],
        ),
      ),
    );
  }
}

// ── Image Sliver AppBar ──────────────────────────────────────────────────────

class _ImageSliverAppBar extends StatelessWidget {
  final ProductEntity product;
  final bool isFavorited;
  final int imageIndex;
  final ValueChanged<int> onImageChanged;
  final VoidCallback onFavoriteTap;

  const _ImageSliverAppBar({
    required this.product,
    required this.isFavorited,
    required this.imageIndex,
    required this.onImageChanged,
    required this.onFavoriteTap,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 320,
      pinned: true,
      backgroundColor: AppColors.cream,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: Padding(
        padding: const EdgeInsets.all(8),
        child: _CircleIconButton(
          icon: Icons.arrow_back,
          onTap: () => Navigator.of(context).pop(),
        ),
      ),
      actions: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: _CircleIconButton(
            icon: isFavorited ? Icons.favorite : Icons.favorite_border,
            iconColor: isFavorited ? AppColors.dangerText : AppColors.espresso,
            onTap: onFavoriteTap,
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: _ImageCarousel(
          images: product.image,
          currentIndex: imageIndex,
          onPageChanged: onImageChanged,
        ),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final Color? iconColor;

  const _CircleIconButton({
    required this.icon,
    required this.onTap,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.cream,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.sand, width: 0.5),
        ),
        child: Icon(icon, size: 18, color: iconColor ?? AppColors.espresso),
      ),
    );
  }
}

class _ImageCarousel extends StatefulWidget {
  final List<String> images;
  final int currentIndex;
  final ValueChanged<int> onPageChanged;

  const _ImageCarousel({
    required this.images,
    required this.currentIndex,
    required this.onPageChanged,
  });

  @override
  State<_ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<_ImageCarousel> {
  late final PageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PageController(initialPage: widget.currentIndex);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.images.isEmpty) {
      return const ColoredBox(
        color: AppColors.linen,
        child: Center(
          child: Icon(Icons.image_outlined, size: 56, color: AppColors.sand),
        ),
      );
    }

    return Stack(
      children: [
        PageView.builder(
          controller: _controller,
          itemCount: widget.images.length,
          onPageChanged: widget.onPageChanged,
          itemBuilder: (_, i) => CachedNetworkImage(
            imageUrl: widget.images[i],
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
            placeholder: (_, _) => const ColoredBox(
              color: AppColors.linen,
              child: Center(
                child: CircularProgressIndicator(
                  strokeWidth: 1.5,
                  color: AppColors.sand,
                ),
              ),
            ),
            errorWidget: (_, _, _) => const ColoredBox(
              color: AppColors.linen,
              child: Center(
                child: Icon(Icons.image_outlined, size: 48, color: AppColors.sand),
              ),
            ),
          ),
        ),

        // Dots
        if (widget.images.length > 1)
          Positioned(
            bottom: 12,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                widget.images.length,
                (i) => AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: i == widget.currentIndex ? 16 : 6,
                  height: 6,
                  decoration: BoxDecoration(
                    color: i == widget.currentIndex
                        ? AppColors.amberClay
                        : AppColors.sand,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

// ── Product Info Widgets ─────────────────────────────────────────────────────

class _PriceRow extends StatelessWidget {
  final double price;
  final double discountedPrice;
  final bool hasDiscount;
  final double discountPercent;

  const _PriceRow({
    required this.price,
    required this.discountedPrice,
    required this.hasDiscount,
    required this.discountPercent,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          '\$${discountedPrice.toStringAsFixed(2)}',
          style: Theme.of(context).textTheme.displayLarge?.copyWith(
                color: AppColors.espresso,
                fontSize: 26,
                fontWeight: FontWeight.w600,
              ),
        ),
        if (hasDiscount) ...[
          const SizedBox(width: 10),
          Text(
            '\$${price.toStringAsFixed(2)}',
            style: const TextStyle(
              fontSize: 15,
              color: AppColors.muted,
              decoration: TextDecoration.lineThrough,
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
            decoration: BoxDecoration(
              color: AppColors.dangerBg,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              '-${discountPercent.toStringAsFixed(0)}%',
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: AppColors.dangerText,
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _RatingStockRow extends StatelessWidget {
  final ProductEntity product;
  const _RatingStockRow({required this.product});

  @override
  Widget build(BuildContext context) {
    final inStock = product.stock > 0;
    final lowStock = inStock && product.stock <= product.lowStockThreshold;

    return Row(
      children: [
        const Icon(Icons.star_rounded, size: 16, color: AppColors.amberClay),
        const SizedBox(width: 4),
        Text(
          product.rating.toStringAsFixed(1),
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.espresso,
                fontWeight: FontWeight.w500,
              ),
        ),
        const SizedBox(width: 4),
        Text(
          '(${product.salesCount} sold)',
          style: Theme.of(context)
              .textTheme
              .bodySmall
              ?.copyWith(color: AppColors.muted),
        ),
        const Spacer(),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: inStock
                ? (lowStock ? AppColors.warningBg : AppColors.successBg)
                : AppColors.dangerBg,
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            inStock
                ? (lowStock ? 'Low stock' : 'In stock')
                : 'Out of stock',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w500,
              color: inStock
                  ? (lowStock ? AppColors.warningText : AppColors.successText)
                  : AppColors.dangerText,
            ),
          ),
        ),
      ],
    );
  }
}

class _SizeSelector extends StatelessWidget {
  final List<String> sizes;
  final String? selected;
  final ValueChanged<String> onSelect;

  const _SizeSelector({
    required this.sizes,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: sizes.map((size) {
        final isSelected = size == selected;
        return GestureDetector(
          onTap: () => onSelect(size),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.bark : AppColors.cream,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isSelected ? AppColors.bark : AppColors.sand,
                width: isSelected ? 1.5 : 0.5,
              ),
            ),
            child: Text(
              size,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: isSelected ? AppColors.parchment : AppColors.espresso,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class _ColorSwatch extends StatelessWidget {
  final String colorName;
  const _ColorSwatch({required this.colorName});

  static const _colorMap = {
    'red': Color(0xFFE57373),
    'blue': Color(0xFF64B5F6),
    'green': Color(0xFF81C784),
    'yellow': Color(0xFFFFD54F),
    'black': Color(0xFF212121),
    'white': Color(0xFFFAFAFA),
    'grey': Color(0xFF9E9E9E),
    'gray': Color(0xFF9E9E9E),
    'orange': Color(0xFFFFB74D),
    'purple': Color(0xFFBA68C8),
    'pink': Color(0xFFF48FB1),
    'brown': Color(0xFFA1887F),
  };

  @override
  Widget build(BuildContext context) {
    final swatch = _colorMap[colorName.toLowerCase()];
    return Row(
      children: [
        if (swatch != null)
          Container(
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              color: swatch,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.sand, width: 0.5),
            ),
          ),
        if (swatch != null) const SizedBox(width: 10),
        Text(
          colorName,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.bark,
                fontWeight: FontWeight.w500,
              ),
        ),
      ],
    );
  }
}

class _InfoTable extends StatelessWidget {
  final ProductEntity product;
  const _InfoTable({required this.product});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.linen,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.sand, width: 0.5),
      ),
      child: Column(
        children: [
          _InfoRow(label: 'Sales', value: product.salesCount.toString()),
          const Divider(height: 1, color: AppColors.sand, thickness: 0.5),
          _InfoRow(label: 'Favourited', value: '${product.favoriteCount}×'),
          const Divider(height: 1, color: AppColors.sand, thickness: 0.5),
          _InfoRow(
            label: 'Status',
            value: product.isActive ? 'Active' : 'Inactive',
          ),
        ],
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.muted)),
          Text(value,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(
                      color: AppColors.espresso,
                      fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}

// ── Reviews ──────────────────────────────────────────────────────────────────

class _ReviewsToggle extends StatelessWidget {
  final bool showReviews;
  final VoidCallback onToggle;
  const _ReviewsToggle({required this.showReviews, required this.onToggle});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onToggle,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.linen,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.sand, width: 0.5),
        ),
        child: Row(
          children: [
            const Icon(Icons.star_outline, size: 18, color: AppColors.amberClay),
            const SizedBox(width: 10),
            Text(
              'Customer reviews',
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge
                  ?.copyWith(
                      color: AppColors.espresso,
                      fontWeight: FontWeight.w500),
            ),
            const Spacer(),
            Icon(
              showReviews
                  ? Icons.keyboard_arrow_up
                  : Icons.keyboard_arrow_down,
              size: 20,
              color: AppColors.muted,
            ),
          ],
        ),
      ),
    );
  }
}

class _ReviewsSection extends StatelessWidget {
  final String productId;
  const _ReviewsSection({required this.productId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReviewBloc, ReviewState>(
      builder: (context, state) => state.maybeWhen(
        loading: () => const Padding(
          padding: EdgeInsets.symmetric(vertical: 24),
          child: Center(
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: AppColors.amberClay,
            ),
          ),
        ),
        loaded: (reviews, _) => reviews.isEmpty
            ? const _EmptyReviews()
            : Column(
                children: reviews
                    .map((r) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _ReviewCard(review: r),
                        ))
                    .toList(),
              ),
        error: (_) => Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Center(
            child: TextButton.icon(
              onPressed: () => context.read<ReviewBloc>().add(
                    ReviewEvent.getReviewsByProduct(productId: productId),
                  ),
              icon: const Icon(Icons.refresh, size: 16),
              label: const Text('Retry'),
            ),
          ),
        ),
        orElse: () => const SizedBox.shrink(),
      ),
    );
  }
}

class _EmptyReviews extends StatelessWidget {
  const _EmptyReviews();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.reviews_outlined, size: 36, color: AppColors.sand),
            const SizedBox(height: 8),
            Text('No reviews yet',
                textAlign: TextAlign.center,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColors.muted)),
          ],
        ),
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final ReviewEntity review;
  const _ReviewCard({required this.review});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.linen,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.sand, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Row(
                children: List.generate(
                  5,
                  (i) => Icon(
                    i < review.rating ? Icons.star_rounded : Icons.star_outline,
                    size: 14,
                    color: i < review.rating
                        ? AppColors.amberClay
                        : AppColors.sand,
                  ),
                ),
              ),
              const Spacer(),
              if (review.createdAt != null)
                Text(
                  AppDateUtils.formatYMD(review.createdAt!),
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppColors.muted),
                ),
            ],
          ),
          if (review.comment != null && review.comment!.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              review.comment!,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.bark),
            ),
          ],
        ],
      ),
    );
  }
}

// ── Sticky CTA ───────────────────────────────────────────────────────────────

class _AddToCartBar extends StatelessWidget {
  final bool inStock;
  final VoidCallback onAddToCart;

  const _AddToCartBar({required this.inStock, required this.onAddToCart});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        MediaQuery.of(context).padding.bottom + 12,
      ),
      decoration: const BoxDecoration(
        color: AppColors.cream,
        border: Border(top: BorderSide(color: AppColors.sand, width: 0.5)),
      ),
      child: ElevatedButton(
        onPressed: inStock ? onAddToCart : null,
        child: Text(inStock ? 'Add to cart' : 'Out of stock'),
      ),
    );
  }
}

// ── Shared helpers ───────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: Theme.of(context).textTheme.labelLarge?.copyWith(
            color: AppColors.espresso,
            letterSpacing: 0.5,
          ),
    );
  }
}

class _SectionDivider extends StatelessWidget {
  const _SectionDivider();

  @override
  Widget build(BuildContext context) {
    return const Divider(height: 1, thickness: 0.5, color: AppColors.sand);
  }
}

class _SmallChip extends StatelessWidget {
  final String label;
  const _SmallChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.linen,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.sand, width: 0.5),
      ),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w500,
          color: AppColors.bark,
        ),
      ),
    );
  }
}
