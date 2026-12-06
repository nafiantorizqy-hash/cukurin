import 'package:material_ui/material_ui.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/animated_entry.dart';
import '../../../core/widgets/app_widgets.dart';

/// Screen 1.13 — "Forgot password?" Via Method matching Figma node 169:23789.
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  int _selectedMethod = 0;

  void _openResetSheet() {
    final otpCtrl = TextEditingController();
    final passCtrl = TextEditingController();
    final targetLabel = _selectedMethod == 0
        ? AppState.instance.userPhone
        : AppState.instance.userEmail;
    var obscure = true;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetCtx) {
        return StatefulBuilder(
          builder: (sheetCtx, setModalState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                24,
                20,
                24,
                MediaQuery.of(sheetCtx).viewInsets.bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 48,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.amberTint,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Verifikasi & Reset Password',
                    style: AppTextStyles.heading(color: AppColors.ink),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Kode OTP 4 digit telah dikirim ke $targetLabel (contoh: 1234)',
                    style: AppTextStyles.caption(color: AppColors.gray),
                  ),
                  const SizedBox(height: 18),
                  AppTextField(
                    hint: 'Kode OTP (4 digit)',
                    controller: otpCtrl,
                    keyboardType: TextInputType.number,
                    prefixIcon: Icons.pin_outlined,
                  ),
                  const SizedBox(height: 12),
                  AppTextField(
                    hint: 'Password Baru',
                    controller: passCtrl,
                    obscureText: obscure,
                    prefixIcon: Icons.lock_outline_rounded,
                    suffixIcon: obscure
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                    onSuffixTap: () =>
                        setModalState(() => obscure = !obscure),
                  ),
                  const SizedBox(height: 20),
                  AppPrimaryButton(
                    label: 'Simpan Password Baru',
                    onTap: () {
                      if (otpCtrl.text.trim().length < 4 ||
                          passCtrl.text.trim().length < 4) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Masukkan minimal 4 digit OTP dan 4 karakter password baru',
                            ),
                          ),
                        );
                        return;
                      }
                      Navigator.of(sheetCtx).pop();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Password berhasil diperbarui! Silakan login kembali.',
                          ),
                        ),
                      );
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
            );
          },
        );
      },
    ).whenComplete(() {
      otpCtrl.dispose();
      passCtrl.dispose();
    });
  }

  @override
  Widget build(BuildContext context) {
    final phone = AppState.instance.userPhone;
    final maskedPhone = phone.length >= 4
        ? '••••  ••••  ${phone.substring(phone.length - 4)}'
        : '••••  ••••  4235';
    final email = AppState.instance.userEmail;
    final atIdx = email.indexOf('@');
    final maskedEmail =
        atIdx > 0 ? '••••  ${email.substring(atIdx)}' : '••••  @gmail.com';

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
                delay: const Duration(milliseconds: 60),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Forgot password?',
                        style: AppTextStyles.title(color: AppColors.ink),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Select which contact details should we use to\nreset your password',
                        style: AppTextStyles.caption(color: Colors.black)
                            .copyWith(height: 1.8),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              FadeSlideEntry(
                delay: const Duration(milliseconds: 140),
                child: _MethodCard(
                  icon: Icons.sms_rounded,
                  title: 'Via sms:',
                  subtitle: maskedPhone,
                  selected: _selectedMethod == 0,
                  onTap: () => setState(() => _selectedMethod = 0),
                ),
              ),
              const SizedBox(height: 18),
              FadeSlideEntry(
                delay: const Duration(milliseconds: 220),
                child: _MethodCard(
                  icon: Icons.email_rounded,
                  title: 'Via email:',
                  subtitle: maskedEmail,
                  selected: _selectedMethod == 1,
                  onTap: () => setState(() => _selectedMethod = 1),
                ),
              ),
              const Spacer(),
              Center(
                child: SpringPopEntry(
                  delay: const Duration(milliseconds: 300),
                  child: AppPrimaryButton(
                    width: 157,
                    label: 'Next',
                    onTap: _openResetSheet,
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

class _MethodCard extends StatelessWidget {
  const _MethodCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: selected ? AppColors.amber : AppColors.inputBorder,
            width: selected ? 1.5 : 1,
          ),
          boxShadow: AppShadows.input,
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.amber.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: AppColors.amberDark, size: 24),
            ),
            const SizedBox(width: 18),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.body(color: AppColors.gray),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: AppTextStyles.subheading(color: AppColors.ink),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
