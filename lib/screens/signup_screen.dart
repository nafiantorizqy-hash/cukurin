import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_entry.dart';
import '../widgets/app_widgets.dart';
import 'home_screen.dart';

/// Screen 1.5 — Sign Up / "Sign Up For Free".
/// Name, email, password inputs; two checkboxes; "Create Account" CTA.
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _obscurePassword = true;
  bool _keepSignedIn = false;
  bool _emailOffers = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  void _createAccount() {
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

              const SizedBox(height: 24),

              // ── Title ─────────────────────────────────────────────────────
              FadeSlideEntry(
                delay: const Duration(milliseconds: 60),
                child: Text(
                  'Sign Up For Free',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.heading(color: AppColors.ink),
                ),
              ),

              const SizedBox(height: 28),

              // ── Name field ────────────────────────────────────────────────
              FadeSlideEntry(
                delay: const Duration(milliseconds: 110),
                child: AppTextField(
                  hint: 'Full Name',
                  controller: _nameCtrl,
                  prefixIcon: Icons.person_outline_rounded,
                  keyboardType: TextInputType.name,
                ),
              ),

              const SizedBox(height: 14),

              // ── Email field ───────────────────────────────────────────────
              FadeSlideEntry(
                delay: const Duration(milliseconds: 160),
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
                delay: const Duration(milliseconds: 210),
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

              const SizedBox(height: 24),

              // ── Checkboxes ────────────────────────────────────────────────
              FadeSlideEntry(
                delay: const Duration(milliseconds: 270),
                child: AppCheckbox(
                  value: _keepSignedIn,
                  onChanged: (v) => setState(() => _keepSignedIn = v ?? false),
                  label: 'Keep Me Signed In',
                ),
              ),

              const SizedBox(height: 14),

              FadeSlideEntry(
                delay: const Duration(milliseconds: 310),
                child: AppCheckbox(
                  value: _emailOffers,
                  onChanged: (v) => setState(() => _emailOffers = v ?? false),
                  label: 'Email Me About Special Pricing',
                ),
              ),

              const SizedBox(height: 32),

              // ── Create Account button ─────────────────────────────────────
              SpringPopEntry(
                delay: const Duration(milliseconds: 380),
                child: SizedBox(
                  width: 175 * scaleX,
                  child: AppPrimaryButton(
                    label: 'Create Account',
                    onTap: _createAccount,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // ── Already have account link ──────────────────────────────────
              FadeSlideEntry(
                delay: const Duration(milliseconds: 430),
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: RichText(
                    text: TextSpan(
                      text: 'Already have an account? ',
                      style: AppTextStyles.caption(color: AppColors.ink),
                      children: [
                        TextSpan(
                          text: 'Login',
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
