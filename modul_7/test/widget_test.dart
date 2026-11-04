import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:modul_7/main.dart';
import 'package:modul_7/main_material.dart';

void main() {
  Future<void> checkRoundTrip(WidgetTester tester, Widget app) async {
    await tester.pumpWidget(app);
    expect(find.text('Ini Halaman Home'), findsOneWidget);

    final open = find.byKey(const ValueKey('open-tujuan'));
    await tester.ensureVisible(open);
    await tester.pumpAndSettle();
    await tester.tap(open);
    await tester.pumpAndSettle();
    expect(find.text('Ini Halaman Tujuan'), findsOneWidget);
    expect(find.text('Ini Halaman Home'), findsNothing);

    final back = find.byKey(const ValueKey('back-home'));
    await tester.ensureVisible(back);
    await tester.pumpAndSettle();
    await tester.tap(back);
    await tester.pumpAndSettle();
    expect(find.text('Ini Halaman Home'), findsOneWidget);
    expect(tester.takeException(), isNull);
  }

  testWidgets('Named Route membuka Tujuan dan kembali ke Home', (tester) async {
    await checkRoundTrip(tester, const MyApp());
  });

  testWidgets('MaterialPageRoute membuka Tujuan dan kembali ke Home', (
    tester,
  ) async {
    await checkRoundTrip(tester, const MaterialRouteApp());
  });

  testWidgets('Navigasi tetap dapat diakses pada layar kecil', (tester) async {
    tester.view.physicalSize = const Size(320, 480);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await checkRoundTrip(tester, const MyApp());
  });
}
