import 'package:ecommerce_user/core/routes/routes_names.dart';
import 'package:ecommerce_user/core/themes/app_colors.dart';
import 'package:ecommerce_user/features/cart/domain/entities/cart_entity.dart';
import 'package:ecommerce_user/features/cart/domain/entities/cart_item_entity.dart';
import 'package:ecommerce_user/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:ecommerce_user/features/cart/presentation/bloc/cart_event.dart';
import 'package:ecommerce_user/features/cart/presentation/bloc/cart_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  void initState() {
    super.initState();
    context.read<CartBloc>().add(const CartEvent.getCart());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text('My bag'),
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back, size: 20),
        ),
      ),
      body: BlocConsumer<CartBloc, CartState>(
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
          loaded: (cart) => cart.items.isEmpty
              ? const _EmptyCart()
              : _CartContent(cart: cart),
          error: (message) => _ErrorState(message: message),
          orElse: () => const SizedBox.shrink(),
        ),
      ),
    );
  }
}

// ── States ───────────────────────────────────────────────────────────────────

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

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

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
            child: const Icon(
              Icons.shopping_bag_outlined,
              size: 36,
              color: AppColors.amberClay,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Your bag is empty',
            style: Theme.of(context)
                .textTheme
                .displaySmall
                ?.copyWith(color: AppColors.espresso),
          ),
          const SizedBox(height: 6),
          Text(
            'Add items to get started',
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: AppColors.muted),
          ),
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
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.muted),
            ),
            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: () =>
                  context.read<CartBloc>().add(const CartEvent.getCart()),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Cart Content ─────────────────────────────────────────────────────────────

class _CartContent extends StatelessWidget {
  final CartEntity cart;
  const _CartContent({required this.cart});

  int get _totalQty => cart.items.fold(0, (s, i) => s + i.quantity);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Item count label
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 0),
          child: Row(
            children: [
              Text(
                '${cart.items.length} ${cart.items.length == 1 ? 'item' : 'items'}',
                style: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.copyWith(color: AppColors.muted),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),

        // Items list
        Expanded(
          child: RefreshIndicator(
            color: AppColors.amberClay,
            onRefresh: () async =>
                context.read<CartBloc>().add(const CartEvent.getCart()),
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              itemCount: cart.items.length,
              separatorBuilder: (_, _) => const SizedBox(height: 10),
              itemBuilder: (_, index) => _CartItemCard(
                key: ValueKey(cart.items[index].id ?? cart.items[index].productId),
                item: cart.items[index],
              ),
            ),
          ),
        ),

        // Summary + CTA
        _CartSummary(itemCount: cart.items.length, totalQty: _totalQty),
      ],
    );
  }
}

// ── Cart Item Card ────────────────────────────────────────────────────────────

class _CartItemCard extends StatelessWidget {
  final CartItemEntity item;
  const _CartItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.sand, width: 0.5),
      ),
      child: Row(
        children: [
          // Image placeholder
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: AppColors.linen,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.sand, width: 0.5),
            ),
            child: const Center(
              child: Icon(
                Icons.shopping_bag_outlined,
                size: 26,
                color: AppColors.sand,
              ),
            ),
          ),

          const SizedBox(width: 12),

          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product ref
                Text(
                  '#${item.productId.substring(0, 8).toUpperCase()}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.espresso,
                        fontWeight: FontWeight.w500,
                      ),
                ),

                const SizedBox(height: 6),

                // Size / Color chips
                if (item.selectedSize != null || item.selectedColor != null)
                  Wrap(
                    spacing: 6,
                    children: [
                      if (item.selectedSize != null)
                        _MiniChip(label: item.selectedSize!),
                      if (item.selectedColor != null)
                        _MiniChip(label: item.selectedColor!),
                    ],
                  ),

                const SizedBox(height: 10),

                // Quantity stepper
                Row(
                  children: [
                    _QtyButton(
                      icon: Icons.remove,
                      enabled: item.quantity > 1,
                      onTap: () => context.read<CartBloc>().add(
                            CartEvent.updateCartItem(
                              productId: item.productId,
                              quantity: item.quantity - 1,
                            ),
                          ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      child: Text(
                        '${item.quantity}',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppColors.espresso,
                        ),
                      ),
                    ),
                    _QtyButton(
                      icon: Icons.add,
                      enabled: true,
                      onTap: () => context.read<CartBloc>().add(
                            CartEvent.updateCartItem(
                              productId: item.productId,
                              quantity: item.quantity + 1,
                            ),
                          ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Remove button
          IconButton(
            onPressed: () => context.read<CartBloc>().add(
                  CartEvent.removeFromCart(productId: item.productId),
                ),
            icon: const Icon(Icons.delete_outline, size: 20),
            color: AppColors.dangerText,
            style: IconButton.styleFrom(
              backgroundColor: AppColors.dangerBg,
              padding: const EdgeInsets.all(8),
              minimumSize: const Size(34, 34),
            ),
          ),
        ],
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  const _QtyButton({
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Container(
        width: 28,
        height: 28,
        decoration: BoxDecoration(
          color: enabled ? AppColors.linen : AppColors.cream,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: enabled ? AppColors.sand : AppColors.linen,
            width: 0.5,
          ),
        ),
        child: Icon(
          icon,
          size: 14,
          color: enabled ? AppColors.espresso : AppColors.sand,
        ),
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
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w400,
          color: AppColors.bark,
        ),
      ),
    );
  }
}

// ── Cart Summary ──────────────────────────────────────────────────────────────

class _CartSummary extends StatelessWidget {
  final int itemCount;
  final int totalQty;

  const _CartSummary({required this.itemCount, required this.totalQty});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(
        20,
        16,
        20,
        MediaQuery.of(context).padding.bottom + 16,
      ),
      decoration: const BoxDecoration(
        color: AppColors.cream,
        border: Border(top: BorderSide(color: AppColors.sand, width: 0.5)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Summary rows
          _SummaryRow(label: 'Items', value: '$itemCount'),
          const SizedBox(height: 6),
          _SummaryRow(label: 'Total quantity', value: '$totalQty'),
          const SizedBox(height: 16),

          // CTA
          ElevatedButton(
            onPressed: () => context.replace(RoutesNames.checkout),
            child: const Text('Proceed to checkout'),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final String label;
  final String value;
  const _SummaryRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: AppColors.muted)),
        Text(value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.espresso,
                  fontWeight: FontWeight.w500,
                )),
      ],
    );
  }
}
