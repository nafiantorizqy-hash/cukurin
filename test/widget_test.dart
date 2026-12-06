import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:cukurin/features/auth/screens/login_screen.dart';
import 'package:cukurin/features/home/screens/main_shell_screen.dart';
import 'package:cukurin/features/onboarding/screens/onboarding_splash_screen.dart';
import 'package:cukurin/features/onboarding/screens/onboarding_welcome_screen.dart';
import 'package:cukurin/main.dart';

void main() {
  testWidgets(
    'Onboarding transitions to Login, Home, and Profile Account Dashboard',
    (WidgetTester tester) async {
      await tester.pumpWidget(const CukurinApp());

      expect(find.byType(OnboardingSplashScreen), findsOneWidget);
      expect(find.byType(OnboardingWelcomeScreen), findsNothing);
      expect(find.byType(Image), findsOneWidget);

      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();

      expect(find.byType(OnboardingSplashScreen), findsNothing);
      expect(find.byType(OnboardingWelcomeScreen), findsOneWidget);

      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();

      expect(find.byType(LoginScreen), findsOneWidget);

      await tester.tap(find.text('Login'));
      await tester.pumpAndSettle();

      expect(find.byType(MainShellScreen), findsOneWidget);

      await tester.tap(find.byIcon(Icons.person_rounded));
      await tester.pumpAndSettle();

      expect(find.text('CUKURIN Wallet'), findsOneWidget);
      expect(find.text('Tautan Akun'), findsOneWidget);
      expect(find.text('Pengaturan Aplikasi'), findsOneWidget);
    },
  );
}
