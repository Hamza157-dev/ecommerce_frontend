import 'package:ecommerce_user/core/themes/app_colors.dart';
import 'package:ecommerce_user/features/favorites/presentation/bloc/favorite_bloc.dart';
import 'package:ecommerce_user/features/favorites/presentation/bloc/favorite_event.dart';
import 'package:ecommerce_user/features/favorites/presentation/bloc/favorite_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  @override
  void initState() {
    super.initState();
    context.read<FavoriteBloc>().add(const FavoriteEvent.getFavorites());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text('Saved items'),
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back, size: 20),
        ),
      ),
      body: BlocConsumer<FavoriteBloc, FavoriteState>(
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
          loaded: (ids) => ids.isEmpty
              ? const _EmptyState()
              : _FavoritesGrid(productIds: ids),
          error: (message) => _ErrorState(message: message),
          orElse: () => const SizedBox.shrink(),
        ),
      ),
    );
  }
}

// ── Grid ──────────────────────────────────────────────────────────────────────

class _FavoritesGrid extends StatelessWidget {
  final List<String> productIds;
  const _FavoritesGrid({required this.productIds});

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      color: AppColors.amberClay,
      onRefresh: () async =>
          context.read<FavoriteBloc>().add(const FavoriteEvent.getFavorites()),
      child: GridView.builder(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.72,
        ),
        itemCount: productIds.length,
        itemBuilder: (_, i) => _FavoriteCard(
          key: ValueKey(productIds[i]),
          productId: productIds[i],
        ),
      ),
    );
  }
}

// ── Favorite Card ─────────────────────────────────────────────────────────────

class _FavoriteCard extends StatelessWidget {
  final String productId;
  const _FavoriteCard({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.sand, width: 0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image area
          Expanded(
            flex: 5,
            child: Stack(
              children: [
                // Placeholder
                Container(
                  decoration: const BoxDecoration(
                    color: AppColors.linen,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(14)),
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.shopping_bag_outlined,
                      size: 36,
                      color: AppColors.sand,
                    ),
                  ),
                ),

                // Remove heart button
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () => context.read<FavoriteBloc>().add(
                          FavoriteEvent.removeFromFavorites(productId: productId),
                        ),
                    child: Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: AppColors.cream,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.sand, width: 0.5),
                      ),
                      child: const Icon(
                        Icons.favorite,
                        size: 16,
                        color: AppColors.dangerText,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Info area
          Expanded(
            flex: 3,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '#${productId.substring(0, 8).toUpperCase()}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.espresso,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'View product',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.amberClay,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ],
              ),
            ),
          ),
        ],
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
        strokeWidth: 2,
        color: AppColors.amberClay,
      ),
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
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.linen,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(
              Icons.favorite_border_outlined,
              size: 36,
              color: AppColors.amberClay,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Nothing saved yet',
            style: Theme.of(context)
                .textTheme
                .displaySmall
                ?.copyWith(color: AppColors.espresso),
          ),
          const SizedBox(height: 6),
          Text(
            'Tap the heart icon on any product',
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
              onPressed: () => context
                  .read<FavoriteBloc>()
                  .add(const FavoriteEvent.getFavorites()),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
