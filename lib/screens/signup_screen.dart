import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_entry.dart';
import '../widgets/app_widgets.dart';
import 'login_screen.dart';
import 'home_screen.dart';

/// Screen 1.5 — Sign Up (Create Account).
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

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  void _signUp() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (_, _, _) => const HomeScreen(),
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
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 25 * scaleX, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Logo
              FadeSlideEntry(
                delay: const Duration(milliseconds: 0),
                child: Image.asset(
                  'assets/images/logo.png',
                  width: 130 * scaleX,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 28),
              // Title
              FadeSlideEntry(
                delay: const Duration(milliseconds: 60),
                child: Text(
                  'Sign Up For Free',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.heading(color: AppColors.ink),
                ),
              ),
              const SizedBox(height: 28),
              // Name field
              FadeSlideEntry(
                delay: const Duration(milliseconds: 120),
                child: AppTextField(
                  hint: 'Name',
                  controller: _nameCtrl,
                  prefixIcon: Icons.person_outline_rounded,
                ),
              ),
              const SizedBox(height: 14),
              // Email field
              FadeSlideEntry(
                delay: const Duration(milliseconds: 180),
                child: AppTextField(
                  hint: 'Email',
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Icons.mail_outline_rounded,
                ),
              ),
              const SizedBox(height: 14),
              // Password field
              FadeSlideEntry(
                delay: const Duration(milliseconds: 240),
                child: AppTextField(
                  hint: 'Password',
                  controller: _passwordCtrl,
                  obscureText: _obscurePassword,
                  prefixIcon: Icons.lock_outline_rounded,
                  suffixIcon: _obscurePassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  onSuffixTap: () => setState(() => _obscurePassword = !_obscurePassword),
                ),
              ),
              const SizedBox(height: 28),
              // Checkboxes (simplified)
              Row(
                children: [
                  Checkbox(value: true, onChanged: (_) {}),
                  const Text('Keep Me Signed In'),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Checkbox(value: false, onChanged: (_) {}),
                  const Text('Email Me About Special Pricing'),
                ],
              ),
              const SizedBox(height: 28),
              // Sign Up button
              SpringPopEntry(
                delay: const Duration(milliseconds: 400),
                child: SizedBox(
                  width: 175 * scaleX,
                  child: AppPrimaryButton(
                    label: 'Create Account',
                    onTap: _signUp,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Link back to Login
              FadeSlideEntry(
                delay: const Duration(milliseconds: 450),
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      PageRouteBuilder(
                        transitionDuration: const Duration(milliseconds: 300),
                        pageBuilder: (_, _, _) => const LoginScreen(),
                        transitionsBuilder: (_, anim, _, child) {
                          final slide = Tween<Offset>(
                            begin: const Offset(-1, 0),
                            end: Offset.zero,
                          ).chain(CurveTween(curve: Curves.easeOut)).animate(anim);
                          return SlideTransition(position: slide, child: child);
                        },
                      ),
                    );
                  },
                  child: RichText(
                    text: TextSpan(
                      text: "Already have an account? ",
                      style: AppTextStyles.caption(color: AppColors.ink),
                      children: [
                        TextSpan(
                          text: 'Login',
                          style: AppTextStyles.captionBold(color: AppColors.amberDark)
                              .copyWith(decoration: TextDecoration.underline),
                        ),
                      ],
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
