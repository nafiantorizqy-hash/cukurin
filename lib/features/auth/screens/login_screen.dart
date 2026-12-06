import 'package:material_ui/material_ui.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/animated_entry.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../home/screens/main_shell_screen.dart';
import 'forgot_password_screen.dart';
import 'signup_screen.dart';

/// Screen 1.4 — "Login To Your Account" matching Figma node 169:31714.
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

  void _login({String? provider}) {
    final email = _emailCtrl.text.trim();
    if (email.isNotEmpty) {
      final rawName = email.split('@').first.trim();
      final displayName = rawName.isEmpty
          ? null
          : rawName[0].toUpperCase() + rawName.substring(1);
      AppState.instance.updateProfile(
        email: email,
        name: displayName,
      );
    } else if (provider != null) {
      AppState.instance.updateProfile(
        name: 'Steven Rusthee ($provider)',
      );
    }

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (_, _, _) => const MainShellScreen(),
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const FadeSlideEntry(
                delay: Duration.zero,
                child: CukurinBrandLogo(width: 191, height: 215),
              ),
              const SizedBox(height: 24),
              FadeSlideEntry(
                delay: const Duration(milliseconds: 60),
                child: Text(
                  'Login To Your Account',
                  textAlign: TextAlign.center,
                  style: AppTextStyles.heading(color: AppColors.ink).copyWith(
                    fontSize: 20,
                  ),
                ),
              ),
              const SizedBox(height: 28),
              FadeSlideEntry(
                delay: const Duration(milliseconds: 120),
                child: AppTextField(
                  hint: 'Email',
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                ),
              ),
              const SizedBox(height: 12),
              FadeSlideEntry(
                delay: const Duration(milliseconds: 180),
                child: AppTextField(
                  hint: 'Password',
                  controller: _passwordCtrl,
                  obscureText: _obscurePassword,
                  suffixIcon: _obscurePassword
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  onSuffixTap: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                ),
              ),
              const SizedBox(height: 22),
              FadeSlideEntry(
                delay: const Duration(milliseconds: 240),
                child: Text(
                  'Or Continue With',
                  style: AppTextStyles.captionBold(color: AppColors.ink),
                ),
              ),
              const SizedBox(height: 18),
              FadeSlideEntry(
                delay: const Duration(milliseconds: 300),
                child: Row(
                  children: [
                    Expanded(
                      child: AppSocialButton(
                        label: 'Facebook',
                        iconPath: 'assets/icons/facebook_icon.svg',
                        onTap: () => _login(provider: 'Facebook'),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: AppSocialButton(
                        label: 'Google',
                        iconPath: 'assets/icons/google_icon.svg',
                        onTap: () => _login(provider: 'Google'),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              FadeSlideEntry(
                delay: const Duration(milliseconds: 350),
                child: GestureDetector(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const ForgotPasswordScreen(),
                    ),
                  ),
                  child: Text(
                    'Forgot Your Password?',
                    style: AppTextStyles.caption(color: AppColors.amberDark)
                        .copyWith(
                      fontWeight: FontWeight.w500,
                      decoration: TextDecoration.underline,
                      decorationColor: AppColors.amberDark,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 30),
              SpringPopEntry(
                delay: const Duration(milliseconds: 420),
                child: AppPrimaryButton(
                  width: 141,
                  label: 'Login',
                  onTap: _login,
                ),
              ),
              const SizedBox(height: 18),
              FadeSlideEntry(
                delay: const Duration(milliseconds: 470),
                child: GestureDetector(
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const SignUpScreen()),
                  ),
                  child: RichText(
                    text: TextSpan(
                      text: "Don't have an account? ",
                      style: AppTextStyles.caption(color: AppColors.ink),
                      children: [
                        TextSpan(
                          text: 'Sign Up',
                          style: AppTextStyles.captionBold(
                            color: AppColors.amberDark,
                          ).copyWith(
                            decoration: TextDecoration.underline,
                            decorationColor: AppColors.amberDark,
                          ),
                        ),
                      ],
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
