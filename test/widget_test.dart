import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:inclass_act03/main.dart';

void main() {
  testWidgets('tapping a Zen button updates taps and status', (tester) async {
    await tester.pumpWidget(const TactileDeckApp());
    expect(find.text('STATUS: CALM'), findsOneWidget);

    await tester.tap(find.text('BREATHE'));
    await tester.pumpAndSettle();
    expect(find.text('STATUS: BOX BREATHING ACTIVATED'), findsOneWidget);
    expect(find.text('1'), findsOneWidget);
  });

  testWidgets('overload above 80% and long-press RECHARGE restores balance', (tester) async {
    tester.view.physicalSize = const Size(1200, 2600);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const TactileDeckApp());
    expect(find.textContaining('OVERSTIMULATED'), findsNothing);

    // Drag the slider to the far right (100%)
    await tester.drag(find.byType(Slider), const Offset(600, 0));
    await tester.pumpAndSettle();
    expect(find.textContaining('OVERSTIMULATED'), findsOneWidget);

    await tester.longPress(find.text('RECHARGE'));
    await tester.pumpAndSettle();
    expect(find.text('STATUS: DEEP RECHARGE: BALANCE RESTORED'), findsOneWidget);
    expect(find.text('50%'), findsOneWidget);
    expect(find.textContaining('OVERSTIMULATED'), findsNothing);
  });
}
