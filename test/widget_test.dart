// test/widget_test.dart
import 'package:flutter_test/flutter_test.dart';

import 'package:argenix/main.dart';

void main() {
  testWidgets('Argenix desktop app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ArgenixDesktopApp());

    expect(find.text('Argenix — کنترل‌سنتر قیمت‌گذاری'), findsOneWidget);
  });
}
