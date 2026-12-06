import 'package:material_ui/material_ui.dart';
import '../../../core/theme/app_theme.dart';

/// Floating 4-tab pill bottom bar matching Figma `Menu Bar` (node 192:2301).
class FloatingBottomNav extends StatelessWidget {
  const FloatingBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.cartCount = 7,
    this.hasUnreadChat = true,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;
  final int cartCount;
  final bool hasUnreadChat;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 0, 10, 12),
      child: Container(
        height: 74,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: AppShadows.bottomBar,
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _NavTabItem(
              icon: Icons.home_rounded,
              label: 'Home',
              selected: currentIndex == 0,
              onTap: () => onTap(0),
            ),
            _NavTabItem(
              icon: Icons.person_rounded,
              label: 'Profile',
              selected: currentIndex == 1,
              onTap: () => onTap(1),
            ),
            _NavTabItem(
              icon: Icons.shopping_cart_rounded,
              label: 'Orders',
              selected: currentIndex == 2,
              badgeText: cartCount > 0 ? '$cartCount' : null,
              onTap: () => onTap(2),
            ),
            _NavTabItem(
              icon: Icons.chat_bubble_rounded,
              label: 'Chat',
              selected: currentIndex == 3,
              showDot: hasUnreadChat,
              onTap: () => onTap(3),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavTabItem extends StatelessWidget {
  const _NavTabItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
    this.badgeText,
    this.showDot = false,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final String? badgeText;
  final bool showDot;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        height: 44,
        padding: EdgeInsets.symmetric(horizontal: selected ? 16 : 12),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.charcoal.withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Icon(
                  icon,
                  size: 24,
                  color: selected
                      ? AppColors.charcoal
                      : AppColors.gray.withValues(alpha: 0.55),
                ),
                if (badgeText != null)
                  Positioned(
                    top: -4,
                    right: -6,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: const BoxDecoration(
                        color: AppColors.danger,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        badgeText!,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  )
                else if (showDot)
                  Positioned(
                    top: -2,
                    right: -3,
                    child: Container(
                      width: 9,
                      height: 9,
                      decoration: const BoxDecoration(
                        color: AppColors.danger,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
              ],
            ),
            if (selected) ...[
              const SizedBox(width: 8),
              Text(
                label,
                style: AppTextStyles.captionBold(color: AppColors.ink),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
