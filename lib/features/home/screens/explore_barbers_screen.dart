import 'package:material_ui/material_ui.dart';
import '../../../core/data/mock_data.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/animated_entry.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../detail/screens/notification_screen.dart';
import 'filter_screen.dart';

/// Screen 1.17 — Popular Barbers / Services Grid matching Figma node 169:17087.
class ExploreBarbersScreen extends StatefulWidget {
  const ExploreBarbersScreen({
    super.key,
    required this.onSelectBarber,
    this.initialQuery = '',
    this.initialShowServices = false,
    this.locationFilter,
    this.treatmentFilters = const {},
    this.onGoToOrders,
  });

  final ValueChanged<BarberProfile> onSelectBarber;
  final String initialQuery;
  final bool initialShowServices;
  final String? locationFilter;
  final Set<String> treatmentFilters;
  final VoidCallback? onGoToOrders;

  @override
  State<ExploreBarbersScreen> createState() => _ExploreBarbersScreenState();
}

class _ExploreBarbersScreenState extends State<ExploreBarbersScreen> {
  late final TextEditingController _searchCtrl;
  String _query = '';
  late bool _showServices;
  String? _locationFilter;
  late Set<String> _treatmentFilters;

  @override
  void initState() {
    super.initState();
    _query = widget.initialQuery;
    _searchCtrl = TextEditingController(text: widget.initialQuery);
    _showServices = widget.initialShowServices;
    _locationFilter = widget.locationFilter;
    _treatmentFilters = Set<String>.from(widget.treatmentFilters);
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  bool _matchesLocation(BarberProfile barber) {
    switch (_locationFilter) {
      case '1 Km':
        return barber.distanceKm <= 2.5;
      case '<10 Km':
        return barber.distanceKm < 10.0;
      case '>10 Km':
        return barber.distanceKm >= 10.0;
      default:
        return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();

    final filteredBarbers = AppMockData.barbers.where((b) {
      if (!_matchesLocation(b)) return false;
      if (q.isEmpty) return true;
      return b.name.toLowerCase().contains(q) ||
          b.specialty.toLowerCase().contains(q);
    }).toList();

    final filteredServices = AppMockData.services.where((s) {
      if (_treatmentFilters.isNotEmpty &&
          !_treatmentFilters.contains(s.category)) {
        return false;
      }
      if (q.isEmpty) return true;
      return s.name.toLowerCase().contains(q) ||
          s.barberName.toLowerCase().contains(q) ||
          s.category.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(25, 20, 25, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 6, right: 12),
                    child: AppBackButton(),
                  ),
                  Expanded(
                    child: Text(
                      'Find Your\nFavorite Barber',
                      style: AppTextStyles.heroTitle(color: AppColors.ink)
                          .copyWith(fontSize: 28),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: AppNotificationButton(
                      hasUnread: AppState.instance.hasUnreadNotifications,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const NotificationScreen(),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Row(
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
                    onTap: () => Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (_) => FilterScreen(
                          initialQuery: _query,
                          onSelectBarber: widget.onSelectBarber,
                          onGoToOrders: widget.onGoToOrders,
                        ),
                      ),
                    ),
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
              const SizedBox(height: 16),
              // Type switch + active filter summary
              Row(
                children: [
                  _ModeTab(
                    label: 'Barber (${filteredBarbers.length})',
                    selected: !_showServices,
                    onTap: () => setState(() => _showServices = false),
                  ),
                  const SizedBox(width: 10),
                  _ModeTab(
                    label: 'Service (${filteredServices.length})',
                    selected: _showServices,
                    onTap: () => setState(() => _showServices = true),
                  ),
                  const Spacer(),
                  if (_locationFilter != null || _treatmentFilters.isNotEmpty)
                    GestureDetector(
                      onTap: () => setState(() {
                        _locationFilter = null;
                        _treatmentFilters.clear();
                      }),
                      child: Text(
                        'Clear filter',
                        style: AppTextStyles.micro(
                          color: AppColors.amberDark,
                        ).copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                _showServices ? 'Popular Service' : 'Popular Barber',
                style: AppTextStyles.sectionTitle(),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: _showServices
                    ? (filteredServices.isEmpty
                        ? Center(
                            child: Text(
                              'Tidak ada layanan yang cocok',
                              style: AppTextStyles.body(color: AppColors.gray),
                            ),
                          )
                        : ListView.separated(
                            itemCount: filteredServices.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 14),
                            itemBuilder: (context, index) {
                              final item = filteredServices[index];
                              return FadeSlideEntry(
                                delay: Duration(milliseconds: index * 45),
                                child: GestureDetector(
                                  onTap: () {
                                    AppState.instance.addService(item);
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
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: AppColors.white,
                                      borderRadius: BorderRadius.circular(20),
                                      boxShadow: AppShadows.card,
                                    ),
                                    child: Row(
                                      children: [
                                        AppPhotoAvatar(
                                          imagePath: item.imagePath,
                                          width: 62,
                                          height: 62,
                                          borderRadius: 16,
                                        ),
                                        const SizedBox(width: 14),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                item.name,
                                                style: AppTextStyles.sectionTitle(
                                                  color: AppColors.ink,
                                                ),
                                              ),
                                              Text(
                                                '${item.barberName} · ${item.category}',
                                                style: AppTextStyles.caption(
                                                  color: AppColors.gray,
                                                ),
                                              ),
                                              const SizedBox(height: 2),
                                              Text(
                                                item.priceLabel,
                                                style: AppTextStyles.bodyMedium(
                                                  color: AppColors.amberDark,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Container(
                                          width: 34,
                                          height: 34,
                                          decoration: BoxDecoration(
                                            color: AppColors.charcoal,
                                            borderRadius:
                                                BorderRadius.circular(10),
                                          ),
                                          child: const Icon(
                                            Icons.add_rounded,
                                            color: AppColors.amber,
                                            size: 20,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ))
                    : (filteredBarbers.isEmpty
                        ? Center(
                            child: Text(
                              'Tidak ada barber yang cocok dengan filter',
                              style: AppTextStyles.body(color: AppColors.gray),
                            ),
                          )
                        : GridView.builder(
                            itemCount: filteredBarbers.length,
                            gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              crossAxisSpacing: 16,
                              mainAxisSpacing: 16,
                              childAspectRatio: 0.84,
                            ),
                            itemBuilder: (context, index) {
                              final barber = filteredBarbers[index];
                              return FadeSlideEntry(
                                delay: Duration(milliseconds: index * 50),
                                child: GestureDetector(
                                  onTap: () => widget.onSelectBarber(barber),
                                  child: Container(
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
                                          imagePath: barber.imagePath,
                                          width: 74,
                                          height: 74,
                                          isCircle: true,
                                          borderColor: AppColors.amber,
                                          borderWidth: 2,
                                          fallbackText: barber.initials,
                                        ),
                                        const SizedBox(height: 14),
                                        Text(
                                          barber.name,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          textAlign: TextAlign.center,
                                          style: AppTextStyles.bodyMedium(
                                            color: AppColors.ink,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          '${barber.distance} · ${barber.eta}',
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
                          )),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ModeTab extends StatelessWidget {
  const _ModeTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.charcoal : AppColors.amberTint,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: AppTextStyles.captionBold(
            color: selected ? AppColors.amber : AppColors.amberDark,
          ),
        ),
      ),
    );
  }
}
