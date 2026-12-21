import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:casa_delights/main.dart';

void main() {
  testWidgets('CasaDelightsApp renders splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const ProviderScope(child: CasaDelightsApp()));
    expect(find.text('CASA DELIGHTS'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
  });
}
