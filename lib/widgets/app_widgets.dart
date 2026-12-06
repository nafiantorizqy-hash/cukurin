import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../theme/app_theme.dart';

/// Reusable styled text input field matching the Figma card-style inputs.
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.hint,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.controller,
    this.keyboardType,
    this.onSuffixTap,
  });

  final String hint;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final bool obscureText;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final VoidCallback? onSuffixTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 57,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: AppShadows.input,
      ),
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: AppTextStyles.body(color: AppColors.ink),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: AppTextStyles.body(color: AppColors.ink.withValues(alpha: 0.3)),
          prefixIcon: prefixIcon != null
              ? Icon(prefixIcon, color: AppColors.ink.withValues(alpha: 0.5), size: 20)
              : null,
          suffixIcon: suffixIcon != null
              ? GestureDetector(
                  onTap: onSuffixTap,
                  child: Icon(suffixIcon,
                      color: AppColors.ink.withValues(alpha: 0.5), size: 20),
                )
              : null,
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: const BorderSide(color: AppColors.amber, width: 1.5),
          ),
        ),
      ),
    );
  }
}

/// Dark gradient button (primary CTA).
class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.label,
    this.onTap,
    this.width,
    this.height = 57,
    this.textColor = AppColors.amber,
    this.fontSize = 16,
  });

  final String label;
  final VoidCallback? onTap;
  final double? width;
  final double height;
  final Color textColor;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          gradient: AppGradients.button,
          borderRadius: BorderRadius.circular(15),
          boxShadow: AppShadows.button,
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: AppTextStyles.subheading(color: textColor),
        ),
      ),
    );
  }
}

/// White card social button (Facebook / Google).
class AppSocialButton extends StatelessWidget {
  const AppSocialButton({
    super.key,
    required this.label,
    required this.iconPath,
    this.onTap,
  });

  final String label;
  final String iconPath; // asset path
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 57,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: AppColors.inputBorder, width: 1),
          boxShadow: AppShadows.input,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(iconPath, width: 22, height: 22),
            const SizedBox(width: 10),
            Text(label, style: AppTextStyles.captionBold(color: AppColors.ink)),
          ],
        ),
      ),
    );
  }
}

/// Dark checkbox with white tick (Figma spec).
class AppCheckbox extends StatelessWidget {
  const AppCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    required this.label,
  });

  final bool value;
  final ValueChanged<bool?> onChanged;
  final String label;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: value ? AppColors.charcoal : AppColors.white,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(
                  color: value ? AppColors.charcoal : AppColors.gray, width: 1.5),
              boxShadow: value ? [] : AppShadows.input,
            ),
            child: value
                ? const Icon(Icons.check, size: 14, color: AppColors.white)
                : null,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(label,
                style: AppTextStyles.caption(color: AppColors.ink)),
          ),
        ],
      ),
    );
  }
}
