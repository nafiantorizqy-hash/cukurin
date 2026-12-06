import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../theme/app_theme.dart';

/// Soft amber back button matching Figma `Icon Back` (45x45, radius 15).
class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => Navigator.of(context).maybePop(),
      child: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          color: AppColors.amber.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(15),
        ),
        child: const Icon(
          Icons.chevron_left_rounded,
          color: AppColors.amberDark,
          size: 28,
        ),
      ),
    );
  }
}

/// Notification bell square button matching Figma `Icon Notification`.
class AppNotificationButton extends StatelessWidget {
  const AppNotificationButton({
    super.key,
    required this.onTap,
    this.hasUnread = true,
  });

  final VoidCallback onTap;
  final bool hasUnread;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 45,
        height: 45,
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(15),
          boxShadow: AppShadows.card,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            const Icon(
              Icons.notifications_none_rounded,
              color: AppColors.infoBlue,
              size: 24,
            ),
            if (hasUnread)
              Positioned(
                top: 10,
                right: 11,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.danger,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Card-style input field matching Figma `Rectangle` inputs (radius 15 or 22).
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
    this.borderRadius = 15,
    this.height = 57,
  });

  final String hint;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final bool obscureText;
  final TextEditingController? controller;
  final TextInputType? keyboardType;
  final VoidCallback? onSuffixTap;
  final double borderRadius;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: AppColors.inputBorder, width: 1),
        boxShadow: AppShadows.input,
      ),
      alignment: Alignment.center,
      child: TextField(
        controller: controller,
        obscureText: obscureText,
        keyboardType: keyboardType,
        style: AppTextStyles.body(color: AppColors.ink),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: AppTextStyles.body(
            color: AppColors.bodyMuted.withValues(alpha: 0.3),
          ),
          prefixIcon: prefixIcon != null
              ? Icon(
                  prefixIcon,
                  color: AppColors.gray.withValues(alpha: 0.75),
                  size: 20,
                )
              : null,
          suffixIcon: suffixIcon != null
              ? GestureDetector(
                  onTap: onSuffixTap,
                  child: Icon(
                    suffixIcon,
                    color: AppColors.gray.withValues(alpha: 0.75),
                    size: 20,
                  ),
                )
              : null,
          contentPadding: EdgeInsets.symmetric(
            horizontal: prefixIcon != null ? 14 : 22,
            vertical: 16,
          ),
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            borderSide: const BorderSide(color: AppColors.amber, width: 1.5),
          ),
        ),
      ),
    );
  }
}

/// Primary dark charcoal gradient CTA button with amber text.
class AppPrimaryButton extends StatelessWidget {
  const AppPrimaryButton({
    super.key,
    required this.label,
    this.onTap,
    this.width,
    this.height = 57,
    this.textColor = AppColors.amber,
    this.fontSize = 16,
    this.borderRadius = 15,
  });

  final String label;
  final VoidCallback? onTap;
  final double? width;
  final double height;
  final Color textColor;
  final double fontSize;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          gradient: AppGradients.button,
          borderRadius: BorderRadius.circular(borderRadius),
          boxShadow: AppShadows.button,
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: AppTextStyles.subheading(color: textColor).copyWith(
            fontSize: fontSize,
          ),
        ),
      ),
    );
  }
}

/// White card social button (Facebook / Google) matching Figma `1.4 Sign up`.
class AppSocialButton extends StatelessWidget {
  const AppSocialButton({
    super.key,
    required this.label,
    required this.iconPath,
    this.onTap,
  });

  final String label;
  final String iconPath;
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
            Text(label, style: AppTextStyles.bodyMedium(color: AppColors.ink)),
          ],
        ),
      ),
    );
  }
}

/// Circular dark gradient checkbox matching Figma `1.5 Sign in`.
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
      behavior: HitTestBehavior.opaque,
      child: Row(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 22,
            height: 22,
            decoration: BoxDecoration(
              gradient: value ? AppGradients.button : null,
              color: value ? null : AppColors.white,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: value ? AppColors.charcoal : AppColors.inputBorder,
                width: 1,
              ),
              boxShadow: AppShadows.input,
            ),
            child: value
                ? const Icon(Icons.check, size: 14, color: AppColors.white)
                : null,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              label,
              style: AppTextStyles.caption(
                color: Colors.black.withValues(alpha: 0.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Brand header logo matching Figma `Logo` group (`CUKURIN` + `Deliver Cut Hair`).
class CukurinBrandLogo extends StatelessWidget {
  const CukurinBrandLogo({
    super.key,
    this.width = 191,
    this.height = 226,
  });

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/logo.png',
      width: width,
      height: height,
      fit: BoxFit.contain,
    );
  }
}

/// Real photo container with rounded corners or circle and clean charcoal fallback.
class AppPhotoAvatar extends StatelessWidget {
  const AppPhotoAvatar({
    super.key,
    required this.imagePath,
    required this.width,
    required this.height,
    this.borderRadius = 16,
    this.isCircle = false,
    this.borderColor,
    this.borderWidth = 0,
    this.fallbackText,
    this.fallbackIcon = Icons.content_cut_rounded,
  });

  final String imagePath;
  final double width;
  final double height;
  final double borderRadius;
  final bool isCircle;
  final Color? borderColor;
  final double borderWidth;
  final String? fallbackText;
  final IconData fallbackIcon;

  @override
  Widget build(BuildContext context) {
    final border = borderColor != null && borderWidth > 0
        ? Border.all(color: borderColor!, width: borderWidth)
        : null;

    Widget image = Image.asset(
      imagePath,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => Container(
        width: width,
        height: height,
        color: AppColors.charcoal,
        alignment: Alignment.center,
        child: fallbackText != null
            ? Text(
                fallbackText!,
                style: AppTextStyles.subheading(color: AppColors.amber),
              )
            : Icon(
                fallbackIcon,
                color: AppColors.amber,
                size: (width * 0.42).clamp(18.0, 38.0).toDouble(),
              ),
      ),
    );

    if (isCircle) {
      return Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.charcoal,
          border: border,
        ),
        padding: borderWidth > 0 ? EdgeInsets.all(borderWidth) : null,
        child: ClipOval(child: image),
      );
    }

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.charcoal,
        borderRadius: BorderRadius.circular(borderRadius),
        border: border,
      ),
      clipBehavior: Clip.antiAlias,
      child: image,
    );
  }
}
