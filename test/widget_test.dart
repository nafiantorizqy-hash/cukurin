import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cukurin/main.dart';
import 'package:cukurin/screens/onboarding_screen1.dart';

void main() {
  testWidgets('SplashScreen shows logo and transitions to Onboarding 1 after 2 seconds', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CukurinApp());

    // SplashScreen tampil lebih dulu dengan logo.
    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.byType(OnboardingScreen1), findsNothing);
    expect(find.byType(Image), findsOneWidget);

    // Tunggu timer navigasi 2 detik lalu selesaikan transisi halaman.
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.byType(SplashScreen), findsNothing);
    expect(find.byType(OnboardingScreen1), findsOneWidget);
  });
}
