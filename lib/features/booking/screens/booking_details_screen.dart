import 'package:material_ui/material_ui.dart';
import '../../../core/data/mock_data.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/animated_entry.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../detail/screens/voucher_promo_screen.dart';
import 'confirm_booking_screen.dart';

/// Screen 1.31 — Booking Details & Active Orders matching Figma node 169:19510.
class BookingDetailsScreen extends StatefulWidget {
  const BookingDetailsScreen({
    super.key,
    required this.onBackToHome,
  });

  final VoidCallback onBackToHome;

  @override
  State<BookingDetailsScreen> createState() => _BookingDetailsScreenState();
}

class _BookingDetailsScreenState extends State<BookingDetailsScreen> {
  int _tabIndex = 0; // 0 = Keranjang, 1 = Pesanan Saya

  void _confirmCancelOrder(BarberOrder order) {
    showDialog<void>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Batalkan Pesanan?'),
        content: Text(
          'Pesanan ${order.id} (${order.title}) dengan ${order.barberName} akan dibatalkan.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(),
            child: const Text('Kembali'),
          ),
          TextButton(
            onPressed: () {
              AppState.instance.cancelOrder(order.id);
              Navigator.of(dialogCtx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Pesanan ${order.id} telah dibatalkan'),
                ),
              );
            },
            child: const Text(
              'Ya, Batalkan',
              style: TextStyle(color: AppColors.danger),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmClearCart() {
    showDialog<void>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Batalkan Semua Pesanan?'),
        content: const Text(
          'Semua layanan yang dipilih di keranjang akan dihapus.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              AppState.instance.clearCart();
              Navigator.of(dialogCtx).pop();
            },
            child: const Text(
              'Hapus Semua',
              style: TextStyle(color: AppColors.danger),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppState.instance;

    return ListenableBuilder(
      listenable: appState,
      builder: (context, _) {
        final items = appState.cartItems;
        final orders = appState.orders;
        final voucher = appState.appliedVoucher;

        return SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 96),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AppBackButton(onTap: widget.onBackToHome),
                    if (_tabIndex == 0 && items.isNotEmpty)
                      TextButton.icon(
                        onPressed: _confirmClearCart,
                        icon: const Icon(
                          Icons.delete_sweep_outlined,
                          color: AppColors.danger,
                          size: 18,
                        ),
                        label: Text(
                          'Batalkan',
                          style: AppTextStyles.captionBold(
                            color: AppColors.danger,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: Text(
                    'Booking details',
                    style: AppTextStyles.title(color: AppColors.ink),
                  ),
                ),
                const SizedBox(height: 12),
                // Segment switch: Keranjang vs Pesanan Aktif
                Row(
                  children: [
                    Expanded(
                      child: _SegmentButton(
                        label: 'Keranjang (${items.length})',
                        selected: _tabIndex == 0,
                        onTap: () => setState(() => _tabIndex = 0),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _SegmentButton(
                        label: 'Pesanan (${orders.length})',
                        selected: _tabIndex == 1,
                        onTap: () => setState(() => _tabIndex = 1),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                if (_tabIndex == 0) ...[
                  Expanded(
                    child: items.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(
                                  Icons.shopping_bag_outlined,
                                  size: 48,
                                  color: AppColors.gray,
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  'Belum ada layanan dipilih',
                                  style:
                                      AppTextStyles.body(color: AppColors.gray),
                                ),
                                const SizedBox(height: 12),
                                TextButton(
                                  onPressed: widget.onBackToHome,
                                  child: Text(
                                    'Cari Layanan Barber',
                                    style: AppTextStyles.captionBold(
                                      color: AppColors.amberDark,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        : ListView.separated(
                            itemCount: items.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 14),
                            itemBuilder: (context, index) {
                              final entry = items[index];
                              return FadeSlideEntry(
                                delay: Duration(milliseconds: index * 60),
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: AppColors.white,
                                    borderRadius: BorderRadius.circular(22),
                                    boxShadow: AppShadows.input,
                                  ),
                                  child: Row(
                                    children: [
                                      AppPhotoAvatar(
                                        imagePath: entry.service.imagePath,
                                        width: 62,
                                        height: 62,
                                        borderRadius: 16,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              entry.service.name,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: AppTextStyles.sectionTitle(
                                                color: AppColors.ink,
                                              ),
                                            ),
                                            Text(
                                              entry.service.barberName,
                                              style: AppTextStyles.caption(
                                                color: AppColors.gray,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              entry.service.priceLabel,
                                              style: AppTextStyles.subheading(
                                                color: AppColors.amberDark,
                                              ).copyWith(fontSize: 16),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          GestureDetector(
                                            onTap: () =>
                                                appState.removeCartItem(index),
                                            child: const Padding(
                                              padding:
                                                  EdgeInsets.only(bottom: 8),
                                              child: Icon(
                                                Icons.delete_outline_rounded,
                                                color: AppColors.danger,
                                                size: 18,
                                              ),
                                            ),
                                          ),
                                          Row(
                                            children: [
                                              _QtyButton(
                                                icon: Icons.remove,
                                                filled: false,
                                                onTap: () => appState
                                                    .changeQuantity(index, -1),
                                              ),
                                              Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 9,
                                                ),
                                                child: Text(
                                                  '${entry.quantity}',
                                                  style:
                                                      AppTextStyles.bodyMedium(
                                                    color: AppColors.ink,
                                                  ),
                                                ),
                                              ),
                                              _QtyButton(
                                                icon: Icons.add,
                                                filled: true,
                                                onTap: () => appState
                                                    .changeQuantity(index, 1),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                  if (items.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    GestureDetector(
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => VoucherPromoScreen(
                            appliedVoucher: voucher,
                            onSelectVoucher: appState.applyVoucher,
                          ),
                        ),
                      ),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.amberTint,
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: AppColors.amber.withValues(alpha: 0.35),
                          ),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.confirmation_number_rounded,
                              size: 18,
                              color: AppColors.amberDark,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                voucher != null
                                    ? 'Voucher: ${voucher.title} (-${appState.formatRp(voucher.discountAmount)})'
                                    : 'Pakai Voucher Promo',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.captionBold(
                                  color: AppColors.amberDark,
                                ),
                              ),
                            ),
                            const Icon(
                              Icons.chevron_right_rounded,
                              size: 18,
                              color: AppColors.amberDark,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                  const SizedBox(height: 10),
                  BookingSummaryCard(
                    subTotal: appState.formatRp(appState.subTotal),
                    fee: appState.formatRp(appState.homeVisitFee),
                    discount: appState.formatRp(appState.discountAmount),
                    total: appState.formatRp(appState.totalAmount),
                    buttonLabel: 'Confirm Booking',
                    onConfirm: items.isEmpty
                        ? null
                        : () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => ConfirmBookingScreen(
                                  onCompleted: () {
                                    if (mounted) {
                                      setState(() => _tabIndex = 1);
                                    }
                                  },
                                ),
                              ),
                            );
                          },
                  ),
                ] else ...[
                  Expanded(
                    child: orders.isEmpty
                        ? Center(
                            child: Text(
                              'Belum ada riwayat pesanan',
                              style: AppTextStyles.body(color: AppColors.gray),
                            ),
                          )
                        : ListView.separated(
                            itemCount: orders.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 14),
                            itemBuilder: (context, index) {
                              final order = orders[index];
                              return _OrderStatusCard(
                                order: order,
                                onCancelTap:
                                    order.status == OrderStatus.active
                                        ? () => _confirmCancelOrder(order)
                                        : null,
                              );
                            },
                          ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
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
        height: 40,
        alignment: Alignment.center,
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

class _OrderStatusCard extends StatelessWidget {
  const _OrderStatusCard({
    required this.order,
    this.onCancelTap,
  });

  final BarberOrder order;
  final VoidCallback? onCancelTap;

  @override
  Widget build(BuildContext context) {
    final (statusText, statusColor) = switch (order.status) {
      OrderStatus.active => ('Aktif', AppColors.success),
      OrderStatus.completed => ('Selesai', AppColors.infoBlue),
      OrderStatus.canceled => ('Dibatalkan', AppColors.danger),
    };

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '${order.id} · ${order.barberName}',
                style: AppTextStyles.captionBold(color: AppColors.gray),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  statusText,
                  style: AppTextStyles.micro(color: statusColor).copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            order.title,
            style: AppTextStyles.sectionTitle(color: AppColors.ink),
          ),
          const SizedBox(height: 6),
          Text(
            'Jadwal: ${order.schedule}',
            style: AppTextStyles.caption(color: AppColors.bodyMuted),
          ),
          Text(
            'Alamat: ${order.address}',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.caption(color: AppColors.gray),
          ),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                order.totalLabel,
                style: AppTextStyles.subheading(color: AppColors.amberDark),
              ),
              if (onCancelTap != null)
                GestureDetector(
                  onTap: onCancelTap,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.danger.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      'Batalkan Pesanan',
                      style: AppTextStyles.captionBold(
                        color: AppColors.danger,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  const _QtyButton({
    required this.icon,
    required this.filled,
    required this.onTap,
  });

  final IconData icon;
  final bool filled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 26,
        height: 26,
        decoration: BoxDecoration(
          color: filled ? AppColors.charcoal : AppColors.grayLight,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: 16,
          color: filled ? AppColors.white : AppColors.charcoal,
        ),
      ),
    );
  }
}

/// Dark charcoal summary card shared by Booking Details (1.31) & Confirm Booking (1.33).
class BookingSummaryCard extends StatelessWidget {
  const BookingSummaryCard({
    super.key,
    required this.subTotal,
    required this.fee,
    required this.discount,
    required this.total,
    required this.buttonLabel,
    required this.onConfirm,
  });

  final String subTotal;
  final String fee;
  final String discount;
  final String total;
  final String buttonLabel;
  final VoidCallback? onConfirm;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(22, 16, 22, 14),
      decoration: BoxDecoration(
        color: AppColors.charcoal,
        borderRadius: BorderRadius.circular(22),
        boxShadow: AppShadows.card,
      ),
      child: Column(
        children: [
          _SummaryRow(label: 'Sub-Total', value: subTotal),
          const SizedBox(height: 6),
          _SummaryRow(label: 'Home Visit Fee', value: fee),
          const SizedBox(height: 6),
          _SummaryRow(label: 'Discount', value: discount),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: AppTextStyles.heading(color: AppColors.white)
                    .copyWith(fontSize: 18),
              ),
              Text(
                total,
                style: AppTextStyles.heading(color: AppColors.white)
                    .copyWith(fontSize: 18),
              ),
            ],
          ),
          const SizedBox(height: 14),
          GestureDetector(
            onTap: onConfirm,
            child: Opacity(
              opacity: onConfirm == null ? 0.45 : 1.0,
              child: Container(
                width: double.infinity,
                height: 52,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                alignment: Alignment.center,
                child: Text(
                  buttonLabel,
                  style: AppTextStyles.sectionTitle(color: AppColors.amberDark),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyMedium(color: AppColors.white),
        ),
        Text(
          value,
          style: AppTextStyles.bodyMedium(color: AppColors.white),
        ),
      ],
    );
  }
}
