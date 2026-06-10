import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ecommerce_user/features/auth/presentation/bloc/auth_bloc/auth_bloc.dart';
import 'package:ecommerce_user/features/auth/presentation/bloc/auth_bloc/auth_event.dart';
import 'package:ecommerce_user/features/auth/presentation/bloc/auth_bloc/auth_state.dart';
import 'package:ecommerce_user/core/routes/routes_names.dart';
import 'package:ecommerce_user/core/themes/app_colors.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _handleForgotPassword() {
    if (_formKey.currentState!.validate()) {
      context.read<AuthBloc>().add(
        ForgotPasswordEvent(email: _emailController.text.trim()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          state.whenOrNull(
            error: (message) => ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(message))),
            success: (message) {
              if (message != null) {
                ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text(message)));
                final router = GoRouter.of(context);
                Future.delayed(const Duration(seconds: 1), () {
                  if (mounted) router.go(RoutesNames.login);
                });
              }
            },
          );
        },
        builder: (context, state) {
          final isLoading =
              state.maybeWhen(loading: () => true, orElse: () => false);

          return SafeArea(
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
                      onPressed: () => context.go(RoutesNames.login),
                      icon: const Icon(Icons.arrow_back, size: 20),
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.linen,
                        padding: const EdgeInsets.all(8),
                        minimumSize: const Size(36, 36),
                      ),
                    ),

                    const SizedBox(height: 40),

                    // Icon
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: AppColors.linen,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.lock_outline_rounded,
                        color: AppColors.amberClay,
                        size: 24,
                      ),
                    ),

                    const SizedBox(height: 24),

                    Text(
                      'Forgot password?',
                      style:
                          Theme.of(context).textTheme.displayLarge?.copyWith(
                                color: AppColors.espresso,
                              ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Enter your email and we\'ll send you\na reset link.',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.muted,
                          ),
                    ),

                    const SizedBox(height: 40),

                    // Email
                    const _FieldLabel('Email'),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _handleForgotPassword(),
                      style: const TextStyle(
                          color: AppColors.espresso, fontSize: 15),
                      decoration:
                          const InputDecoration(hintText: 'you@example.com'),
                      validator: (v) =>
                          (v == null || v.isEmpty) ? 'Email is required' : null,
                    ),

                    const SizedBox(height: 32),

                    // CTA
                    ElevatedButton(
                      onPressed: isLoading ? null : _handleForgotPassword,
                      child: isLoading
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.parchment,
                              ),
                            )
                          : const Text('Send reset link'),
                    ),

                    const SizedBox(height: 24),

                    // Back to login
                    Center(
                      child: TextButton(
                        onPressed: () => context.go(RoutesNames.login),
                        child: const Text('Back to sign in'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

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
