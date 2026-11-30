import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'onboarding_screen2.dart';

/// Screen 1.1 — Onboarding / Splash-logo screen.
/// White background, centered barber-pole logo + CUKURIN text + tagline.
/// Logo group animates in with fade+slide (ease-out 630ms).
/// Auto-navigates to Onboarding 2 after 2.5 s, or tap anywhere to skip.
class OnboardingScreen1 extends StatefulWidget {
  const OnboardingScreen1({super.key});

  @override
  State<OnboardingScreen1> createState() => _OnboardingScreen1State();
}

class _OnboardingScreen1State extends State<OnboardingScreen1>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();

    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 630),
    );

    _fade = Tween<double>(begin: 0, end: 1)
        .chain(CurveTween(curve: Curves.easeOut))
        .animate(_ctrl);

    _slide = Tween<Offset>(
      begin: const Offset(0, 0.04), // 32px / 812 ≈ 0.04
      end: Offset.zero,
    ).chain(CurveTween(curve: Curves.easeOut)).animate(_ctrl);

    _ctrl.forward();

    // Auto-navigate after 2.5 s
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (mounted) _goNext();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  void _goNext() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 350),
        pageBuilder: (_, __, ___) => const OnboardingScreen2(),
        transitionsBuilder: (_, anim, __, child) {
          final slide = Tween<Offset>(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).chain(CurveTween(curve: Curves.easeInOut)).animate(anim);
          return SlideTransition(position: slide, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _goNext,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: Center(
          child: FadeTransition(
            opacity: _fade,
            child: SlideTransition(
              position: _slide,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Barber pole image (logo)
                  Image.asset(
                    'assets/images/barber_pole.png',
                    width: 183,
                    height: 162,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 20),
                  // CUKURIN amber text
                  Text(
                    'CUKURIN',
                    style: AppTextStyles.display(color: AppColors.amberDark)
                        .copyWith(letterSpacing: 2),
                  ),
                  const SizedBox(height: 8),
                  // Tagline
                  Text(
                    'Deliever Cut Hair',
                    style: AppTextStyles.bodyMedium(color: AppColors.ink)
                        .copyWith(letterSpacing: 1),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
