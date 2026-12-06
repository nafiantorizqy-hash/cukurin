import 'package:material_ui/material_ui.dart';
import '../../../core/data/mock_data.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/animated_entry.dart';
import '../../../core/widgets/app_widgets.dart';

/// Screen 1.39 — Barber Detail matching Figma node 169:31044.
class BarberDetailScreen extends StatefulWidget {
  const BarberDetailScreen({
    super.key,
    required this.barber,
    required this.onGoToOrders,
  });

  final BarberProfile barber;
  final VoidCallback onGoToOrders;

  @override
  State<BarberDetailScreen> createState() => _BarberDetailScreenState();
}

class _BarberDetailScreenState extends State<BarberDetailScreen> {
  bool _showAllServices = false;

  void _showLocationInfo() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.barber.name,
              style: AppTextStyles.heading(color: AppColors.ink),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(
                  Icons.location_on_rounded,
                  color: AppColors.amberDark,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    widget.barber.address,
                    style: AppTextStyles.body(color: AppColors.ink),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              'Jarak ${widget.barber.distance} · Estimasi tiba ${widget.barber.eta}',
              style: AppTextStyles.caption(color: AppColors.gray),
            ),
            const SizedBox(height: 20),
            AppPrimaryButton(
              label: 'Tutup',
              onTap: () => Navigator.of(ctx).pop(),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final services = _showAllServices
        ? AppMockData.services
        : AppMockData.services.skip(2).toList();
    final appState = AppState.instance;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top hero banner with real barbershop photo
                SizedBox(
                  width: double.infinity,
                  height: 290,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        widget.barber.imagePath,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => Container(
                          decoration: const BoxDecoration(
                            gradient: AppGradients.primary,
                          ),
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              AppColors.charcoal.withValues(alpha: 0.45),
                              AppColors.charcoal.withValues(alpha: 0.8),
                            ],
                          ),
                        ),
                      ),
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AppPhotoAvatar(
                              imagePath: widget.barber.imagePath,
                              width: 96,
                              height: 96,
                              isCircle: true,
                              borderColor: AppColors.amber,
                              borderWidth: 2.5,
                              fallbackText: widget.barber.initials,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              widget.barber.specialty,
                              style: AppTextStyles.captionBold(
                                color: AppColors.sandText,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SafeArea(
                        child: Align(
                          alignment: Alignment.topLeft,
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: AppBackButton(
                              onTap: () => Navigator.of(context).pop(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Overlapping white rounded sheet
                Transform.translate(
                  offset: const Offset(0, -28),
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(28),
                      ),
                    ),
                    padding: const EdgeInsets.fromLTRB(25, 16, 25, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Center(
                          child: Container(
                            width: 58,
                            height: 5,
                            decoration: BoxDecoration(
                              color: AppColors.amberTint,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.amber.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Text(
                                'Popular',
                                style: AppTextStyles.captionBold(
                                  color: AppColors.amberDark,
                                ),
                              ),
                            ),
                            const Spacer(),
                            GestureDetector(
                              onTap: _showLocationInfo,
                              child: Container(
                                width: 34,
                                height: 34,
                                decoration: BoxDecoration(
                                  color:
                                      AppColors.charcoal.withValues(alpha: 0.08),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.location_on_rounded,
                                  size: 18,
                                  color: AppColors.charcoal,
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            ListenableBuilder(
                              listenable: appState,
                              builder: (context, _) {
                                final isFav = appState.favoriteBarberIds
                                    .contains(widget.barber.id);
                                return GestureDetector(
                                  onTap: () => appState
                                      .toggleFavoriteBarber(widget.barber.id),
                                  child: Container(
                                    width: 34,
                                    height: 34,
                                    decoration: BoxDecoration(
                                      color: AppColors.danger
                                          .withValues(alpha: 0.1),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      isFav
                                          ? Icons.favorite_rounded
                                          : Icons.favorite_border_rounded,
                                      size: 18,
                                      color: AppColors.danger,
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        Text(
                          widget.barber.name,
                          style: AppTextStyles.title(color: AppColors.ink)
                              .copyWith(fontSize: 27),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            const Icon(
                              Icons.location_on_outlined,
                              size: 18,
                              color: AppColors.infoBlue,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              widget.barber.distance,
                              style: AppTextStyles.body(color: AppColors.gray),
                            ),
                            const SizedBox(width: 20),
                            const Icon(
                              Icons.star_rounded,
                              size: 20,
                              color: AppColors.success,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              '${widget.barber.rating} Rating',
                              style: AppTextStyles.body(color: AppColors.gray),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        Text(
                          widget.barber.bio,
                          style: AppTextStyles.caption(
                            color: AppColors.ink,
                          ).copyWith(height: 1.7),
                        ),
                        const SizedBox(height: 24),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Popular Services',
                              style: AppTextStyles.sectionTitle(
                                color: AppColors.ink,
                              ),
                            ),
                            GestureDetector(
                              onTap: () => setState(
                                () => _showAllServices = !_showAllServices,
                              ),
                              child: Text(
                                _showAllServices ? 'Show Less' : 'View All',
                                style: AppTextStyles.caption(
                                  color: AppColors.amberDark,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        SizedBox(
                          height: 168,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: services.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(width: 14),
                            itemBuilder: (context, index) {
                              final item = services[index];
                              return FadeSlideEntry(
                                delay: Duration(milliseconds: index * 70),
                                child: GestureDetector(
                                  onTap: () {
                                    appState.addService(item);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                          '${item.name} ditambahkan ke booking',
                                        ),
                                        duration: const Duration(seconds: 1),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    width: 136,
                                    padding: const EdgeInsets.all(14),
                                    decoration: BoxDecoration(
                                      color: AppColors.white,
                                      borderRadius: BorderRadius.circular(22),
                                      boxShadow: AppShadows.card,
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        AppPhotoAvatar(
                                          imagePath: item.imagePath,
                                          width: 64,
                                          height: 64,
                                          borderRadius: 18,
                                        ),
                                        const SizedBox(height: 12),
                                        Text(
                                          item.name,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: AppTextStyles.bodyMedium(
                                            color: AppColors.ink,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          item.priceLabel,
                                          style: AppTextStyles.caption(
                                            color: AppColors.gray,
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
                ),
              ],
            ),
          ),

          // Bottom sticky Book Now CTA
          Positioned(
            left: 25,
            right: 25,
            bottom: 20,
            child: AppPrimaryButton(
              label: 'Book Now',
              onTap: () {
                appState.addService(AppMockData.services.first);
                Navigator.of(context).pop();
                widget.onGoToOrders();
              },
            ),
          ),
        ],
      ),
    );
  }
}
