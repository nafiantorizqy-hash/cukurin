import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_entry.dart';

/// Screen 1.16 — Home (main app entry after login).
/// Implements the bottom tab navigator with 5 tabs:
/// Home | Explore | Orders | Chat | Profile
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    _HomePage(),
    _ExplorePage(),
    _OrdersPage(),
    _ChatPage(),
    _ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: _pages[_currentIndex],
      ),
      bottomNavigationBar: _CukurinBottomNav(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
      ),
    );
  }
}

// ─── Bottom Navigation Bar ──────────────────────────────────────────────────

class _CukurinBottomNav extends StatelessWidget {
  const _CukurinBottomNav({
    required this.currentIndex,
    required this.onTap,
  });
  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.white,
        boxShadow: [
          BoxShadow(color: Color(0x14000000), blurRadius: 16, offset: Offset(0, -4)),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.home_rounded,
                label: 'Home',
                selected: currentIndex == 0,
                onTap: () => onTap(0),
              ),
              _NavItem(
                icon: Icons.explore_rounded,
                label: 'Explore',
                selected: currentIndex == 1,
                onTap: () => onTap(1),
              ),
              _NavItem(
                icon: Icons.receipt_long_rounded,
                label: 'Orders',
                selected: currentIndex == 2,
                onTap: () => onTap(2),
              ),
              _NavItem(
                icon: Icons.chat_bubble_outline_rounded,
                label: 'Chat',
                selected: currentIndex == 3,
                onTap: () => onTap(3),
              ),
              _NavItem(
                icon: Icons.person_outline_rounded,
                label: 'Profile',
                selected: currentIndex == 4,
                onTap: () => onTap(4),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.charcoal : AppColors.gray;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            decoration: BoxDecoration(
              color: selected ? AppColors.charcoal.withOpacity(0.08) : Colors.transparent,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: AppTextStyles.micro(color: color)
                .copyWith(fontWeight: selected ? FontWeight.w700 : FontWeight.w400),
          ),
        ],
      ),
    );
  }
}

// ─── Individual tab pages ──────────────────────────────────────────────────

class _HomePage extends StatelessWidget {
  const _HomePage();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ────────────────────────────────────────────────────
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: AppGradients.primary,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(28),
                  bottomRight: Radius.circular(28),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Good Morning! 👋',
                              style: AppTextStyles.caption(color: AppColors.white.withOpacity(0.7))),
                          const SizedBox(height: 2),
                          Text('Find your barber',
                              style: AppTextStyles.heading(color: AppColors.white)),
                        ],
                      ),
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: AppColors.amber.withOpacity(0.2),
                        child: const Icon(Icons.person, color: AppColors.amber, size: 24),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Search bar
                  Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: AppColors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: AppColors.white.withOpacity(0.15)),
                    ),
                    child: Row(
                      children: [
                        const SizedBox(width: 14),
                        Icon(Icons.search_rounded,
                            color: AppColors.white.withOpacity(0.5), size: 20),
                        const SizedBox(width: 10),
                        Text('Search barber or location…',
                            style: AppTextStyles.body(
                                color: AppColors.white.withOpacity(0.4))),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // ── Near you section ────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Near You', style: AppTextStyles.subheading()),
                  Text('See All',
                      style: AppTextStyles.caption(color: AppColors.amberDark)),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // ── Barber cards horizontal scroll ───────────────────────────
            SizedBox(
              height: 200,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                itemCount: 4,
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemBuilder: (_, i) => FadeSlideEntry(
                  delay: Duration(milliseconds: i * 80),
                  child: _BarberCard(index: i),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ── Popular section ─────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Popular', style: AppTextStyles.subheading()),
                  Text('See All',
                      style: AppTextStyles.caption(color: AppColors.amberDark)),
                ],
              ),
            ),

            const SizedBox(height: 14),

            ListView.separated(
              physics: const NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: 3,
              separatorBuilder: (_, __) => const SizedBox(height: 14),
              itemBuilder: (_, i) => FadeSlideEntry(
                delay: Duration(milliseconds: 200 + i * 80),
                child: _PopularBarberCard(index: i),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _BarberCard extends StatelessWidget {
  const _BarberCard({required this.index});
  final int index;

  static const _names = ['Ahmad Rafli', 'Budi Santoso', 'Dani Kurnia', 'Erik Wahyu'];
  static const _locs = ['Tangerang', 'Jakarta', 'Bekasi', 'Depok'];
  static const _ratings = ['4.9', '4.8', '4.7', '4.9'];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image placeholder
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
            child: Container(
              height: 120,
              color: AppColors.charcoal.withOpacity(0.08),
              child: Center(
                child: Image.asset('assets/images/barber_pole.png',
                    width: 50, fit: BoxFit.contain,
                    errorBuilder: (_, __, ___) =>
                        const Icon(Icons.content_cut, color: AppColors.gray, size: 36)),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_names[index],
                    style: AppTextStyles.captionBold(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 11, color: AppColors.gray),
                    const SizedBox(width: 2),
                    Text(_locs[index], style: AppTextStyles.micro()),
                    const Spacer(),
                    const Icon(Icons.star_rounded, size: 12, color: AppColors.amber),
                    const SizedBox(width: 2),
                    Text(_ratings[index], style: AppTextStyles.micro()),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PopularBarberCard extends StatelessWidget {
  const _PopularBarberCard({required this.index});
  final int index;

  static const _names = ['Salon Pria Jaya', 'Cukur Rapi Pro', 'BarberKing Studio'];
  static const _locs = ['Ciputat, Tangsel', 'Fatmawati, Jaksel', 'BSD, Tangsel'];
  static const _ratings = ['4.9 (120)', '4.8 (98)', '4.9 (200)'];
  static const _prices = ['Rp 35.000', 'Rp 30.000', 'Rp 50.000'];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: AppShadows.card,
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.horizontal(left: Radius.circular(22)),
            child: Container(
              width: 90,
              height: 90,
              color: AppColors.charcoal.withOpacity(0.08),
              child: Center(
                child: Icon(Icons.content_cut,
                    color: AppColors.gray.withOpacity(0.5), size: 32),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(_names[index],
                      style: AppTextStyles.bodyMedium(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 12, color: AppColors.gray),
                      const SizedBox(width: 2),
                      Expanded(
                          child: Text(_locs[index],
                              style: AppTextStyles.micro(),
                              overflow: TextOverflow.ellipsis)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.star_rounded, size: 12, color: AppColors.amber),
                      const SizedBox(width: 2),
                      Text(_ratings[index], style: AppTextStyles.micro()),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(_prices[index],
                      style: AppTextStyles.captionBold(color: AppColors.amberDark)),
                ],
              ),
            ),
          ),
          const SizedBox(width: 14),
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                gradient: AppGradients.button,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.arrow_forward_ios_rounded,
                  color: AppColors.amber, size: 14),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Explore page ────────────────────────────────────────────────────────────

class _ExplorePage extends StatelessWidget {
  const _ExplorePage();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
            child: Text('Explore', style: AppTextStyles.heading()),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 14),
                  const Icon(Icons.search_rounded, color: AppColors.gray, size: 20),
                  const SizedBox(width: 10),
                  Text('Cari barber…',
                      style: AppTextStyles.body(color: AppColors.gray)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 0.78,
              ),
              itemCount: 6,
              itemBuilder: (_, i) => FadeSlideEntry(
                delay: Duration(milliseconds: i * 60),
                child: _ExploreCard(index: i),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ExploreCard extends StatelessWidget {
  const _ExploreCard({required this.index});
  final int index;

  static const _names = [
    'Cukur Rapi',
    'Barber Bros',
    'Modern Cut',
    'Jago Cukur',
    'Pro Style',
    'Elite Barber',
  ];
  static const _ratings = ['4.9', '4.8', '4.7', '4.9', '4.6', '4.8'];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
              child: Container(
                color: AppColors.charcoal.withOpacity(0.07),
                child: Center(
                  child: Icon(Icons.content_cut,
                      color: AppColors.gray.withOpacity(0.4), size: 36),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_names[index], style: AppTextStyles.captionBold()),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.star_rounded,
                        size: 12, color: AppColors.amber),
                    const SizedBox(width: 2),
                    Text(_ratings[index], style: AppTextStyles.micro()),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Orders page ─────────────────────────────────────────────────────────────

class _OrdersPage extends StatelessWidget {
  const _OrdersPage();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
            child: Text('My Orders', style: AppTextStyles.heading()),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: 3,
              separatorBuilder: (_, __) => const SizedBox(height: 14),
              itemBuilder: (_, i) => FadeSlideEntry(
                delay: Duration(milliseconds: i * 80),
                child: _OrderCard(index: i),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.index});
  final int index;

  static const _titles = ['Potong Rambut', 'Cukur & Creambath', 'Potong + Pijat'];
  static const _barbers = ['Barber A', 'Barber Bros', 'Pro Style'];
  static const _status = ['Selesai', 'Aktif', 'Menunggu'];
  static const _statusColors = [
    AppColors.success,
    AppColors.amber,
    AppColors.gray,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: AppShadows.card,
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.charcoal.withOpacity(0.08),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(Icons.content_cut,
                color: AppColors.charcoal, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_titles[index], style: AppTextStyles.bodyMedium()),
                Text(_barbers[index], style: AppTextStyles.micro()),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: _statusColors[index].withOpacity(0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(_status[index],
                style: AppTextStyles.micro(color: _statusColors[index])
                    .copyWith(fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

// ─── Chat page ───────────────────────────────────────────────────────────────

class _ChatPage extends StatelessWidget {
  const _ChatPage();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 24),
            child: Text('Messages', style: AppTextStyles.heading()),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: 4,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) => FadeSlideEntry(
                delay: Duration(milliseconds: i * 60),
                child: _ChatListItem(index: i),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatListItem extends StatelessWidget {
  const _ChatListItem({required this.index});
  final int index;

  static const _names = ['Ahmad Rafli', 'Barber Bros', 'Dani Kurnia', 'Pro Style'];
  static const _msgs = [
    'Ok, saya tunggu ya!',
    'Jam 10 bisa?',
    'Sudah selesai, terima kasih.',
    'Besok ada slot kosong.',
  ];
  static const _times = ['09:30', '11:00', 'Kemarin', '2 hari lalu'];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: AppShadows.card,
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: AppColors.charcoal.withOpacity(0.1),
            child: const Icon(Icons.person, color: AppColors.charcoal, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(_names[index], style: AppTextStyles.bodyMedium()),
                const SizedBox(height: 2),
                Text(_msgs[index],
                    style: AppTextStyles.micro(),
                    overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          Text(_times[index], style: AppTextStyles.micro()),
        ],
      ),
    );
  }
}

// ─── Profile page ─────────────────────────────────────────────────────────────

class _ProfilePage extends StatelessWidget {
  const _ProfilePage();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                gradient: AppGradients.primary,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(32),
                  bottomRight: Radius.circular(32),
                ),
              ),
              padding: const EdgeInsets.fromLTRB(24, 32, 24, 40),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 48,
                    backgroundColor: AppColors.amber.withOpacity(0.2),
                    child: const Icon(Icons.person,
                        color: AppColors.amber, size: 48),
                  ),
                  const SizedBox(height: 14),
                  Text('User Name',
                      style: AppTextStyles.heading(color: AppColors.white)),
                  const SizedBox(height: 4),
                  Text('user@email.com',
                      style: AppTextStyles.caption(
                          color: AppColors.white.withOpacity(0.6))),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Menu items
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  for (int idx = 0; idx < _menuItems.length; idx++)
                    FadeSlideEntry(
                      delay: Duration(milliseconds: idx * 60),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: AppShadows.card,
                        ),
                        child: ListTile(
                          leading: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: AppColors.charcoal.withOpacity(0.07),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Icon(_menuItems[idx].$2,
                                color: AppColors.charcoal, size: 20),
                          ),
                          title: Text(_menuItems[idx].$1, style: AppTextStyles.bodyMedium()),
                          trailing: const Icon(Icons.arrow_forward_ios_rounded,
                              size: 14, color: AppColors.gray),
                        ),
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  static final _menuItems = <(String, IconData)>[
    ('Edit Profile', Icons.edit_outlined),
    ('Riwayat Pesanan', Icons.receipt_long_outlined),
    ('Pembayaran', Icons.payment_outlined),
    ('Notifikasi', Icons.notifications_outlined),
    ('Bantuan', Icons.help_outline_rounded),
    ('Keluar', Icons.logout_rounded),
  ];
}
