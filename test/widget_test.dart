import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:doctor/main.dart';

void main() {
  void usePhoneViewport(WidgetTester tester) {
    tester.view.physicalSize = const Size(430, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  testWidgets('home displays the supplied doctor portraits', (tester) async {
    usePhoneViewport(tester);
    await tester.pumpWidget(const CarelyApp());
    await tester.pumpAndSettle();

    expect(find.text('Top doctors'), findsOneWidget);
    expect(find.text('Dr. Emily Carter'), findsOneWidget);
    expect(find.byType(Image), findsWidgets);
  });

  testWidgets('saved tab shows a doctor when their favorite is toggled', (
    tester,
  ) async {
    usePhoneViewport(tester);
    await tester.pumpWidget(const CarelyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.favorite_border_rounded).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Saved'));
    await tester.pumpAndSettle();

    expect(find.text('Your saved doctors'), findsOneWidget);
    expect(find.text('Dr. Emily Carter'), findsOneWidget);
  });

  testWidgets('specialty shortcuts filter by the matching doctor type', (
    tester,
  ) async {
    usePhoneViewport(tester);
    await tester.pumpWidget(const CarelyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Brain'));
    await tester.pumpAndSettle();

    expect(find.text('Dr. James Miller'), findsOneWidget);
    expect(find.text('Dr. Emily Carter'), findsNothing);
  });
}
