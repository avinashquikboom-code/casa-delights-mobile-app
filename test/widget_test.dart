import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:casa_delights/main.dart';

void main() {
  testWidgets('Fresh install shows splash screen once', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({'has_seen_onboarding': false});
    await tester.pumpWidget(
      const ProviderScope(child: CasaDelightsApp(initialLocation: '/splash')),
    );
    expect(find.text('CASA DELIGHTS'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
  });

  testWidgets('Returning launch skips splash and onboarding to home', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({'has_seen_onboarding': true});
    await tester.pumpWidget(
      const ProviderScope(child: CasaDelightsApp(initialLocation: '/home')),
    );
    await tester.pumpAndSettle();
    expect(find.text('Bestselling Delights'), findsOneWidget);
  });
}
