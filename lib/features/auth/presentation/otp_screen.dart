import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_theme.dart';
import 'auth_provider.dart';

class OtpScreen extends ConsumerStatefulWidget {
  const OtpScreen({super.key});

  @override
  ConsumerState<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends ConsumerState<OtpScreen> {
  final _idCtrl = TextEditingController();
  final _otpCtrl = TextEditingController(text: '123456');
  bool _sent = false;

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('OTP Verification')),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Instant Sign-In',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: AppColors.chocolate),
            ),
            const SizedBox(height: 6),
            const Text('Enter your email or mobile number. Dev OTP is 123456.'),
            const SizedBox(height: 24),
            TextField(
              controller: _idCtrl,
              decoration: const InputDecoration(labelText: 'Email or Phone Number'),
            ),
            const SizedBox(height: 14),
            if (_sent)
              TextField(
                controller: _otpCtrl,
                keyboardType: TextInputType.number,
                maxLength: 6,
                decoration: const InputDecoration(labelText: '6-digit OTP'),
              ),
            const SizedBox(height: 18),
            ElevatedButton(
              onPressed: auth.loading
                  ? null
                  : () async {
                      if (!_sent) {
                        final ok = await ref.read(authProvider.notifier).sendOtp(_idCtrl.text.trim());
                        if (ok && mounted) setState(() => _sent = true);
                      } else {
                        final ok = await ref
                            .read(authProvider.notifier)
                            .verifyOtp(_idCtrl.text.trim(), _otpCtrl.text.trim());
                        if (ok && context.mounted) context.go('/home');
                      }
                    },
              child: Text(_sent ? 'Verify & Sign In' : 'Send OTP'),
            ),
          ],
        ),
      ),
    );
  }
}
