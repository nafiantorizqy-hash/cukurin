import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_entry.dart';
import 'login_screen.dart';

/// Screen 1.2 — Onboarding second page with tilted barber images and CTA.
class OnboardingScreen2 extends StatelessWidget {
  const OnboardingScreen2({super.key});

  void _goLogin(BuildContext context) {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (_, _, _) => const LoginScreen(),
        transitionsBuilder: (_, anim, _, child) {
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
    final scaleX = size.width / 375;
    final scaleY = size.height / 812;
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Images row top
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FadeSlideEntry(
                    delay: const Duration(milliseconds: 14),
                    slideOffset: 32,
                    child: Transform.rotate(
                      angle: 1.38, // ~79°
                      child: Image.asset(
                        'assets/images/barber2.png',
                        width: 132 * scaleX,
                        height: 133 * scaleY,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  FadeSlideEntry(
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
                  const SizedBox(width: 8),
                  FadeSlideEntry(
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
                ],
              ),
              const SizedBox(height: 40),
              // Title text
              FadeSlideEntry(
                delay: const Duration(milliseconds: 54),
                child: Text(
                  'Find your Comfort Style here',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.heading(color: AppColors.ink),
                ),
              ),
              const SizedBox(height: 12),
              // Subtitle text
              FadeSlideEntry(
                delay: const Duration(milliseconds: 62),
                child: Text(
                  'Here You Can find a master cut or cukur for your style. Enjoy!',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.body(color: AppColors.ink),
                ),
              ),
              const SizedBox(height: 32),
              // Next button
              SpringPopEntry(
                delay: const Duration(milliseconds: 96),
                child: SizedBox(
                  width: 157,
                  height: 57,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.charcoal,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: () => _goLogin(context),
                    child: Text(
                      'Next',
                      style: AppTextStyles.captionBold(color: AppColors.amberDark),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
