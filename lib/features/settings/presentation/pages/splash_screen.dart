import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:isar/isar.dart';
import 'package:get_it/get_it.dart';

import 'package:taxbud/core/theme/app_theme.dart';
import 'package:taxbud/features/settings/data/models/business_profile_model.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkSetupStatus();
  }

  Future<void> _checkSetupStatus() async {
    // Wait for animation
    await Future.delayed(const Duration(seconds: 3));

    final isar = GetIt.I<Isar>();
    final profile = await isar.businessProfileModels.where().findFirst();

    if (mounted) {
      if (profile == null) {
        context.go('/onboarding');
      } else {
        context.go('/dashboard');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.primary,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Animated TaxBud logo (green coin growing into a chart)
            Container(
                  width: 120,
                  height: 120,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.bar_chart_rounded,
                    size: 80,
                    color: AppTheme.primary,
                  ),
                )
                .animate()
                .scale(duration: 800.ms, curve: Curves.easeOutBack)
                .then()
                .shimmer(duration: 1000.ms, color: AppTheme.accent),
            const SizedBox(height: 24),
            Text(
              'TaxBud',
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ).animate().fadeIn(delay: 400.ms).slideY(begin: 0.5, end: 0),
            const SizedBox(height: 8),
            Text(
              'UK SME HMRC VAT & Expense Tracker',
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.white70),
            ).animate().fadeIn(delay: 800.ms),
          ],
        ),
      ),
    );
  }
}
