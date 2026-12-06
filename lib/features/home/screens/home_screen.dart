import 'package:material_ui/material_ui.dart';
import '../../../core/data/mock_data.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/animated_entry.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../detail/screens/barber_detail_screen.dart';
import '../../detail/screens/notification_screen.dart';
import '../../detail/screens/voucher_promo_screen.dart';
import 'explore_barbers_screen.dart';
import 'filter_screen.dart';

/// Screen 1.16 — Home matching Figma node 169:14928.
class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onOpenOrders,
  });

  final VoidCallback onOpenOrders;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchCtrl = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  void _openBarberDetail(BarberProfile barber) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BarberDetailScreen(
          barber: barber,
          onGoToOrders: widget.onOpenOrders,
        ),
      ),
    );
  }

  void _openFilter() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => FilterScreen(
          initialQuery: _query,
          onSelectBarber: _openBarberDetail,
          onGoToOrders: widget.onOpenOrders,
        ),
      ),
    );
  }

  void _openExplore({bool showServices = false}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ExploreBarbersScreen(
          initialQuery: _query,
          initialShowServices: showServices,
          onSelectBarber: _openBarberDetail,
          onGoToOrders: widget.onOpenOrders,
        ),
      ),
    );
  }

  void _openVouchers() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => VoucherPromoScreen(
          appliedVoucher: AppState.instance.appliedVoucher,
          onSelectVoucher: (v) {
            AppState.instance.applyVoucher(v);
            widget.onOpenOrders();
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final nearestBarbers = AppMockData.barbers.where((b) {
      if (q.isEmpty) return true;
      return b.name.toLowerCase().contains(q) ||
          b.specialty.toLowerCase().contains(q);
    }).toList();

    final popularServices = AppMockData.services.where((s) {
      if (q.isEmpty) return true;
      return s.name.toLowerCase().contains(q) ||
          s.barberName.toLowerCase().contains(q) ||
          s.category.toLowerCase().contains(q);
    }).toList();

    final vouchers = AppMockData.vouchers.take(2).toList();
    final hasUnread = AppState.instance.hasUnreadNotifications;

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(0, 20, 0, 108),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      'Find Your\nFavorite Barber',
                      style: AppTextStyles.heroTitle(color: AppColors.ink),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: AppNotificationButton(
                      hasUnread: hasUnread,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const NotificationScreen(),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Live typeable Search + Filter row
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 50,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      decoration: BoxDecoration(
                        color: AppColors.amber.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.search_rounded,
                            color: AppColors.amberDark,
                            size: 22,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              controller: _searchCtrl,
                              onChanged: (v) => setState(() => _query = v),
                              style: AppTextStyles.caption(color: AppColors.ink),
                              decoration: InputDecoration(
                                filled: false,
                                isDense: true,
                                contentPadding: EdgeInsets.zero,
                                border: InputBorder.none,
                                enabledBorder: InputBorder.none,
                                focusedBorder: InputBorder.none,
                                hintText: 'Which style do you want?',
                                hintStyle: AppTextStyles.caption(
                                  color: AppColors.amberDark
                                      .withValues(alpha: 0.55),
                                ),
                              ),
                            ),
                          ),
                          if (_query.isNotEmpty)
                            GestureDetector(
                              onTap: () {
                                _searchCtrl.clear();
                                setState(() => _query = '');
                              },
                              child: const Icon(
                                Icons.close_rounded,
                                size: 18,
                                color: AppColors.amberDark,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 9),
                  GestureDetector(
                    onTap: _openFilter,
                    child: Container(
                      width: 49,
                      height: 50,
                      decoration: BoxDecoration(
                        color: AppColors.amber.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Icon(
                        Icons.tune_rounded,
                        color: AppColors.amberDark,
                        size: 22,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Horizontal Voucher Carousel
            SizedBox(
              height: 142,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 25),
                itemCount: vouchers.length,
                separatorBuilder: (_, _) => const SizedBox(width: 12),
                itemBuilder: (context, index) {
                  final v = vouchers[index];
                  return GestureDetector(
                    onTap: _openVouchers,
                    child: _HomeVoucherBanner(voucher: v),
                  );
                },
              ),
            ),
            const SizedBox(height: 22),

            // Nearest Barber section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Nearest Barber',
                    style: AppTextStyles.sectionTitle(color: AppColors.ink),
                  ),
                  GestureDetector(
                    onTap: () => _openExplore(showServices: false),
                    child: Text(
                      'View More',
                      style: AppTextStyles.caption(color: AppColors.amberDark),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            if (nearestBarbers.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 16),
                child: Text(
                  'Barber "$_query" tidak ditemukan',
                  style: AppTextStyles.caption(color: AppColors.gray),
                ),
              )
            else
              SizedBox(
                height: 204,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 25, vertical: 2),
                  itemCount: nearestBarbers.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 14),
                  itemBuilder: (context, index) {
                    final barber = nearestBarbers[index];
                    return FadeSlideEntry(
                      delay: Duration(milliseconds: index * 70),
                      child: _NearestBarberCard(
                        barber: barber,
                        onBookTap: () => _openBarberDetail(barber),
                      ),
                    );
                  },
                ),
              ),
            const SizedBox(height: 20),

            // Popular Services section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Popular Services',
                    style: AppTextStyles.sectionTitle(color: AppColors.ink),
                  ),
                  GestureDetector(
                    onTap: () => _openExplore(showServices: true),
                    child: Text(
                      'View More',
                      style: AppTextStyles.caption(color: AppColors.amberDark),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            if (popularServices.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                child: Text(
                  'Layanan "$_query" tidak ditemukan',
                  style: AppTextStyles.caption(color: AppColors.gray),
                ),
              )
            else
              ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                padding: const EdgeInsets.symmetric(horizontal: 25),
                itemCount: popularServices.length,
                separatorBuilder: (_, _) => const SizedBox(height: 14),
                itemBuilder: (context, index) {
                  final item = popularServices[index];
                  return FadeSlideEntry(
                    delay: Duration(milliseconds: 140 + index * 70),
                    child: _PopularServiceTile(
                      item: item,
                      onTap: () {
                        AppState.instance.addService(item);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${item.name} ditambahkan ke booking'),
                            duration: const Duration(seconds: 1),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _HomeVoucherBanner extends StatelessWidget {
  const _HomeVoucherBanner({required this.voucher});

  final VoucherItem voucher;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 268,
      decoration: BoxDecoration(
        color: AppColors.charcoal,
        borderRadius: BorderRadius.circular(12),
        boxShadow: AppShadows.card,
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            right: -30,
            bottom: -30,
            child: Container(
              width: 112,
              height: 112,
              decoration: BoxDecoration(
                color: AppColors.amber.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.amber,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        voucher.badge,
                        style: const TextStyle(
                          color: Color(0xFF472A00),
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.verified_outlined,
                      color: AppColors.amberLight,
                      size: 18,
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      voucher.title,
                      style: AppTextStyles.subheading(
                        color: const Color(0xFFE3E2E6),
                      ).copyWith(fontSize: 17),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      voucher.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.caption(color: AppColors.sandText),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.charcoalMuted,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        voucher.code,
                        style: const TextStyle(
                          color: AppColors.amberLight,
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    const Icon(
                      Icons.arrow_forward_rounded,
                      color: AppColors.sandText,
                      size: 16,
                    ),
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

class _NearestBarberCard extends StatelessWidget {
  const _NearestBarberCard({
    required this.barber,
    required this.onBookTap,
  });

  final BarberProfile barber;
  final VoidCallback onBookTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onBookTap,
      child: Container(
        width: 150,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: AppShadows.card,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: 72,
              height: 72,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  AppPhotoAvatar(
                    imagePath: barber.imagePath,
                    width: 72,
                    height: 72,
                    isCircle: true,
                    borderColor: AppColors.amber,
                    borderWidth: 2.5,
                    fallbackText: barber.initials,
                  ),
                  Positioned(
                    right: -2,
                    bottom: 0,
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        color: AppColors.amber,
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColors.white, width: 2),
                      ),
                      child: const Icon(
                        Icons.content_cut_rounded,
                        size: 12,
                        color: AppColors.charcoal,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                Text(
                  barber.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodyMedium(color: AppColors.ink),
                ),
                Text(
                  barber.specialty,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.micro(color: AppColors.bodyMuted),
                ),
                const SizedBox(height: 3),
                Text(
                  '★ ${barber.rating}  ·  ${barber.distance}',
                  style: AppTextStyles.micro(color: AppColors.amberDark).copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            Container(
              width: 110,
              height: 28,
              decoration: BoxDecoration(
                color: AppColors.charcoal,
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.center,
              child: const Text(
                'Book Now',
                style: TextStyle(
                  color: AppColors.amber,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PopularServiceTile extends StatelessWidget {
  const _PopularServiceTile({
    required this.item,
    required this.onTap,
  });

  final BarberServiceItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 87,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: AppShadows.card,
        ),
        child: Row(
          children: [
            AppPhotoAvatar(
              imagePath: item.imagePath,
              width: 64,
              height: 64,
              borderRadius: 16,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.sectionTitle(color: AppColors.ink),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.subtitle,
                    style: AppTextStyles.caption(color: AppColors.bodyMuted),
                  ),
                ],
              ),
            ),
            Text(
              item.priceLabel,
              style: AppTextStyles.sectionTitle(color: AppColors.amberDark),
            ),
          ],
        ),
      ),
    );
  }
}
