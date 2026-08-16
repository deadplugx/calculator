import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lanskoycalc/main.dart';

void main() {
  Future<void> tapButton(WidgetTester tester, String label) async {
    await tester.tap(find.widgetWithText(ElevatedButton, label));
    await tester.pump();
  }

  String displayText(WidgetTester tester) {
    final Text display = tester.widget<Text>(
      find.byKey(const Key('calculator-display')),
    );
    return display.data!;
  }

  testWidgets('performs a basic calculation', (WidgetTester tester) async {
    await tester.pumpWidget(const LanskoyCalc());

    await tapButton(tester, '1');
    await tapButton(tester, '2');
    await tapButton(tester, '+');
    await tapButton(tester, '7');
    await tapButton(tester, '=');

    expect(displayText(tester), '19');
  });

  testWidgets('supports chained operations', (WidgetTester tester) async {
    await tester.pumpWidget(const LanskoyCalc());

    await tapButton(tester, '2');
    await tapButton(tester, '+');
    await tapButton(tester, '3');
    await tapButton(tester, '*');
    await tapButton(tester, '4');
    await tapButton(tester, '=');

    expect(displayText(tester), '20');
  });

  testWidgets('handles division by zero and clear', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const LanskoyCalc());

    await tapButton(tester, '8');
    await tapButton(tester, '/');
    await tapButton(tester, '0');
    await tapButton(tester, '=');

    expect(displayText(tester), 'Ошибка');

    await tapButton(tester, 'C');

    expect(displayText(tester), '0');
  });
}
