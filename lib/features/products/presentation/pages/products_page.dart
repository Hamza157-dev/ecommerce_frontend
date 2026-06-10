import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecommerce_user/core/routes/routes_names.dart';
import 'package:ecommerce_user/core/themes/app_colors.dart';
import 'package:ecommerce_user/core/utils/auth_context_extension.dart';
import 'package:ecommerce_user/features/auth/presentation/bloc/auth_bloc/auth_bloc.dart';
import 'package:ecommerce_user/features/auth/presentation/bloc/auth_bloc/auth_event.dart';
import 'package:ecommerce_user/features/auth/presentation/bloc/auth_bloc/auth_state.dart';
import 'package:ecommerce_user/features/products/domain/entities/product_entity.dart';
import 'package:ecommerce_user/features/products/presentation/bloc/product_bloc.dart';
import 'package:ecommerce_user/features/products/presentation/bloc/product_event.dart';
import 'package:ecommerce_user/features/products/presentation/bloc/product_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  @override
  void initState() {
    super.initState();
    context.read<ProductBloc>().add(const ProductEvent.getProducts());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        state.whenOrNull(
          success: (message) {
            if (message != null) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(message)));
            }
          },
          unauthenticated: () => context.go(RoutesNames.login),
        );
      },
      child: Scaffold(
        backgroundColor: AppColors.cream,
        appBar: _ProductsAppBar(),
        body: BlocBuilder<ProductBloc, ProductState>(
          builder: (context, state) => state.maybeWhen(
            initial: () => const _EmptyState(message: 'No products loaded'),
            loading: () => const _LoadingState(),
            loaded: (products) => products.isEmpty
                ? const _EmptyState(message: 'No products yet')
                : _ProductGrid(products: products),
            error: (message) => _ErrorState(message: message),
            orElse: () => const SizedBox.shrink(),
          ),
        ),
      ),
    );
  }
}

// ── AppBar ─────────────────────────────────────────────────────────────────

class _ProductsAppBar extends StatelessWidget implements PreferredSizeWidget {
  @override
  Size get preferredSize => const Size.fromHeight(56);

  // ignore: prefer_const_constructors_in_immutables
  _ProductsAppBar();

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.cream,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleSpacing: 20,
      title: Text(
        'kora',
        style: Theme.of(context).textTheme.displayMedium?.copyWith(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              letterSpacing: -1,
              color: AppColors.espresso,
            ),
      ),
      actions: [
        IconButton(
          onPressed: () => context.push(RoutesNames.notifications),
          icon: const Icon(Icons.notifications_outlined, size: 22),
          color: AppColors.espresso,
        ),
        IconButton(
          onPressed: () => context.push(RoutesNames.cart),
          icon: const Icon(Icons.shopping_bag_outlined, size: 22),
          color: AppColors.espresso,
        ),
        _MoreMenu(),
        const SizedBox(width: 4),
      ],
    );
  }
}

class _MoreMenu extends StatefulWidget {
  // ignore: prefer_const_constructors_in_immutables
  _MoreMenu();

  @override
  State<_MoreMenu> createState() => _MoreMenuState();
}

class _MoreMenuState extends State<_MoreMenu> {
  bool _isServiceProvider = false;

  @override
  void initState() {
    super.initState();
    context.isServiceProvider().then((value) {
      if (mounted) setState(() => _isServiceProvider = value);
    });
  }

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: const Icon(Icons.person_outline, size: 22, color: AppColors.espresso),
      offset: const Offset(0, 40),
      color: AppColors.cream,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: const BorderSide(color: AppColors.sand, width: 0.5),
      ),
      elevation: 2,
      onSelected: (value) {
        switch (value) {
          case 'profile':
            context.push(RoutesNames.profile);
          case 'orders':
            context.push(RoutesNames.orders);
          case 'favorites':
            context.push(RoutesNames.favorites);
          case 'reviews':
            context.push(RoutesNames.reviews);
          case 'manage_orders':
            context.push(RoutesNames.manageOrders);
          case 'manage_products':
            context.push(RoutesNames.manageProducts);
          case 'logout':
            context.read<AuthBloc>().add(const AuthEvent.logout());
        }
      },
      itemBuilder: (_) => [
        _menuItem('profile', Icons.person_outline, 'Profile'),
        _menuItem('orders', Icons.receipt_long_outlined, 'My Orders'),
        _menuItem('favorites', Icons.favorite_outline, 'Favourites'),
        _menuItem('reviews', Icons.star_outline, 'Reviews'),
        const PopupMenuDivider(height: 1),
        if (_isServiceProvider) ...[
          _menuItem('manage_orders', Icons.list_alt_outlined, 'Manage Orders'),
          _menuItem('manage_products', Icons.inventory_2_outlined, 'Manage Products'),
          const PopupMenuDivider(height: 1),
        ],
        _menuItem('logout', Icons.logout, 'Sign out', color: AppColors.dangerText),
      ],
    );
  }

  PopupMenuItem<String> _menuItem(String value, IconData icon, String label,
      {Color? color}) {
    final c = color ?? AppColors.bark;
    return PopupMenuItem<String>(
      value: value,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        children: [
          Icon(icon, size: 18, color: c),
          const SizedBox(width: 12),
          Text(label,
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: c)),
        ],
      ),
    );
  }
}

// ── States ──────────────────────────────────────────────────────────────────

class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(
        strokeWidth: 2,
        color: AppColors.amberClay,
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final String message;
  const _EmptyState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.storefront_outlined,
              size: 48, color: AppColors.sand),
          const SizedBox(height: 12),
          Text(message,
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
            const Icon(Icons.wifi_off_outlined, size: 48, color: AppColors.sand),
            const SizedBox(height: 12),
            Text(
              message,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.muted),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: () => context
                  .read<ProductBloc>()
                  .add(const ProductEvent.getProducts()),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Grid ────────────────────────────────────────────────────────────────────

class _ProductGrid extends StatelessWidget {
  final List<ProductEntity> products;
  const _ProductGrid({required this.products});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.66,
      ),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];
        return _ProductCard(
          key: ValueKey(product.id),
          product: product,
        );
      },
    );
  }
}

// ── Product Card ────────────────────────────────────────────────────────────

class _ProductCard extends StatelessWidget {
  final ProductEntity product;
  const _ProductCard({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final hasDiscount = product.discount.isActive;
    final discountedPrice = hasDiscount
        ? product.price * (1 - product.discount.discountPercentage / 100)
        : product.price;
    final isOutOfStock = product.stock == 0;

    return GestureDetector(
      onTap: () => context.push(RoutesNames.productDetails, extra: product),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cream,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.sand, width: 0.5),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Expanded(
              flex: 5,
              child: _ProductImage(
                imageUrl: product.image.isNotEmpty ? product.image.first : null,
                hasDiscount: hasDiscount,
                discountPercent: product.discount.discountPercentage,
                isOutOfStock: isOutOfStock,
              ),
            ),

            // Info
            Expanded(
              flex: 3,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category label
                    Text(
                      product.category.toUpperCase(),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.muted,
                            fontSize: 10,
                            letterSpacing: 0.5,
                          ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),

                    // Name
                    Text(
                      product.name,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.espresso,
                            fontWeight: FontWeight.w500,
                            fontSize: 13,
                          ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),

                    const Spacer(),

                    // Price row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          '\$${discountedPrice.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.espresso,
                          ),
                        ),
                        const Spacer(),
                        // Rating
                        Row(
                          children: [
                            const Icon(Icons.star_rounded,
                                size: 12, color: AppColors.amberClay),
                            const SizedBox(width: 2),
                            Text(
                              product.rating.toStringAsFixed(1),
                              style: const TextStyle(
                                  fontSize: 11, color: AppColors.muted),
                            ),
                          ],
                        ),
                      ],
                    ),

                    if (hasDiscount) ...[
                      const SizedBox(height: 2),
                      Text(
                        '\$${product.price.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.muted,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProductImage extends StatelessWidget {
  final String? imageUrl;
  final bool hasDiscount;
  final double discountPercent;
  final bool isOutOfStock;

  const _ProductImage({
    required this.imageUrl,
    required this.hasDiscount,
    required this.discountPercent,
    required this.isOutOfStock,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(13)),
          child: imageUrl != null
              ? CachedNetworkImage(
                  imageUrl: imageUrl!,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                  placeholder: (_, _) => const _ImagePlaceholder(),
                  errorWidget: (_, _, _) => const _ImageError(),
                )
              : const _ImageError(),
        ),

        // Discount badge
        if (hasDiscount)
          Positioned(
            top: 8,
            left: 8,
            child: _DiscountBadge(percent: discountPercent),
          ),

        // Out of stock overlay
        if (isOutOfStock)
          Positioned.fill(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(13)),
              child: ColoredBox(
                color: AppColors.espresso.withValues(alpha: 0.45),
                child: const Center(
                  child: Text(
                    'Out of\nstock',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppColors.parchment,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _DiscountBadge extends StatelessWidget {
  final double percent;
  const _DiscountBadge({required this.percent});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.dangerBg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        '-${percent.toStringAsFixed(0)}%',
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: AppColors.dangerText,
        ),
      ),
    );
  }
}

class _ImagePlaceholder extends StatelessWidget {
  const _ImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: AppColors.linen,
      child: Center(
        child: CircularProgressIndicator(
          strokeWidth: 1.5,
          color: AppColors.sand,
        ),
      ),
    );
  }
}

class _ImageError extends StatelessWidget {
  const _ImageError();

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: AppColors.linen,
      child: Center(
        child: Icon(Icons.image_outlined, size: 32, color: AppColors.sand),
      ),
    );
  }
}
