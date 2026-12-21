import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/theme/app_theme.dart';
import 'core/router/app_router.dart';

const String kHasSeenOnboardingKey = 'has_seen_onboarding';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();
  final hasSeenOnboarding = prefs.getBool(kHasSeenOnboardingKey) ?? false;

  // Show Splash & Onboarding ONLY ONCE after fresh app install.
  runApp(
    ProviderScope(
      child: CasaDelightsApp(
        initialLocation: hasSeenOnboarding ? '/home' : '/splash',
      ),
    ),
  );
}

class CasaDelightsApp extends StatelessWidget {
  final String initialLocation;
  const CasaDelightsApp({super.key, this.initialLocation = '/splash'});

  @override
  Widget build(BuildContext context) {
    final router = createAppRouter(initialLocation: initialLocation);
    return MaterialApp.router(
      title: 'CASA DELIGHTS',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: router,
    );
  }
}
