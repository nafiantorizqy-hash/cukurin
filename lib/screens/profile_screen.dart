import 'package:material_ui/material_ui.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_entry.dart';
import '../widgets/app_widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final scaleX = size.width / 375;
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          color: AppColors.charcoal,
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text('Profile', style: AppTextStyles.heading(color: AppColors.charcoal)),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Center(
          child: FadeSlideEntry(
            delay: const Duration(milliseconds: 0),
            child: Text('Profile screen placeholder', style: AppTextStyles.bodyMedium(color: AppColors.ink)),
          ),
        ),
      ),
    );
  }
}
