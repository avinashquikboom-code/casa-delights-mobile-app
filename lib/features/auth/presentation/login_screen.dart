import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import 'auth_provider.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _emailCtrl = TextEditingController(text: 'meera@casadelights.in');
  final _passCtrl = TextEditingController(text: 'CasaGuest@2026');
  final _nameCtrl = TextEditingController();
  bool _isSignup = false;

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(title: Text(_isSignup ? 'Create Account' : 'Sign In')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.cookie_outlined, size: 54, color: AppColors.coffee),
            const SizedBox(height: 12),
            const Text(
              'Welcome to Casa Delights',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.chocolate),
            ),
            const SizedBox(height: 6),
            Text(
              'Sign in to save favorites, order fresh batches & track deliveries.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: AppColors.chocolate.withValues(alpha: 0.7)),
            ),
            const SizedBox(height: 28),
            if (auth.error != null)
              Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.red.shade50,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.red.shade200),
                ),
                child: Text(auth.error!, style: TextStyle(color: Colors.red.shade900, fontSize: 13)),
              ),
            if (_isSignup) ...[
              TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'Full Name')),
              const SizedBox(height: 14),
            ],
            TextField(
              controller: _emailCtrl,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Email Address'),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _passCtrl,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Password'),
            ),
            const SizedBox(height: 22),
            ElevatedButton(
              onPressed: auth.loading
                  ? null
                  : () async {
                      final ok = _isSignup
                          ? await ref.read(authProvider.notifier).register(
                                _nameCtrl.text.trim(),
                                _emailCtrl.text.trim(),
                                _passCtrl.text,
                                null,
                              )
                          : await ref.read(authProvider.notifier).login(
                                _emailCtrl.text.trim(),
                                _passCtrl.text,
                              );
                      if (ok && context.mounted) context.go('/home');
                    },
              child: Text(auth.loading ? 'Please wait...' : (_isSignup ? 'Create Account' : 'Sign In')),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () => context.push('/otp'),
              icon: const Icon(Icons.sms_outlined, size: 18),
              label: const Text('Continue with OTP'),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => setState(() => _isSignup = !_isSignup),
              child: Text(
                _isSignup ? 'Already have an account? Sign In' : 'New here? Create an account',
                style: const TextStyle(color: AppColors.coffee, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
