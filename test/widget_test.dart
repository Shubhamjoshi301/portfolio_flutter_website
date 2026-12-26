import 'dart:ui' show Size;

import 'package:flutter_test/flutter_test.dart';
import 'package:portfolio/main.dart';

void main() {
  testWidgets('portfolio app shows its brand and section navigation', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1440, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MyApp());
    await tester.pump();

    expect(find.text('<Shubham/>'), findsOneWidget);
    expect(find.text('Home'), findsWidgets);
    expect(find.text('About'), findsWidgets);
    expect(find.text('Projects'), findsWidgets);
    expect(find.text('Contact'), findsWidgets);
  });
}
