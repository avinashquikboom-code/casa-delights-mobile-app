import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/theme/app_theme.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _routeAfterSplash();
  }

  Future<void> _routeAfterSplash() async {
    final prefs = await SharedPreferences.getInstance();
    final hasSeen = prefs.getBool('has_seen_onboarding') ?? false;
    await Future.delayed(const Duration(milliseconds: 1400));
    if (!mounted) return;
    context.go(hasSeen ? '/home' : '/onboarding');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.chocolateDeep,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.coffee,
                border: Border.all(color: AppColors.gold, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.gold.withValues(alpha: 0.35),
                    blurRadius: 30,
                  ),
                ],
              ),
              child: const Icon(
                Icons.cookie_outlined,
                color: AppColors.gold,
                size: 48,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'CASA DELIGHTS',
              style: TextStyle(
                color: AppColors.cream,
                fontSize: 28,
                fontWeight: FontWeight.w700,
                letterSpacing: 4,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'ARTISANAL BAKERY & PATISSERIE',
              style: TextStyle(
                color: AppColors.goldLight,
                fontSize: 11,
                letterSpacing: 2.8,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
