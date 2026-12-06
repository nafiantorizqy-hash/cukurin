import 'package:material_ui/material_ui.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/animated_entry.dart';
import '../../../core/widgets/app_widgets.dart';
import 'signup_bio_screen.dart';

/// Screen 1.5 — "Sign Up For Free" matching Figma node 169:32132.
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
  bool _keepSignedIn = true;
  bool _emailSpecialPricing = true;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  void _signUp() {
    AppState.instance.updateProfile(
      name: _nameCtrl.text,
      email: _emailCtrl.text,
    );
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const SignupBioScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const FadeSlideEntry(
                delay: Duration.zero,
                child: CukurinBrandLogo(width: 191, height: 215),
              ),
              const SizedBox(height: 22),
              FadeSlideEntry(
                delay: const Duration(milliseconds: 60),
                child: Text(
                  'Sign Up For Free',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.heading(color: AppColors.ink).copyWith(
                    fontSize: 20,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              FadeSlideEntry(
                delay: const Duration(milliseconds: 120),
                child: AppTextField(
                  hint: 'Anamwp . . |',
                  controller: _nameCtrl,
                  prefixIcon: Icons.person_rounded,
                ),
              ),
              const SizedBox(height: 12),
              FadeSlideEntry(
                delay: const Duration(milliseconds: 180),
                child: AppTextField(
                  hint: 'Email',
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Icons.mail_rounded,
                ),
              ),
              const SizedBox(height: 12),
              FadeSlideEntry(
                delay: const Duration(milliseconds: 240),
                child: AppTextField(
                  hint: 'Password',
                  controller: _passwordCtrl,
                  obscureText: _obscurePassword,
                  prefixIcon: Icons.lock_rounded,
                  suffixIcon: _obscurePassword
                      ? Icons.visibility_rounded
                      : Icons.visibility_off_rounded,
                  onSuffixTap: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                ),
              ),
              const SizedBox(height: 18),
              FadeSlideEntry(
                delay: const Duration(milliseconds: 300),
                child: Column(
                  children: [
                    AppCheckbox(
                      value: _keepSignedIn,
                      onChanged: (v) =>
                          setState(() => _keepSignedIn = v ?? false),
                      label: 'Keep Me Signed In',
                    ),
                    const SizedBox(height: 12),
                    AppCheckbox(
                      value: _emailSpecialPricing,
                      onChanged: (v) =>
                          setState(() => _emailSpecialPricing = v ?? false),
                      label: 'Email Me About Special Pricing',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              SpringPopEntry(
                delay: const Duration(milliseconds: 380),
                child: AppPrimaryButton(
                  width: 175,
                  label: 'Create Account',
                  onTap: _signUp,
                ),
              ),
              const SizedBox(height: 18),
              FadeSlideEntry(
                delay: const Duration(milliseconds: 440),
                child: GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Text(
                    'already have an account?',
                    style: AppTextStyles.caption(color: AppColors.amberDark)
                        .copyWith(
                      fontWeight: FontWeight.w500,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.amberDark,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}
