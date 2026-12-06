import 'package:material_ui/material_ui.dart';
import '../../../core/data/mock_data.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/animated_entry.dart';
import '../../../core/widgets/app_widgets.dart';

/// Screen 1.29 — Voucher Promo matching Figma node 169:27192.
class VoucherPromoScreen extends StatefulWidget {
  const VoucherPromoScreen({
    super.key,
    this.appliedVoucher,
    required this.onSelectVoucher,
  });

  final VoucherItem? appliedVoucher;
  final ValueChanged<VoucherItem?> onSelectVoucher;

  @override
  State<VoucherPromoScreen> createState() => _VoucherPromoScreenState();
}

class _VoucherPromoScreenState extends State<VoucherPromoScreen> {
  VoucherItem? _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.appliedVoucher;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(25, 16, 25, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppBackButton(),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Voucher Promo',
                    style: AppTextStyles.title(color: AppColors.ink),
                  ),
                  if (_selected != null)
                    GestureDetector(
                      onTap: () => setState(() => _selected = null),
                      child: Text(
                        'Lepas Voucher',
                        style: AppTextStyles.captionBold(
                          color: AppColors.danger,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 18),
              Expanded(
                child: ListView.separated(
                  itemCount: AppMockData.vouchers.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 16),
                  itemBuilder: (context, index) {
                    final v = AppMockData.vouchers[index];
                    final isSelected = _selected?.code == v.code;
                    return FadeSlideEntry(
                      delay: Duration(milliseconds: index * 70),
                      child: _VoucherTicketCard(
                        voucher: v,
                        selected: isSelected,
                        onUseTap: () => setState(
                          () => _selected = isSelected ? null : v,
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 16),
              AppPrimaryButton(
                label: _selected != null ? 'Gunakan Voucher' : 'Lanjut Tanpa Voucher',
                onTap: () {
                  widget.onSelectVoucher(_selected);
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _VoucherTicketCard extends StatelessWidget {
  const _VoucherTicketCard({
    required this.voucher,
    required this.selected,
    required this.onUseTap,
  });

  final VoucherItem voucher;
  final bool selected;
  final VoidCallback onUseTap;

  @override
  Widget build(BuildContext context) {
    final bgColor = voucher.isDark ? AppColors.charcoal : AppColors.amber;
    final titleColor = voucher.isDark ? AppColors.white : AppColors.ink;
    final subtitleColor =
        voucher.isDark ? AppColors.sandText : AppColors.charcoal;
    final leftColor = voucher.isDark ? AppColors.amber : AppColors.ink;
    final codeColor = voucher.isDark ? AppColors.amberDark : AppColors.ink;
    final btnBg = voucher.isDark ? AppColors.amber : AppColors.charcoal;
    final btnText = voucher.isDark ? AppColors.charcoal : AppColors.amber;

    return Container(
      height: 120,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(18),
        border: selected
            ? Border.all(
                color: voucher.isDark ? AppColors.amber : AppColors.charcoal,
                width: 2,
              )
            : null,
        boxShadow: AppShadows.card,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 96,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  voucher.leftHighlight,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.title(color: leftColor)
                      .copyWith(fontSize: 22),
                ),
                const SizedBox(height: 2),
                Text(
                  voucher.leftSub,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.micro(color: titleColor).copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          // Ticket perforated divider
          Container(
            width: 1.5,
            margin: const EdgeInsets.symmetric(vertical: 12),
            color: (voucher.isDark ? AppColors.amber : AppColors.charcoal)
                .withValues(alpha: 0.45),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        voucher.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.sectionTitle(color: titleColor),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        voucher.subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.micro(color: subtitleColor),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: codeColor.withValues(alpha: 0.65),
                            ),
                          ),
                          child: Text(
                            voucher.code,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: codeColor,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: onUseTap,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: btnBg,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(
                            selected ? 'Used' : 'Use',
                            style: AppTextStyles.captionBold(color: btnText),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
