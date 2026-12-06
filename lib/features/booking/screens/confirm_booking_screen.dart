import 'package:material_ui/material_ui.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../profile/widgets/account_dashboard_sheets.dart';
import 'booking_details_screen.dart';
import 'booking_success_screen.dart';

/// Screen 1.33 — Confirm Booking matching Figma node 169:25940.
class ConfirmBookingScreen extends StatefulWidget {
  const ConfirmBookingScreen({
    super.key,
    this.onCompleted,
  });

  final VoidCallback? onCompleted;

  @override
  State<ConfirmBookingScreen> createState() => _ConfirmBookingScreenState();
}

class _ConfirmBookingScreenState extends State<ConfirmBookingScreen> {
  static const _scheduleOptions = [
    'Hari Ini · 16:00 WIB',
    'Hari Ini · 19:00 WIB',
    'Besok · 10:00 WIB',
    'Besok · 14:00 WIB',
  ];

  void _editAddressSheet() {
    final appState = AppState.instance;
    final ctrl = TextEditingController(text: appState.serviceAddress);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetCtx) => Padding(
        padding: EdgeInsets.fromLTRB(
          24,
          20,
          24,
          MediaQuery.of(sheetCtx).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Ubah Alamat Layanan',
              style: AppTextStyles.heading(color: AppColors.ink),
            ),
            const SizedBox(height: 6),
            Text(
              'Ketik alamat lengkap rumah/lokasi tempat barber akan datang',
              style: AppTextStyles.caption(color: AppColors.gray),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(15),
                border: Border.all(color: AppColors.amber, width: 1.2),
                boxShadow: AppShadows.input,
              ),
              child: TextField(
                controller: ctrl,
                maxLines: 3,
                style: AppTextStyles.body(color: AppColors.ink),
                decoration: const InputDecoration(
                  filled: false,
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  hintText: 'Contoh: Jl. Sudirman Kav. 52, Jakarta Selatan',
                ),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: appState.savedAddresses
                  .map(
                    (saved) => ActionChip(
                      label: Text(saved.label),
                      onPressed: () {
                        ctrl.text = saved.address;
                      },
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 18),
            AppPrimaryButton(
              label: 'Simpan Alamat',
              onTap: () {
                if (ctrl.text.trim().isEmpty) return;
                appState.updateAddress(ctrl.text);
                Navigator.of(sheetCtx).pop();
              },
            ),
          ],
        ),
      ),
    ).whenComplete(ctrl.dispose);
  }

  void _editPaymentSheet() {
    final appState = AppState.instance;
    final methods = [
      (
        label: 'CUKURIN Wallet',
        defaultDetail: 'Saldo ${appState.formatRp(appState.walletBalance)}'
      ),
      (label: 'PayPal', defaultDetail: '2121 6352 8465 ****'),
      (label: 'GoPay', defaultDetail: appState.userPhone),
      (label: 'OVO', defaultDetail: appState.userPhone),
      (label: 'BCA VA', defaultDetail: '3901 0812 3456 7890'),
      (label: 'Tunai', defaultDetail: 'Bayar di tempat'),
    ];
    var selectedLabel = appState.paymentLabel;
    final detailCtrl = TextEditingController(text: appState.paymentDetail);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetCtx) => StatefulBuilder(
        builder: (sheetCtx, setModalState) => Padding(
          padding: EdgeInsets.fromLTRB(
            24,
            20,
            24,
            MediaQuery.of(sheetCtx).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Pilih Metode Pembayaran',
                style: AppTextStyles.heading(color: AppColors.ink),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: methods.map((m) {
                  final active = selectedLabel == m.label;
                  return GestureDetector(
                    onTap: () {
                      setModalState(() {
                        selectedLabel = m.label;
                        detailCtrl.text = m.defaultDetail;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: active
                            ? AppColors.charcoal
                            : AppColors.amberTint,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        m.label,
                        style: AppTextStyles.captionBold(
                          color: active
                              ? AppColors.amber
                              : AppColors.amberDark,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              AppTextField(
                hint: 'Nomor rekening / HP / catatan',
                controller: detailCtrl,
                prefixIcon: Icons.credit_card_rounded,
              ),
              const SizedBox(height: 18),
              AppPrimaryButton(
                label: 'Simpan Pembayaran',
                onTap: () {
                  appState.updatePayment(
                    selectedLabel,
                    detailCtrl.text.trim().isEmpty
                        ? 'Bayar di tempat'
                        : detailCtrl.text.trim(),
                  );
                  Navigator.of(sheetCtx).pop();
                },
              ),
            ],
          ),
        ),
      ),
    ).whenComplete(detailCtrl.dispose);
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppState.instance;

    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: AppColors.offWhite,
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AppBackButton(),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Text(
                      'Confirm Booking',
                      style: AppTextStyles.title(color: AppColors.ink),
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Service Location card with real address editing
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: AppShadows.input,
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Service Location',
                              style: AppTextStyles.body(color: AppColors.gray),
                            ),
                            GestureDetector(
                              onTap: _editAddressSheet,
                              child: Text(
                                'Edit',
                                style: AppTextStyles.bodyMedium(
                                  color: AppColors.amberDark,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Container(
                              width: 36,
                              height: 36,
                              decoration: const BoxDecoration(
                                color: AppColors.amber,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.location_on_rounded,
                                color: AppColors.amberDark,
                                size: 20,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Text(
                                appState.serviceAddress,
                                style: AppTextStyles.bodyMedium(
                                  color: AppColors.ink,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Schedule picker card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: AppShadows.input,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Jadwal Kunjungan',
                          style: AppTextStyles.body(color: AppColors.gray),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: _scheduleOptions.map((slot) {
                            final active = appState.bookingSchedule == slot;
                            return GestureDetector(
                              onTap: () => appState.updateSchedule(slot),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: active
                                      ? AppColors.charcoal
                                      : AppColors.amberTint,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  slot,
                                  style: AppTextStyles.micro(
                                    color: active
                                        ? AppColors.amber
                                        : AppColors.amberDark,
                                  ).copyWith(fontWeight: FontWeight.w700),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Payment Method card
                  Container(
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: AppShadows.input,
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Payment Method',
                              style: AppTextStyles.body(color: AppColors.gray),
                            ),
                            GestureDetector(
                              onTap: _editPaymentSheet,
                              child: Text(
                                'Edit',
                                style: AppTextStyles.bodyMedium(
                                  color: AppColors.amberDark,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.payment_rounded,
                                  color: AppColors.infoBlue,
                                  size: 24,
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  appState.paymentLabel,
                                  style: AppTextStyles.subheading(
                                    color: AppColors.infoBlue,
                                  ).copyWith(fontStyle: FontStyle.italic),
                                ),
                              ],
                            ),
                            Flexible(
                              child: Text(
                                appState.paymentDetail,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.body(
                                  color: AppColors.bodyMuted,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),
                  BookingSummaryCard(
                    subTotal: appState.formatRp(appState.subTotal),
                    fee: appState.formatRp(appState.homeVisitFee),
                    discount: appState.formatRp(appState.discountAmount),
                    total: appState.formatRp(appState.totalAmount),
                    buttonLabel: 'Confirm Booking',
                    onConfirm: appState.cartItems.isEmpty
                        ? null
                        : () {
                            if (appState.paymentLabel == 'CUKURIN Wallet' &&
                                appState.walletBalance < appState.totalAmount) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: const Text(
                                    'Saldo CUKURIN Wallet kurang. Silakan Top Up terlebih dahulu.',
                                  ),
                                  action: SnackBarAction(
                                    label: 'Top Up',
                                    onPressed: () =>
                                        AccountDashboardSheets.showWalletSheet(
                                      context,
                                      focusTopUp: true,
                                    ),
                                  ),
                                ),
                              );
                              return;
                            }
                            appState.placeOrder();
                            widget.onCompleted?.call();
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (_) => const BookingSuccessScreen(),
                              ),
                            );
                          },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
