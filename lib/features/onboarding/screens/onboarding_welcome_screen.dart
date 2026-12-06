import 'package:material_ui/material_ui.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/animated_entry.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../auth/screens/login_screen.dart';

/// Screen 1.2 — Clean, aligned barber tools showcase matching Figma node 169:18001.
class OnboardingWelcomeScreen extends StatelessWidget {
  const OnboardingWelcomeScreen({super.key});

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
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: (constraints.maxHeight - 48)
                      .clamp(0.0, double.infinity),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(height: 16),
                    // Aligned & straight barber tools showcase (no skewed rotation)
                    FadeSlideEntry(
                      delay: const Duration(milliseconds: 84),
                      duration: const Duration(milliseconds: 450),
                      slideOffset: 28,
                      child: SizedBox(
                        width: 296,
                        child: Column(
                          children: [
                            Container(
                              width: 196,
                              height: 196,
                              padding: const EdgeInsets.all(22),
                              decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(36),
                                border: Border.all(
                                  color: AppColors.amber.withValues(alpha: 0.25),
                                  width: 1.5,
                                ),
                                boxShadow: AppShadows.card,
                              ),
                              child: Image.asset(
                                'assets/images/scissors_comb.png',
                                fit: BoxFit.contain,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _ToolChipCard(
                                  assetPath: 'assets/images/barber_pole.png',
                                  label: 'Home Service',
                                  delay: const Duration(milliseconds: 160),
                                ),
                                const SizedBox(width: 14),
                                _ToolChipCard(
                                  assetPath: 'assets/images/barber2.png',
                                  label: 'Master Barber',
                                  delay: const Duration(milliseconds: 220),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    // Title & subtitle block
                    FadeSlideEntry(
                      delay: const Duration(milliseconds: 300),
                      duration: const Duration(milliseconds: 450),
                      slideOffset: 28,
                      child: SizedBox(
                        width: 264,
                        child: Column(
                          children: [
                            Text(
                              'Find your Comfort Style here',
                              textAlign: TextAlign.center,
                              style: AppTextStyles.heading(color: AppColors.ink),
                            ),
                            const SizedBox(height: 14),
                            Text(
                              'Here You Can find a master cut or cukur for your style. Enjoy!',
                              textAlign: TextAlign.center,
                              style: AppTextStyles.caption(
                                color: Colors.black,
                              ).copyWith(height: 1.8),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    // CTA Button with spring pop
                    SpringPopEntry(
                      delay: const Duration(milliseconds: 480),
                      duration: const Duration(milliseconds: 500),
                      child: AppPrimaryButton(
                        width: 157,
                        label: 'Next',
                        onTap: () => _goLogin(context),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _ToolChipCard extends StatelessWidget {
  const _ToolChipCard({
    required this.assetPath,
    required this.label,
    required this.delay,
  });

  final String assetPath;
  final String label;
  final Duration delay;

  @override
  Widget build(BuildContext context) {
    return FadeSlideEntry(
      delay: delay,
      duration: const Duration(milliseconds: 420),
      slideOffset: 20,
      child: Container(
        width: 136,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: AppColors.amberTint,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: AppColors.amber.withValues(alpha: 0.25),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Image.asset(
                assetPath,
                fit: BoxFit.contain,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.micro(color: AppColors.ink).copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
