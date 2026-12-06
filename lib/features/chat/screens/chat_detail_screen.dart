import 'package:material_ui/material_ui.dart';
import '../../../core/data/mock_data.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_widgets.dart';

/// Screen 1.23 — Chat Details matching Figma Series 8.
class ChatDetailScreen extends StatefulWidget {
  const ChatDetailScreen({super.key, required this.thread});

  final ChatThread thread;

  @override
  State<ChatDetailScreen> createState() => _ChatDetailScreenState();
}

class _ChatDetailScreenState extends State<ChatDetailScreen> {
  final _msgCtrl = TextEditingController();

  @override
  void dispose() {
    _msgCtrl.dispose();
    super.dispose();
  }

  void _send() {
    final text = _msgCtrl.text.trim();
    if (text.isEmpty) return;
    AppState.instance.sendMessage(widget.thread.id, text);
    _msgCtrl.clear();
  }

  void _openCallDialog() {
    var muted = false;
    var speaker = false;

    showDialog<void>(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (dialogCtx, setDialogState) => AlertDialog(
          backgroundColor: AppColors.charcoal,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 8),
              AppPhotoAvatar(
                imagePath: widget.thread.imagePath,
                width: 82,
                height: 82,
                isCircle: true,
                borderColor: AppColors.amber,
                borderWidth: 2,
                fallbackText: widget.thread.initials,
              ),
              const SizedBox(height: 14),
              Text(
                widget.thread.name,
                style: AppTextStyles.heading(color: AppColors.white),
              ),
              const SizedBox(height: 4),
              Text(
                'Menghubungi ${widget.thread.barberShop}...',
                style: AppTextStyles.caption(color: AppColors.amberLight),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    onPressed: () => setDialogState(() => muted = !muted),
                    icon: Icon(
                      muted ? Icons.mic_off_rounded : Icons.mic_rounded,
                      color: muted ? AppColors.amber : AppColors.white,
                    ),
                  ),
                  const SizedBox(width: 16),
                  GestureDetector(
                    onTap: () => Navigator.of(dialogCtx).pop(),
                    child: Container(
                      width: 54,
                      height: 54,
                      decoration: const BoxDecoration(
                        color: AppColors.danger,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.call_end_rounded,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  IconButton(
                    onPressed: () => setDialogState(() => speaker = !speaker),
                    icon: Icon(
                      speaker
                          ? Icons.volume_up_rounded
                          : Icons.volume_down_rounded,
                      color: speaker ? AppColors.amber : AppColors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppState.instance;

    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final messages = appState.chatMessages[widget.thread.id] ?? [];

        return Scaffold(
          backgroundColor: AppColors.offWhite,
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                  child: Row(
                    children: [
                      const AppBackButton(),
                      const SizedBox(width: 12),
                      AppPhotoAvatar(
                        imagePath: widget.thread.imagePath,
                        width: 44,
                        height: 44,
                        isCircle: true,
                        fallbackText: widget.thread.initials,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.thread.name,
                              style: AppTextStyles.sectionTitle(
                                color: AppColors.ink,
                              ),
                            ),
                            Text(
                              'Online · ${widget.thread.barberShop}',
                              style: AppTextStyles.caption(
                                color: AppColors.success,
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: _openCallDialog,
                        child: Container(
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: AppColors.amber.withValues(alpha: 0.14),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.call_rounded,
                            color: AppColors.amberDark,
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.all(20),
                    itemCount: messages.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (_, i) {
                      final msg = messages[i];
                      return Align(
                        alignment: msg.isMe
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          constraints: const BoxConstraints(maxWidth: 260),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color:
                                msg.isMe ? AppColors.charcoal : AppColors.white,
                            borderRadius: BorderRadius.circular(15),
                            boxShadow: AppShadows.input,
                          ),
                          child: Column(
                            crossAxisAlignment: msg.isMe
                                ? CrossAxisAlignment.end
                                : CrossAxisAlignment.start,
                            children: [
                              Text(
                                msg.text,
                                style: AppTextStyles.body(
                                  color: msg.isMe
                                      ? AppColors.white
                                      : AppColors.ink,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                msg.time,
                                style: AppTextStyles.micro(
                                  color: msg.isMe
                                      ? AppColors.sandText
                                      : AppColors.gray,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                  child: Container(
                    height: 58,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: AppShadows.input,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _msgCtrl,
                            onSubmitted: (_) => _send(),
                            decoration: const InputDecoration(
                              filled: false,
                              border: InputBorder.none,
                              enabledBorder: InputBorder.none,
                              focusedBorder: InputBorder.none,
                              hintText: 'Tulis pesan...',
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: _send,
                          child: const Icon(
                            Icons.send_rounded,
                            color: AppColors.amberDark,
                          ),
                        ),
                      ],
                    ),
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
