import 'package:material_ui/material_ui.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/animated_entry.dart';
import '../../../core/widgets/app_widgets.dart';

/// Screen 1.30 — Notification matching Figma node 169:20802.
class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  (IconData, Color) _styleForType(String type) {
    switch (type) {
      case 'success':
        return (Icons.check_circle_rounded, AppColors.success);
      case 'canceled':
        return (Icons.cancel_rounded, AppColors.danger);
      default:
        return (Icons.monetization_on_rounded, AppColors.amber);
    }
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppState.instance;

    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final items = appState.notifications;

        return Scaffold(
          backgroundColor: AppColors.offWhite,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const AppBackButton(),
                      if (appState.hasUnreadNotifications)
                        TextButton(
                          onPressed: appState.markAllNotificationsRead,
                          child: Text(
                            'Tandai dibaca',
                            style: AppTextStyles.captionBold(
                              color: AppColors.amberDark,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Text(
                      'Notification',
                      style: AppTextStyles.title(color: AppColors.ink),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Expanded(
                    child: items.isEmpty
                        ? Center(
                            child: Text(
                              'Belum ada notifikasi',
                              style: AppTextStyles.body(color: AppColors.gray),
                            ),
                          )
                        : ListView.separated(
                            itemCount: items.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 16),
                            itemBuilder: (context, index) {
                              final item = items[index];
                              final (icon, color) = _styleForType(item.type);
                              return FadeSlideEntry(
                                delay: Duration(milliseconds: index * 70),
                                child: Container(
                                  padding: const EdgeInsets.all(18),
                                  decoration: BoxDecoration(
                                    color: item.isRead
                                        ? AppColors.white
                                        : AppColors.amberTint,
                                    borderRadius: BorderRadius.circular(22),
                                    boxShadow: AppShadows.input,
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 52,
                                        height: 52,
                                        decoration: BoxDecoration(
                                          color: color.withValues(alpha: 0.12),
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(
                                          icon,
                                          color: color,
                                          size: 30,
                                        ),
                                      ),
                                      const SizedBox(width: 16),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              item.title,
                                              style: AppTextStyles.bodyMedium(
                                                color: AppColors.ink,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              item.time,
                                              style: AppTextStyles.caption(
                                                color: AppColors.gray,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      if (!item.isRead)
                                        Container(
                                          width: 8,
                                          height: 8,
                                          decoration: const BoxDecoration(
                                            color: AppColors.amberDark,
                                            shape: BoxShape.circle,
                                          ),
                                        ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
