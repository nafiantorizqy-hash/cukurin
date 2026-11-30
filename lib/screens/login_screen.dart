import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_entry.dart';
import '../widgets/app_widgets.dart';
import 'signup_screen.dart';
import 'home_screen.dart';

/// Screen 1.4 — Login / "Login To Your Account".
/// White background, logo top, email+password card inputs,
/// social auth buttons, forgot password link, login CTA button.
/// Elements stagger in with fade+slide; CTA spring-pops.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  void _login() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (_, __, ___) => const HomeScreen(),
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
    final scaleX = size.width / 375;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding:
              EdgeInsets.symmetric(horizontal: 25 * scaleX, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ── Logo ──────────────────────────────────────────────────────
              FadeSlideEntry(
                delay: const Duration(milliseconds: 0),
                child: Image.asset(
                  'assets/images/logo.png',
                  width: 130 * scaleX,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 28),

              // ── Title ─────────────────────────────────────────────────────
              FadeSlideEntry(
                delay: const Duration(milliseconds: 60),
                child: Text(
                  'Login To Your Account',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.heading(color: AppColors.ink),
                ),
              ),

              const SizedBox(height: 28),

              // ── Email field ───────────────────────────────────────────────
              FadeSlideEntry(
                delay: const Duration(milliseconds: 120),
                child: AppTextField(
                  hint: 'Email',
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Icons.mail_outline_rounded,
                ),
              ),

              const SizedBox(height: 14),

              // ── Password field ────────────────────────────────────────────
              FadeSlideEntry(
                delay: const Duration(milliseconds: 180),
                child: AppTextField(
                  hint: 'Password',
                  controller: _passwordCtrl,
                  obscureText: _obscurePassword,
                  prefixIcon: Icons.lock_outline_rounded,
                  suffixIcon: _obscurePassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  onSuffixTap: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                ),
              ),

              const SizedBox(height: 28),

              // ── Divider ───────────────────────────────────────────────────
              FadeSlideEntry(
                delay: const Duration(milliseconds: 230),
                child: Row(
                  children: [
                    const Expanded(
                        child: Divider(color: Color(0xFFE5E7EB), height: 1)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text(
                        'Or Continue With',
                        style: AppTextStyles.captionBold(color: AppColors.ink),
                      ),
                    ),
                    const Expanded(
                        child: Divider(color: Color(0xFFE5E7EB), height: 1)),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ── Social buttons ────────────────────────────────────────────
              FadeSlideEntry(
                delay: const Duration(milliseconds: 290),
                child: Row(
                  children: [
                    Expanded(
                      child: AppSocialButton(
                        label: 'Facebook',
                        iconPath: 'assets/icons/facebook_icon.svg',
                      ),
                    ),
                    SizedBox(width: 15 * scaleX),
                    Expanded(
                      child: AppSocialButton(
                        label: 'Google',
                        iconPath: 'assets/icons/google_icon.svg',
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // ── Forgot password ───────────────────────────────────────────
              FadeSlideEntry(
                delay: const Duration(milliseconds: 340),
                child: GestureDetector(
                  onTap: () {},
                  child: Text(
                    'Forgot Your Password?',
                    style: AppTextStyles.caption(color: AppColors.amberDark)
                        .copyWith(
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.amberDark),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // ── Login button ──────────────────────────────────────────────
              SpringPopEntry(
                delay: const Duration(milliseconds: 400),
                child: SizedBox(
                  width: 141 * scaleX,
                  child: AppPrimaryButton(
                    label: 'Login',
                    onTap: _login,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // ── Sign up link ──────────────────────────────────────────────
              FadeSlideEntry(
                delay: const Duration(milliseconds: 450),
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      PageRouteBuilder(
                        transitionDuration: const Duration(milliseconds: 300),
                        pageBuilder: (_, __, ___) => const SignUpScreen(),
                        transitionsBuilder: (_, anim, __, child) {
                          final slide = Tween<Offset>(
                            begin: const Offset(1, 0),
                            end: Offset.zero,
                          )
                              .chain(CurveTween(curve: Curves.easeOut))
                              .animate(anim);
                          return SlideTransition(
                              position: slide, child: child);
                        },
                      ),
                    );
                  },
                  child: RichText(
                    text: TextSpan(
                      text: "Don't have an account? ",
                      style:
                          AppTextStyles.caption(color: AppColors.ink),
                      children: [
                        TextSpan(
                          text: 'Sign Up',
                          style: AppTextStyles.captionBold(
                                  color: AppColors.amberDark)
                              .copyWith(
                                  decoration: TextDecoration.underline,
                                  decorationColor: AppColors.amberDark),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
