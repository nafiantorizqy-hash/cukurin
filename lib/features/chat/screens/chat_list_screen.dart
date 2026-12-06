import 'package:material_ui/material_ui.dart';
import '../../../core/data/mock_data.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/animated_entry.dart';
import '../../../core/widgets/app_widgets.dart';
import 'chat_detail_screen.dart';

/// Screen 1.22 — Chat list matching Figma node 169:28057.
class ChatListScreen extends StatelessWidget {
  const ChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = AppState.instance;

    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        return SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 108),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Text(
                    'Chat',
                    style: AppTextStyles.title(color: AppColors.ink),
                  ),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: ListView.separated(
                    itemCount: AppMockData.chats.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 18),
                    itemBuilder: (context, index) {
                      final chat = AppMockData.chats[index];
                      final messages = appState.chatMessages[chat.id] ?? [];
                      final latest = messages.isNotEmpty
                          ? messages.last
                          : ChatMessage(
                              isMe: false,
                              text: chat.lastMessage,
                              time: chat.time,
                            );

                      return FadeSlideEntry(
                        delay: Duration(milliseconds: index * 70),
                        child: GestureDetector(
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => ChatDetailScreen(thread: chat),
                            ),
                          ),
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              borderRadius: BorderRadius.circular(22),
                              boxShadow: AppShadows.input,
                            ),
                            child: Row(
                              children: [
                                AppPhotoAvatar(
                                  imagePath: chat.imagePath,
                                  width: 62,
                                  height: 62,
                                  borderRadius: 16,
                                  fallbackText: chat.initials,
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            chat.name,
                                            style: AppTextStyles.sectionTitle(
                                              color: AppColors.ink,
                                            ),
                                          ),
                                          Text(
                                            latest.time,
                                            style: AppTextStyles.body(
                                              color: AppColors.gray,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        latest.text,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppTextStyles.body(
                                          color: AppColors.gray,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
