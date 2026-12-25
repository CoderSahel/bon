import 'package:bon/main.dart';
import 'package:bon/models/bill.dart';
import 'package:bon/models/brand.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // The glow never stops, so pumpAndSettle would wait forever.
  Future<void> settle(WidgetTester tester) async {
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
  }

  Future<void> open(WidgetTester tester, [Size? size]) async {
    tester.view.physicalSize = size ?? const Size(400, 850);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const MyApp());
    await settle(tester);
  }

  testWidgets('the reward can be used once', (tester) async {
    await open(tester);
    await tester.tap(find.text('Redeem Now'));
    await settle(tester);
    for (final brand in sampleBrands) {
      await tester.scrollUntilVisible(
        find.text(brand.name),
        100,
        scrollable: find.byType(Scrollable).last,
      );
    }
    await tester.tap(find.text(sampleBrands.last.name));
    await settle(tester);

    expect(find.text('Reward used at Target'), findsOneWidget);
    final button = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(button.onPressed, isNull);
    expect(find.text('Redeemed'), findsOneWidget);
  });

  testWidgets('closing the list keeps the reward', (tester) async {
    await open(tester);
    await tester.tap(find.text('Redeem Now'));
    await settle(tester);
    await tester.tapAt(const Offset(200, 20));
    await settle(tester);
    expect(find.text('Choose Your Brand'), findsNothing);
    expect(find.text('Redeem Now'), findsOneWidget);
  });

  testWidgets('swiping shows the next bill', (tester) async {
    await open(tester);
    expect(find.text(sampleBills[0].amount), findsOneWidget);
    await tester.drag(find.byType(PageView), const Offset(-380, 0));
    await settle(tester);
    expect(find.text(sampleBills[1].amount), findsOneWidget);
    expect(find.text('Pending'), findsOneWidget);
  });

  testWidgets('it fits a small phone', (tester) async {
    await open(tester, const Size(320, 568));
    await tester.tap(find.text('Redeem Now'));
    await settle(tester);
    expect(tester.takeException(), isNull);
  });
}
