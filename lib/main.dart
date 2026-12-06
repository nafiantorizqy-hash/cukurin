import 'package:material_ui/material_ui.dart';
import 'core/theme/app_theme.dart';
import 'features/onboarding/screens/onboarding_splash_screen.dart';

void main() {
  runApp(const CukurinApp());
}

class CukurinApp extends StatelessWidget {
  const CukurinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CUKURIN',
      theme: AppTheme.light,
      builder: (context, child) {
        final mq = MediaQuery.of(context);
        final isWide = mq.size.width > 430;
        final frameWidth = isWide ? 430.0 : mq.size.width;
        return ColoredBox(
          color: const Color(0xFFEEF0F4),
          child: Center(
            child: Container(
              width: frameWidth,
              height: mq.size.height,
              decoration: isWide
                  ? const BoxDecoration(
                      boxShadow: [
                        BoxShadow(
                          color: Color(0x22000000),
                          blurRadius: 28,
                          offset: Offset(0, 8),
                        ),
                      ],
                    )
                  : null,
              child: ClipRect(
                child: MediaQuery(
                  data: mq.copyWith(size: Size(frameWidth, mq.size.height)),
                  child: child ?? const SizedBox.shrink(),
                ),
              ),
            ),
          ),
        );
      },
      home: const OnboardingSplashScreen(),
    );
  }
}
