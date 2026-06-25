// Basic smoke test for the ACPN church demo app.

import 'package:flutter_test/flutter_test.dart';

import 'package:demo_app/main.dart';

void main() {
  testWidgets('App boots to the splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const ChurchApp());

    // Splash shows the ACPN network name.
    expect(find.text('Active Christian Pastors Network'), findsOneWidget);
  });
}
