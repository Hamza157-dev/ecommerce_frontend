import 'package:ecommerce_user/core/routes/routes_names.dart';
import 'package:ecommerce_user/core/themes/app_colors.dart';
import 'package:ecommerce_user/features/cart/data/models/checkout_request.dart';
import 'package:ecommerce_user/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:ecommerce_user/features/cart/presentation/bloc/cart_event.dart';
import 'package:ecommerce_user/features/cart/presentation/bloc/cart_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final _formKey = GlobalKey<FormState>();
  final _addressController = TextEditingController();
  final _notesController = TextEditingController();
  String _selectedPayment = 'cash_on_delivery';

  @override
  void dispose() {
    _addressController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _handleCheckout() {
    if (_formKey.currentState!.validate()) {
      context.read<CartBloc>().add(
        CartEvent.checkout(
          request: CheckoutRequest(
            shippingAddress: _addressController.text.trim(),
            paymentMethod: _selectedPayment,
            orderNotes: _notesController.text.trim().isEmpty
                ? null
                : _notesController.text.trim(),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: BlocListener<CartBloc, CartState>(
        listener: (context, state) {
          state.maybeWhen(
            checkoutSuccess: (order) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Order placed!')),
              );
              context.replace(RoutesNames.orderDetails, extra: order);
            },
            error: (message) => ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(message))),
            orElse: () {},
          );
        },
        child: BlocBuilder<CartBloc, CartState>(
          builder: (context, state) {
            final isLoading =
                state.maybeWhen(loading: () => true, orElse: () => false);

            return Column(
              children: [
                // Scrollable form
                Expanded(
                  child: SafeArea(
                    bottom: false,
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 16),

                            // Back
                            IconButton(
                              onPressed: () => Navigator.of(context).pop(),
                              icon: const Icon(Icons.arrow_back, size: 20),
                              style: IconButton.styleFrom(
                                backgroundColor: AppColors.linen,
                                padding: const EdgeInsets.all(8),
                                minimumSize: const Size(36, 36),
                              ),
                            ),

                            const SizedBox(height: 28),

                            Text(
                              'Checkout',
                              style: Theme.of(context)
                                  .textTheme
                                  .displayLarge
                                  ?.copyWith(color: AppColors.espresso),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Review and confirm your order',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(color: AppColors.muted),
                            ),

                            const SizedBox(height: 32),

                            // ── Shipping address ──────────────────────────
                            const _SectionLabel('Shipping address'),
                            const SizedBox(height: 10),
                            TextFormField(
                              controller: _addressController,
                              maxLines: 3,
                              textInputAction: TextInputAction.next,
                              style: const TextStyle(
                                  color: AppColors.espresso, fontSize: 15),
                              decoration: const InputDecoration(
                                hintText: '123 Main St, New York, NY 10001',
                                alignLabelWithHint: true,
                              ),
                              validator: (v) =>
                                  (v == null || v.trim().isEmpty)
                                      ? 'Address is required'
                                      : null,
                            ),

                            const SizedBox(height: 28),

                            // ── Payment method ────────────────────────────
                            const _SectionLabel('Payment method'),
                            const SizedBox(height: 12),
                            _PaymentSelector(
                              selected: _selectedPayment,
                              onSelect: (v) =>
                                  setState(() => _selectedPayment = v),
                            ),

                            const SizedBox(height: 28),

                            // ── Order notes ───────────────────────────────
                            const _SectionLabel('Order notes'),
                            const SizedBox(height: 6),
                            Text(
                              'Optional',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(color: AppColors.muted),
                            ),
                            const SizedBox(height: 10),
                            TextFormField(
                              controller: _notesController,
                              maxLines: 3,
                              textInputAction: TextInputAction.done,
                              style: const TextStyle(
                                  color: AppColors.espresso, fontSize: 15),
                              decoration: const InputDecoration(
                                hintText: 'Any special instructions...',
                                alignLabelWithHint: true,
                              ),
                            ),

                            const SizedBox(height: 32),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Sticky place order bar
                _PlaceOrderBar(
                  isLoading: isLoading,
                  onPlaceOrder: _handleCheckout,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

// ── Payment Selector ─────────────────────────────────────────────────────────

class _PaymentSelector extends StatelessWidget {
  final String selected;
  final ValueChanged<String> onSelect;

  const _PaymentSelector({required this.selected, required this.onSelect});

  static const _options = [
    _PaymentOption(
      value: 'cash_on_delivery',
      label: 'Cash on delivery',
      subtitle: 'Pay when you receive',
      icon: Icons.payments_outlined,
    ),
    _PaymentOption(
      value: 'credit_card',
      label: 'Credit card',
      subtitle: 'Visa, Mastercard, Amex',
      icon: Icons.credit_card_outlined,
    ),
    _PaymentOption(
      value: 'paypal',
      label: 'PayPal',
      subtitle: 'Fast and secure',
      icon: Icons.account_balance_wallet_outlined,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: _options
          .map((opt) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: _PaymentCard(
                  option: opt,
                  isSelected: selected == opt.value,
                  onTap: () => onSelect(opt.value),
                ),
              ))
          .toList(),
    );
  }
}

class _PaymentOption {
  final String value;
  final String label;
  final String subtitle;
  final IconData icon;

  const _PaymentOption({
    required this.value,
    required this.label,
    required this.subtitle,
    required this.icon,
  });
}

class _PaymentCard extends StatelessWidget {
  final _PaymentOption option;
  final bool isSelected;
  final VoidCallback onTap;

  const _PaymentCard({
    required this.option,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.linen : AppColors.cream,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppColors.amberClay : AppColors.sand,
            width: isSelected ? 1.5 : 0.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.parchment : AppColors.linen,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                option.icon,
                size: 20,
                color: isSelected ? AppColors.amberClay : AppColors.muted,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    option.label,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: isSelected
                          ? AppColors.espresso
                          : AppColors.bark,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    option.subtitle,
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 18,
              height: 18,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: isSelected ? AppColors.amberClay : Colors.transparent,
                border: Border.all(
                  color: isSelected ? AppColors.amberClay : AppColors.sand,
                  width: 1.5,
                ),
              ),
              child: isSelected
                  ? const Icon(Icons.check, size: 11, color: AppColors.parchment)
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}

// ── Shared helpers ────────────────────────────────────────────────────────────

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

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

class _PlaceOrderBar extends StatelessWidget {
  final bool isLoading;
  final VoidCallback onPlaceOrder;

  const _PlaceOrderBar({
    required this.isLoading,
    required this.onPlaceOrder,
  });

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
        onPressed: isLoading ? null : onPlaceOrder,
        child: isLoading
            ? const SizedBox(
                width: 18,
                height: 18,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.parchment,
                ),
              )
            : const Text('Place order'),
      ),
    );
  }
}
