import 'package:ecommerce_user/core/themes/app_colors.dart';
import 'package:ecommerce_user/features/notifications/domain/entities/notification_entity.dart';
import 'package:ecommerce_user/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:ecommerce_user/features/notifications/presentation/bloc/notification_event.dart';
import 'package:ecommerce_user/features/notifications/presentation/bloc/notification_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  @override
  void initState() {
    super.initState();
    context
        .read<NotificationBloc>()
        .add(const NotificationEvent.getMyNotifications());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: const Text('Notifications'),
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(Icons.arrow_back, size: 20),
        ),
      ),
      body: BlocBuilder<NotificationBloc, NotificationState>(
        builder: (context, state) => state.maybeWhen(
          loading: () => const _LoadingState(),
          loaded: (notifications, _) => notifications.isEmpty
              ? const _EmptyState()
              : _NotificationList(notifications: notifications),
          error: (message) => _ErrorState(message: message),
          orElse: () => const SizedBox.shrink(),
        ),
      ),
    );
  }
}

// ── List with date groups ─────────────────────────────────────────────────────

class _NotificationList extends StatelessWidget {
  final List<NotificationEntity> notifications;
  const _NotificationList({required this.notifications});

  @override
  Widget build(BuildContext context) {
    final groups = _group(notifications);
    final keys = groups.keys.toList();

    return RefreshIndicator(
      color: AppColors.amberClay,
      onRefresh: () async => context
          .read<NotificationBloc>()
          .add(const NotificationEvent.getMyNotifications()),
      child: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        itemCount: keys.fold<int>(0, (s, k) => s + 1 + groups[k]!.length),
        itemBuilder: (_, i) {
          int cursor = 0;
          for (final key in keys) {
            if (i == cursor) return _DateHeader(label: key);
            cursor++;
            final items = groups[key]!;
            if (i < cursor + items.length) {
              final item = items[i - cursor];
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _NotificationCard(
                  key: ValueKey(item.id),
                  notification: item,
                ),
              );
            }
            cursor += items.length;
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Map<String, List<NotificationEntity>> _group(
      List<NotificationEntity> items) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));

    final result = <String, List<NotificationEntity>>{};

    for (final n in items) {
      final String bucket;
      if (n.createdAt == null) {
        bucket = 'Earlier';
      } else {
        final d = DateTime(
            n.createdAt!.year, n.createdAt!.month, n.createdAt!.day);
        if (d == today) {
          bucket = 'Today';
        } else if (d == yesterday) {
          bucket = 'Yesterday';
        } else {
          bucket = 'Earlier';
        }
      }
      result.putIfAbsent(bucket, () => []).add(n);
    }
    return result;
  }
}

// ── Date Header ───────────────────────────────────────────────────────────────

class _DateHeader extends StatelessWidget {
  final String label;
  const _DateHeader({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 10),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: AppColors.muted,
              letterSpacing: 0.5,
            ),
      ),
    );
  }
}

// ── Notification Card ─────────────────────────────────────────────────────────

class _NotificationCard extends StatelessWidget {
  final NotificationEntity notification;
  const _NotificationCard({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    final (icon, iconBg, iconColor) = _typeStyle(notification.type);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.sand, width: 0.5),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon tile
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 20, color: iconColor),
          ),

          const SizedBox(width: 12),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title + timestamp
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        notification.title,
                        style:
                            Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: AppColors.espresso,
                                  fontWeight: FontWeight.w600,
                                ),
                      ),
                    ),
                    if (notification.createdAt != null) ...[
                      const SizedBox(width: 8),
                      Text(
                        _timeAgo(notification.createdAt!),
                        style: Theme.of(context)
                            .textTheme
                            .bodySmall
                            ?.copyWith(color: AppColors.muted),
                      ),
                    ],
                  ],
                ),

                const SizedBox(height: 4),

                // Body
                Text(
                  notification.body,
                  style: Theme.of(context)
                      .textTheme
                      .bodySmall
                      ?.copyWith(color: AppColors.muted),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  (IconData, Color, Color) _typeStyle(String type) {
    switch (type.toLowerCase()) {
      case 'order':
      case 'order_update':
        return (
          Icons.receipt_long_outlined,
          AppColors.warningBg,
          AppColors.warningText
        );
      case 'payment':
        return (
          Icons.payments_outlined,
          AppColors.successBg,
          AppColors.successText
        );
      case 'promotion':
      case 'promo':
        return (
          Icons.local_offer_outlined,
          AppColors.linen,
          AppColors.amberClay
        );
      case 'delivery':
      case 'shipped':
        return (
          Icons.local_shipping_outlined,
          AppColors.linen,
          AppColors.bark
        );
      default:
        return (
          Icons.notifications_outlined,
          AppColors.linen,
          AppColors.muted
        );
    }
  }

  String _timeAgo(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 1) return 'Now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m';
    if (diff.inHours < 24) return '${diff.inHours}h';
    if (diff.inDays < 7) return '${diff.inDays}d';
    return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}';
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
              Icons.notifications_none_outlined,
              size: 36,
              color: AppColors.amberClay,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'All caught up',
            style: Theme.of(context)
                .textTheme
                .displaySmall
                ?.copyWith(color: AppColors.espresso),
          ),
          const SizedBox(height: 6),
          Text(
            'No notifications yet',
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
                  .read<NotificationBloc>()
                  .add(const NotificationEvent.getMyNotifications()),
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
