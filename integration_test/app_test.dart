import 'dart:ui' as ui;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';

import 'package:inclass_act03/main.dart';

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('tactile press, overload, and recharge', (tester) async {
    await tester.pumpWidget(const TactileDeckApp());
    await tester.pumpAndSettle();
    await binding.convertFlutterSurfaceToImage();
    await tester.pumpAndSettle();

    // 1. All buttons elevated (unpressed)
    await binding.takeScreenshot('01_unpressed');

    // 2. Hold BREATHE down without lifting: the button sinks
    final breathe = find.text('BREATHE');
    // The press is fed in as real device pointer data (like a finger on the
    // simulator) so the test binding does not draw its debug crosshair over
    // the button in the screenshot.
    binding.shouldPropagateDevicePointerEvents = true;
    final dpr = tester.view.devicePixelRatio;
    final pos = tester.getCenter(breathe) * dpr;
    void sendPointer(ui.PointerChange change) {
      ui.PlatformDispatcher.instance.onPointerDataPacket!(ui.PointerDataPacket(data: [
        ui.PointerData(
          viewId: tester.view.viewId,
          change: change,
          device: 7,
          pointerIdentifier: 7,
          physicalX: pos.dx,
          physicalY: pos.dy,
          buttons: change == ui.PointerChange.down ? kPrimaryButton : 0,
        ),
      ]));
    }
    sendPointer(ui.PointerChange.add);
    sendPointer(ui.PointerChange.down);
    // Real wait: onTapDown is delayed by kPressTimeout (100ms) inside a
    // scroll view, and tester.pump() alone does not advance real timers.
    await Future<void>.delayed(const Duration(milliseconds: 300));
    await tester.pump(const Duration(milliseconds: 150));
    expect(tester.widget<Icon>(find.byIcon(Icons.air)).size, 40); // sunk
    await binding.takeScreenshot('02_pressed');
    sendPointer(ui.PointerChange.up);
    sendPointer(ui.PointerChange.remove);
    await tester.pumpAndSettle();
    binding.shouldPropagateDevicePointerEvents = false; // restore default

    // One normal tap, then a press that slides off the button (onTapCancel)
    await tester.tap(find.text('MEDITATE'));
    await tester.pumpAndSettle();
    final drag = await tester.startGesture(tester.getCenter(find.text('JOURNAL')));
    await Future<void>.delayed(const Duration(milliseconds: 200));
    await tester.pump();
    await drag.moveBy(const Offset(-110, 0));
    await tester.pump();
    await drag.up();
    await tester.pumpAndSettle();
    expect(find.text('STATUS: MEDITATION ACTIVATED'), findsOneWidget); // cancel did not fire

    // 3. Push the slider past 80% to trigger the overload feedback
    await tester.scrollUntilVisible(find.byType(LinearProgressIndicator), 200);
    final slider = find.byType(Slider);
    final box = tester.getRect(slider);
    await tester.tapAt(Offset(box.left + box.width * 0.93, box.center.dy));
    await tester.pumpAndSettle();
    expect(find.textContaining('OVERSTIMULATED'), findsOneWidget);
    await binding.takeScreenshot('03_overload');

    // 4. Extra credit: hold RECHARGE for a deep recharge
    await tester.longPress(find.text('RECHARGE'));
    await tester.pumpAndSettle();
    expect(find.text('STATUS: DEEP RECHARGE: BALANCE RESTORED'), findsOneWidget);
    expect(find.textContaining('OVERSTIMULATED'), findsNothing);
    await tester.drag(find.byType(SingleChildScrollView), const Offset(0, 600));
    await tester.pumpAndSettle();
    await binding.takeScreenshot('04_long_press_recharge');
  });
}
