import 'package:material_ui/material_ui.dart';
import '../../../core/data/mock_data.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../detail/screens/notification_screen.dart';
import 'explore_barbers_screen.dart';

/// Screen 1.18 — Filter matching Figma node 169:15776.
class FilterScreen extends StatefulWidget {
  const FilterScreen({
    super.key,
    required this.onSelectBarber,
    this.initialQuery = '',
    this.onGoToOrders,
  });

  final ValueChanged<BarberProfile> onSelectBarber;
  final String initialQuery;
  final VoidCallback? onGoToOrders;

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  late final TextEditingController _searchCtrl;
  String _selectedType = 'Barber';
  String? _selectedLocation;
  final Set<String> _selectedTreatments = {};

  static const _types = ['Barber', 'Service'];
  static const _locations = ['1 Km', '>10 Km', '<10 Km'];
  static const _treatments = [
    'Haircut',
    'Shave',
    'Hair Color',
    'Beard Trim',
    'Hair Spa',
  ];

  @override
  void initState() {
    super.initState();
    _searchCtrl = TextEditingController(text: widget.initialQuery);
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(25, 20, 25, 24),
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
              Container(
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 16),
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
                    const SizedBox(width: 12),
                    Expanded(
                      child: TextField(
                        controller: _searchCtrl,
                        style: AppTextStyles.caption(color: AppColors.ink),
                        decoration: InputDecoration(
                          filled: false,
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          hintText: 'Which style do you want?',
                          hintStyle: AppTextStyles.caption(
                            color: AppColors.amberDark.withValues(alpha: 0.55),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Type', style: AppTextStyles.sectionTitle()),
                  if (_selectedLocation != null ||
                      _selectedTreatments.isNotEmpty)
                    GestureDetector(
                      onTap: () => setState(() {
                        _selectedLocation = null;
                        _selectedTreatments.clear();
                      }),
                      child: Text(
                        'Reset',
                        style: AppTextStyles.captionBold(
                          color: AppColors.amberDark,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 14,
                runSpacing: 12,
                children: _types.map((t) {
                  final selected = _selectedType == t;
                  return _FilterPill(
                    label: t,
                    selected: selected,
                    onTap: () => setState(() => _selectedType = t),
                  );
                }).toList(),
              ),
              const SizedBox(height: 22),
              Text('Location', style: AppTextStyles.sectionTitle()),
              const SizedBox(height: 14),
              Wrap(
                spacing: 14,
                runSpacing: 12,
                children: _locations.map((loc) {
                  final selected = _selectedLocation == loc;
                  return _FilterPill(
                    label: loc,
                    selected: selected,
                    onTap: () => setState(() {
                      _selectedLocation = selected ? null : loc;
                    }),
                  );
                }).toList(),
              ),
              const SizedBox(height: 22),
              Text('Treatment', style: AppTextStyles.sectionTitle()),
              const SizedBox(height: 14),
              Wrap(
                spacing: 14,
                runSpacing: 14,
                children: _treatments.map((tr) {
                  final selected = _selectedTreatments.contains(tr);
                  return _FilterPill(
                    label: tr,
                    selected: selected,
                    onTap: () {
                      setState(() {
                        if (selected) {
                          _selectedTreatments.remove(tr);
                        } else {
                          _selectedTreatments.add(tr);
                        }
                      });
                    },
                  );
                }).toList(),
              ),
              const Spacer(),
              AppPrimaryButton(
                label: 'Search',
                onTap: () {
                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                      builder: (_) => ExploreBarbersScreen(
                        initialQuery: _searchCtrl.text.trim(),
                        initialShowServices: _selectedType == 'Service',
                        locationFilter: _selectedLocation,
                        treatmentFilters: Set<String>.from(_selectedTreatments),
                        onSelectBarber: widget.onSelectBarber,
                        onGoToOrders: widget.onGoToOrders,
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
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
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.amber
              : AppColors.amber.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Text(
          label,
          style: AppTextStyles.captionBold(
            color: selected ? AppColors.charcoal : AppColors.amberDark,
          ),
        ),
      ),
    );
  }
}
