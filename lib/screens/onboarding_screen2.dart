import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_entry.dart';
import 'login_screen.dart';

/// Screen 1.2 — Onboarding 2.
/// White background, 3 tilted barber-tool images (top half),
/// text + "Next" button (bottom half).
/// Each element animates in with staggered fade+slide; button spring-pops.
class OnboardingScreen2 extends StatelessWidget {
  const OnboardingScreen2({super.key});

  void _goLogin(BuildContext context) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (_, __, ___) => const LoginScreen(),
        transitionsBuilder: (_, anim, __, child) {
          final slide = Tween<Offset>(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).chain(CurveTween(curve: Curves.easeOut)).animate(anim);
          return SlideTransition(position: slide, child: child);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final w = size.width;
    final h = size.height;

    // Scale factors relative to 375 × 812 Figma canvas
    final scaleX = w / 375;
    final scaleY = h / 812;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          // ── Barber tool images (top half, tilted) ──────────────────────────

          // barber2.png — top-left, rotated ~79° CW
          Positioned(
            left: -20 * scaleX,
            top: 60 * scaleY,
            child: FadeSlideEntry(
              delay: const Duration(milliseconds: 14),
              slideOffset: 32,
              child: Transform.rotate(
                angle: 1.38, // ~79° in radians
                child: Image.asset(
                  'assets/images/barber2.png',
                  width: 132 * scaleX,
                  height: 133 * scaleY,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),

          // scissors_comb.png — top-center-right, rotated ~40° CW
          Positioned(
            right: 10 * scaleX,
            top: 20 * scaleY,
            child: FadeSlideEntry(
              delay: const Duration(milliseconds: 21),
              slideOffset: 32,
              child: Transform.rotate(
                angle: 0.70, // ~40°
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(55),
                  child: Image.asset(
                    'assets/images/scissors_comb.png',
                    width: 188 * scaleX,
                    height: 167 * scaleY,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),

          // barber3.png — left, rotated ~-46° (counter-CW)
          Positioned(
            left: 60 * scaleX,
            top: 180 * scaleY,
            child: FadeSlideEntry(
              delay: const Duration(milliseconds: 28),
              slideOffset: 32,
              child: Transform.rotate(
                angle: -0.80, // ~-46°
                child: Image.asset(
                  'assets/images/barber3.png',
                  width: 194 * scaleX,
                  height: 95 * scaleY,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ),

          // ── Bottom text + button ───────────────────────────────────────────
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.symmetric(
                  horizontal: 25 * scaleX, vertical: 32 * scaleY),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Title
                  FadeSlideEntry(
                    delay: const Duration(milliseconds: 54),
                    child: SizedBox(
                      width: 211 * scaleX,
                      child: Text(
                        'Find your Comfort\nStyle here',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.title(color: AppColors.ink),
                      ),
                    ),
                  ),

                  SizedBox(height: 16 * scaleY),

                  // Subtitle
                  FadeSlideEntry(
                    delay: const Duration(milliseconds: 70),
                    child: SizedBox(
                      width: 244 * scaleX,
                      child: Text(
                        'Here You Can find a master cut or cukur for your style. Enjoy!',
                        textAlign: TextAlign.center,
                        style:
                            AppTextStyles.caption(color: AppColors.ink.withOpacity(0.7)),
                      ),
                    ),
                  ),

                  SizedBox(height: 32 * scaleY),

                  // Next button — spring pop
                  SpringPopEntry(
                    delay: const Duration(milliseconds: 96),
                    child: GestureDetector(
                      onTap: () => _goLogin(context),
                      child: Container(
                        width: 157 * scaleX,
                        height: 57,
                        decoration: BoxDecoration(
                          gradient: AppGradients.button,
                          borderRadius: BorderRadius.circular(15),
                          boxShadow: AppShadows.button,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'Next',
                          style: AppTextStyles.subheading(color: AppColors.amber),
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: 20 * scaleY),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
