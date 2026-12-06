import 'package:material_ui/material_ui.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/animated_entry.dart';
import '../../../core/widgets/app_widgets.dart';

/// Screen 1.26 / 1.38a — Booking Success & Rating matching Figma Series 7.
class BookingSuccessScreen extends StatefulWidget {
  const BookingSuccessScreen({super.key});

  @override
  State<BookingSuccessScreen> createState() => _BookingSuccessScreenState();
}

class _BookingSuccessScreenState extends State<BookingSuccessScreen> {
  int _stars = 4;
  final _feedbackCtrl = TextEditingController();

  @override
  void dispose() {
    _feedbackCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 24),
          child: Column(
            children: [
              const Spacer(),
              SpringPopEntry(
                delay: const Duration(milliseconds: 80),
                child: Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    color: AppColors.charcoal,
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.amber, width: 3),
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    color: AppColors.amber,
                    size: 52,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Thank You!\nBooking Confirmed',
                textAlign: TextAlign.center,
                style: AppTextStyles.title(color: AppColors.ink),
              ),
              const SizedBox(height: 10),
              Text(
                'Please rate your barber experience',
                style: AppTextStyles.caption(color: AppColors.gray),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (i) {
                  final filled = i < _stars;
                  return GestureDetector(
                    onTap: () => setState(() => _stars = i + 1),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Icon(
                        filled ? Icons.star_rounded : Icons.star_border_rounded,
                        color: AppColors.amber,
                        size: 36,
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 24),
              AppTextField(
                hint: 'Leave feedback',
                controller: _feedbackCtrl,
                prefixIcon: Icons.edit_outlined,
              ),
              const Spacer(),
              Row(
                children: [
                  Expanded(
                    child: AppPrimaryButton(
                      label: 'Submit',
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Terima kasih atas rating $_stars★ Anda!',
                            ),
                          ),
                        );
                        Navigator.of(context).pop();
                      },
                    ),
                  ),
                  const SizedBox(width: 14),
                  GestureDetector(
                    onTap: () => Navigator.of(context).pop(),
                    child: Container(
                      height: 57,
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      decoration: BoxDecoration(
                        color: AppColors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: AppShadows.input,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'Skip',
                        style: AppTextStyles.subheading(
                          color: AppColors.amberDark,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
