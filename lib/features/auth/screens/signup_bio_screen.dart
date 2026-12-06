import 'package:material_ui/material_ui.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/animated_entry.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../home/screens/main_shell_screen.dart';

/// Screen 1.6 — "Fill in your bio to get started" matching Figma node 169:21661.
class SignupBioScreen extends StatefulWidget {
  const SignupBioScreen({super.key});

  @override
  State<SignupBioScreen> createState() => _SignupBioScreenState();
}

class _SignupBioScreenState extends State<SignupBioScreen> {
  final _firstCtrl = TextEditingController();
  final _lastCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();

  @override
  void dispose() {
    _firstCtrl.dispose();
    _lastCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.offWhite,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppBackButton(),
              const SizedBox(height: 20),
              FadeSlideEntry(
                delay: const Duration(milliseconds: 80),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Fill in your bio to get\nstarted',
                        style: AppTextStyles.title(color: AppColors.ink),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'This data will be displayed in your account\nprofile for security',
                        style: AppTextStyles.caption(color: Colors.black)
                            .copyWith(height: 1.8),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 28),
              FadeSlideEntry(
                delay: const Duration(milliseconds: 160),
                child: Column(
                  children: [
                    AppTextField(
                      hint: 'First Name',
                      controller: _firstCtrl,
                      borderRadius: 22,
                      height: 61,
                    ),
                    const SizedBox(height: 20),
                    AppTextField(
                      hint: 'Last Name',
                      controller: _lastCtrl,
                      borderRadius: 22,
                      height: 61,
                    ),
                    const SizedBox(height: 20),
                    AppTextField(
                      hint: 'Mobile Number',
                      controller: _phoneCtrl,
                      keyboardType: TextInputType.phone,
                      borderRadius: 22,
                      height: 61,
                    ),
                  ],
                ),
              ),
              const Spacer(),
              Center(
                child: SpringPopEntry(
                  delay: const Duration(milliseconds: 260),
                  child: AppPrimaryButton(
                    width: 157,
                    label: 'Next',
                    onTap: () {
                      final fullName =
                          '${_firstCtrl.text.trim()} ${_lastCtrl.text.trim()}'
                              .trim();
                      AppState.instance.updateProfile(
                        name: fullName.isEmpty ? null : fullName,
                        phone: _phoneCtrl.text.trim().isEmpty
                            ? null
                            : _phoneCtrl.text.trim(),
                      );
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(
                          builder: (_) => const MainShellScreen(),
                        ),
                        (_) => false,
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(height: 28),
            ],
          ),
        ),
      ),
    );
  }
}
