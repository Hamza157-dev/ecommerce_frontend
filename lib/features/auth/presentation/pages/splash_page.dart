import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:ecommerce_user/features/auth/presentation/bloc/app_bloc/app_bloc.dart';
import 'package:ecommerce_user/features/auth/presentation/bloc/app_bloc/app_event.dart';
import 'package:ecommerce_user/features/auth/presentation/bloc/app_bloc/app_state.dart';
import 'package:ecommerce_user/core/routes/routes_names.dart';
import 'package:ecommerce_user/core/themes/app_colors.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();
    context.read<AppBloc>().add(const AppEvent.checkAuthentication());
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppBloc, AppState>(
      listener: (context, state) {
        state.when(
          initial: () {},
          checking: () {},
          authenticated: () => context.go(RoutesNames.products),
          unauthenticated: () => context.go(RoutesNames.login),
        );
      },
      child: const Scaffold(
        backgroundColor: AppColors.cream,
        body: _SplashContent(),
      ),
    );
  }
}

class _SplashContent extends StatelessWidget {
  const _SplashContent();

  @override
  Widget build(BuildContext context) {
    final tt = Theme.of(context).textTheme;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(width: double.infinity),
            const Spacer(flex: 3),

            // Wordmark
            Text(
              'kora',
              textAlign: TextAlign.center,
              style: tt.displayLarge?.copyWith(
                fontSize: 48,
                fontWeight: FontWeight.w600,
                letterSpacing: -2,
                color: AppColors.espresso,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Your marketplace, simplified.',
              textAlign: TextAlign.center,
              style: tt.bodyMedium?.copyWith(color: AppColors.muted),
            ),

            const Spacer(flex: 3),

            // Loading indicator
            const SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.amberClay,
              ),
            ),

            const Spacer(),
          ],
        ),
      ),
    );
  }
}
