import 'package:flutter/material.dart';
import 'package:in_proportion/in_proportion.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  const mobileSize = Size(411.4, 918.1);

  /// Pumps the app in a [window] on a [display] and returns the width,
  /// which is used for scaling.
  Future<double> scalingWidth(
    WidgetTester tester,
    Size window, {
    Size? display,
  }) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = window;
    tester.view.display.size = display ?? window;
    tester.view.display.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    addTearDown(tester.view.display.reset);

    late double width;
    await tester.pumpWidget(SfsInitBuilder(
      mobileSize: mobileSize,
      orientationAware: true,
      builder: (context, child) {
        width = mobileSize.width.w;
        return const SizedBox();
      },
    ));
    return width;
  }

  group('full screen', () {
    // [window width, window height, expected scaling width]
    const devices = <String, List<double>>{
      // phones: unchanged
      'iPhone SE': [375, 667, 375],
      'iPhone 17 Pro': [402, 874, 402],
      'Pixel 10 Pro': [411.4, 918.1, 411.4],
      'phone sideways': [918.1, 411.4, 411.4],
      // foldables: close to phone size
      'iPhone Duo closed': [466, 678, 411.4],
      'iPhone Duo open': [669, 951, 475.5],
      'iPhone Duo open, sideways': [951, 669, 411.4],
      'Pixel 9 Pro Fold open': [851.7, 882.9, 441.45],
      'Galaxy Z Fold8 open': [932.6, 704, 411.4],
      // tablets: scale up
      'iPad mini': [744, 1133, 566.5],
      'iPad mini sideways': [1133, 744, 411.4],
      'iPad Pro 13': [1032, 1376, 688],
    };

    devices.forEach((name, device) {
      testWidgets(name, (tester) async {
        final width = await scalingWidth(tester, Size(device[0], device[1]));
        expect(width, closeTo(device[2], 0.01));
      });
    });
  });

  testWidgets('iOS: display is reported in portrait, when held sideways',
      (tester) async {
    final width = await scalingWidth(tester, const Size(1376, 1032),
        display: const Size(1032, 1376));
    expect(width, closeTo(516, 0.01));
  });

  group('split screen', () {
    testWidgets('phone, one above the other', (tester) async {
      final width = await scalingWidth(tester, const Size(411.4, 450),
          display: const Size(411.4, 918.1));
      expect(width, closeTo(225, 0.01));
    });

    testWidgets('unfolded foldable, side by side', (tester) async {
      final width = await scalingWidth(tester, const Size(420, 882.9),
          display: const Size(851.7, 882.9));
      expect(width, closeTo(420, 0.01));
    });

    testWidgets('wide window uses its height', (tester) async {
      final width = await scalingWidth(tester, const Size(851.7, 435),
          display: const Size(851.7, 882.9));
      expect(width, closeTo(435, 0.01));
    });
  });
}
