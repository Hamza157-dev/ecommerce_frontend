import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ecommerce_user/features/auth/presentation/bloc/auth_bloc/auth_bloc.dart';
import 'package:ecommerce_user/features/auth/presentation/bloc/auth_bloc/auth_event.dart';
import 'package:ecommerce_user/features/auth/presentation/bloc/auth_bloc/auth_state.dart';
import 'package:ecommerce_user/core/routes/routes_names.dart';
import 'package:ecommerce_user/core/themes/app_colors.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _addressController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _handleRegister() {
    if (_formKey.currentState!.validate()) {
      final address = _addressController.text
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .toList();

      context.read<AuthBloc>().add(
        RegisterEvent(
          email: _emailController.text.trim(),
          password: _passwordController.text,
          name: _nameController.text.trim(),
          phone: _phoneController.text.trim(),
          address: address,
        ),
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
            authenticated: (_) => context.go(
              '${RoutesNames.verifyEmail}?email=${Uri.encodeComponent(_emailController.text.trim())}',
            ),
            error: (message) => ScaffoldMessenger.of(context)
                .showSnackBar(SnackBar(content: Text(message))),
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

                    const SizedBox(height: 28),

                    // Heading
                    Text(
                      'Create account',
                      style: Theme.of(context).textTheme.displayLarge?.copyWith(
                            color: AppColors.espresso,
                          ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Fill in your details to get started',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppColors.muted,
                          ),
                    ),

                    const SizedBox(height: 36),

                    // Full name
                    const _FieldLabel('Full name'),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _nameController,
                      textInputAction: TextInputAction.next,
                      textCapitalization: TextCapitalization.words,
                      style: const TextStyle(color: AppColors.espresso, fontSize: 15),
                      decoration:
                          const InputDecoration(hintText: 'Jane Smith'),
                      validator: (v) =>
                          (v == null || v.isEmpty) ? 'Name is required' : null,
                    ),

                    const SizedBox(height: 20),

                    // Email
                    const _FieldLabel('Email'),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      style: const TextStyle(color: AppColors.espresso, fontSize: 15),
                      decoration:
                          const InputDecoration(hintText: 'you@example.com'),
                      validator: (v) =>
                          (v == null || v.isEmpty) ? 'Email is required' : null,
                    ),

                    const SizedBox(height: 20),

                    // Phone
                    const _FieldLabel('Phone'),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.next,
                      style: const TextStyle(color: AppColors.espresso, fontSize: 15),
                      decoration:
                          const InputDecoration(hintText: '+1 234 567 8900'),
                      validator: (v) =>
                          (v == null || v.isEmpty) ? 'Phone is required' : null,
                    ),

                    const SizedBox(height: 20),

                    // Password
                    const _FieldLabel('Password'),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      textInputAction: TextInputAction.next,
                      style: const TextStyle(color: AppColors.espresso, fontSize: 15),
                      decoration: InputDecoration(
                        hintText: 'Min. 8 characters',
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off_outlined
                                : Icons.visibility_outlined,
                            size: 18,
                            color: AppColors.muted,
                          ),
                          onPressed: () => setState(
                              () => _obscurePassword = !_obscurePassword),
                        ),
                      ),
                      validator: (v) {
                        if (v == null || v.isEmpty) return 'Password is required';
                        if (v.length < 8) return 'At least 8 characters';
                        return null;
                      },
                    ),

                    const SizedBox(height: 20),

                    // Address
                    const _FieldLabel('Address'),
                    const SizedBox(height: 6),
                    TextFormField(
                      controller: _addressController,
                      textInputAction: TextInputAction.done,
                      onFieldSubmitted: (_) => _handleRegister(),
                      style: const TextStyle(color: AppColors.espresso, fontSize: 15),
                      decoration: const InputDecoration(
                        hintText: '123 Main St, New York',
                      ),
                      validator: (v) =>
                          (v == null || v.isEmpty) ? 'Address is required' : null,
                    ),

                    const SizedBox(height: 32),

                    // CTA
                    ElevatedButton(
                      onPressed: isLoading ? null : _handleRegister,
                      child: isLoading
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.parchment,
                              ),
                            )
                          : const Text('Create account'),
                    ),

                    const SizedBox(height: 28),

                    // Login link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already have an account?',
                          style:
                              Theme.of(context).textTheme.bodyMedium?.copyWith(
                                    color: AppColors.muted,
                                  ),
                        ),
                        TextButton(
                          onPressed: () => context.go(RoutesNames.login),
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 4),
                          ),
                          child: const Text('Sign in'),
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),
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
