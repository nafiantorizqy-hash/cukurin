import 'package:material_ui/material_ui.dart';
import '../../../core/data/mock_data.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_theme.dart';
import '../../booking/screens/booking_details_screen.dart';
import '../../chat/screens/chat_list_screen.dart';
import '../../profile/screens/profile_screen.dart';
import '../widgets/floating_bottom_nav.dart';
import 'home_screen.dart';

/// Root shell after login containing the 4 Figma tabs + floating pill bottom bar.
class MainShellScreen extends StatefulWidget {
  const MainShellScreen({super.key});

  @override
  State<MainShellScreen> createState() => _MainShellScreenState();
}

class _MainShellScreenState extends State<MainShellScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final appState = AppState.instance;

    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final pages = [
          HomeScreen(
            onOpenOrders: () => setState(() => _currentIndex = 2),
          ),
          ProfileScreen(
            onBookAgain: () {
              appState.addService(AppMockData.services[2]);
              setState(() => _currentIndex = 2);
            },
            onOpenOrders: () => setState(() => _currentIndex = 2),
            onOpenChat: () => setState(() => _currentIndex = 3),
          ),
          BookingDetailsScreen(
            onBackToHome: () => setState(() => _currentIndex = 0),
          ),
          const ChatListScreen(),
        ];

        return Scaffold(
          backgroundColor: AppColors.white,
          body: Stack(
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: KeyedSubtree(
                  key: ValueKey(_currentIndex),
                  child: pages[_currentIndex],
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: FloatingBottomNav(
                  currentIndex: _currentIndex,
                  cartCount: appState.totalCartCount,
                  onTap: (i) => setState(() => _currentIndex = i),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
