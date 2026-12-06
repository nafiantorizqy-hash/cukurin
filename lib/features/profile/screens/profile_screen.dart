import 'package:material_ui/material_ui.dart';
import '../../../core/data/mock_data.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_widgets.dart';
import '../../auth/screens/login_screen.dart';
import '../../detail/screens/notification_screen.dart';
import '../../detail/screens/voucher_promo_screen.dart';
import '../widgets/account_dashboard_sheets.dart';

/// Screen 1.43 — Account Dashboard & Profile matching Figma node 169:31141.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({
    super.key,
    required this.onBookAgain,
    this.onOpenOrders,
    this.onOpenChat,
  });

  final VoidCallback onBookAgain;
  final VoidCallback? onOpenOrders;
  final VoidCallback? onOpenChat;

  void _openEditProfile(BuildContext context) {
    final appState = AppState.instance;
    final nameCtrl = TextEditingController(text: appState.userName);
    final emailCtrl = TextEditingController(text: appState.userEmail);
    final phoneCtrl = TextEditingController(text: appState.userPhone);
    final addrCtrl = TextEditingController(text: appState.serviceAddress);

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
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Edit Profil',
                style: AppTextStyles.heading(color: AppColors.ink),
              ),
              const SizedBox(height: 16),
              AppTextField(
                hint: 'Nama Lengkap',
                controller: nameCtrl,
                prefixIcon: Icons.person_outline_rounded,
              ),
              const SizedBox(height: 12),
              AppTextField(
                hint: 'Email',
                controller: emailCtrl,
                keyboardType: TextInputType.emailAddress,
                prefixIcon: Icons.email_outlined,
              ),
              const SizedBox(height: 12),
              AppTextField(
                hint: 'Nomor Telepon',
                controller: phoneCtrl,
                keyboardType: TextInputType.phone,
                prefixIcon: Icons.phone_outlined,
              ),
              const SizedBox(height: 12),
              AppTextField(
                hint: 'Alamat Default',
                controller: addrCtrl,
                prefixIcon: Icons.location_on_outlined,
              ),
              const SizedBox(height: 18),
              AppPrimaryButton(
                label: 'Simpan Perubahan',
                onTap: () {
                  appState.updateProfile(
                    name: nameCtrl.text,
                    email: emailCtrl.text,
                    phone: phoneCtrl.text,
                  );
                  appState.updateAddress(addrCtrl.text);
                  Navigator.of(sheetCtx).pop();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Profil diperbarui')),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    ).whenComplete(() {
      nameCtrl.dispose();
      emailCtrl.dispose();
      phoneCtrl.dispose();
      addrCtrl.dispose();
    });
  }

  void _confirmLogout(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Keluar dari Akun?'),
        content: const Text(
          'Kamu perlu login kembali untuk mengakses riwayat booking dan wallet.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogCtx).pop();
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (_) => false,
              );
            },
            child: const Text(
              'Logout',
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
        final favoriteBarber = AppMockData.barbers.firstWhere(
          (b) => appState.favoriteBarberIds.contains(b.id),
          orElse: () => AppMockData.barbers[2],
        );
        final favoriteService = AppMockData.services[2];
        final connectedCount =
            appState.linkedAccounts.where((a) => a.isConnected).length;

        return SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 108),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top profile banner with real barbershop photo
              SizedBox(
                width: double.infinity,
                height: 230,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      'assets/images/onboarding_hero.jpg',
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
                            AppColors.charcoal.withValues(alpha: 0.4),
                            AppColors.charcoal.withValues(alpha: 0.85),
                          ],
                        ),
                      ),
                    ),
                    Center(
                      child: AppPhotoAvatar(
                        imagePath: 'assets/images/barber_shop_1.jpg',
                        width: 92,
                        height: 92,
                        isCircle: true,
                        borderColor: AppColors.amber,
                        borderWidth: 2.5,
                        fallbackIcon: Icons.person_rounded,
                      ),
                    ),
                    SafeArea(
                      child: Align(
                        alignment: Alignment.topRight,
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: AppNotificationButton(
                            hasUnread: appState.hasUnreadNotifications,
                            onTap: () => Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const NotificationScreen(),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Rounded white profile dashboard sheet
              Transform.translate(
                offset: const Offset(0, -26),
                child: Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: AppColors.white,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(28)),
                  ),
                  padding: const EdgeInsets.fromLTRB(22, 14, 22, 0),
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
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.amber.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Text(
                              'Member Gold',
                              style: AppTextStyles.captionBold(
                                color: AppColors.amberDark,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '· $connectedCount Akun Tertaut',
                            style: AppTextStyles.micro(
                              color: AppColors.success,
                            ).copyWith(fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              appState.userName,
                              style: AppTextStyles.title(color: AppColors.ink)
                                  .copyWith(fontSize: 25),
                            ),
                          ),
                          GestureDetector(
                            onTap: () => _openEditProfile(context),
                            child: Container(
                              width: 36,
                              height: 36,
                              decoration: BoxDecoration(
                                color: AppColors.amberTint,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: const Icon(
                                Icons.edit_rounded,
                                color: AppColors.amberDark,
                                size: 20,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${appState.userEmail} · ${appState.userPhone}',
                        style: AppTextStyles.caption(color: AppColors.gray),
                      ),
                      const SizedBox(height: 18),

                      // Quick Dashboard Stat Row
                      Row(
                        children: [
                          Expanded(
                            child: _StatPill(
                              label: 'Voucher',
                              value: '${AppMockData.vouchers.length}',
                              icon: Icons.confirmation_number_outlined,
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => VoucherPromoScreen(
                                    appliedVoucher: appState.appliedVoucher,
                                    onSelectVoucher: appState.applyVoucher,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _StatPill(
                              label: 'Pesanan',
                              value: '${appState.orders.length}',
                              icon: Icons.receipt_long_rounded,
                              onTap: onOpenOrders,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: _StatPill(
                              label: 'Favorit',
                              value: '${appState.favoriteBarberIds.length}',
                              icon: Icons.favorite_border_rounded,
                              onTap: onBookAgain,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),

                      // CUKURIN Wallet Dashboard Card
                      GestureDetector(
                        onTap: () =>
                            AccountDashboardSheets.showWalletSheet(context),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            gradient: AppGradients.primary,
                            borderRadius: BorderRadius.circular(22),
                            boxShadow: AppShadows.card,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      const Icon(
                                        Icons.account_balance_wallet_rounded,
                                        color: AppColors.amber,
                                        size: 20,
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        'CUKURIN Wallet',
                                        style: AppTextStyles.captionBold(
                                          color: AppColors.sandText,
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    'Detail >',
                                    style: AppTextStyles.micro(
                                      color: AppColors.amberLight,
                                    ).copyWith(fontWeight: FontWeight.w700),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    appState.formatRp(appState.walletBalance),
                                    style: AppTextStyles.title(
                                      color: AppColors.white,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      GestureDetector(
                                        onTap: () => AccountDashboardSheets
                                            .showWalletSheet(
                                          context,
                                          focusTopUp: true,
                                        ),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 14,
                                            vertical: 8,
                                          ),
                                          decoration: BoxDecoration(
                                            color: AppColors.amber,
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          child: Text(
                                            '+ Top Up',
                                            style: AppTextStyles.captionBold(
                                              color: AppColors.charcoal,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),

                      // Dashboard: Akun & Pembayaran
                      Text(
                        'Dashboard Akun',
                        style: AppTextStyles.sectionTitle(color: AppColors.ink),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(22),
                          boxShadow: AppShadows.card,
                        ),
                        child: Column(
                          children: [
                            _DashboardMenuTile(
                              icon: Icons.confirmation_number_rounded,
                              title: 'Voucher Promo',
                              subtitle: appState.appliedVoucher != null
                                  ? 'Aktif: ${appState.appliedVoucher!.title}'
                                  : '${AppMockData.vouchers.length} voucher tersedia',
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => VoucherPromoScreen(
                                    appliedVoucher: appState.appliedVoucher,
                                    onSelectVoucher: appState.applyVoucher,
                                  ),
                                ),
                              ),
                            ),
                            const _TileDivider(),
                            _DashboardMenuTile(
                              icon: Icons.location_on_rounded,
                              title: 'Alamat Tersimpan',
                              subtitle: appState.serviceAddress,
                              onTap: () => AccountDashboardSheets
                                  .showSavedAddressesSheet(context),
                            ),
                            const _TileDivider(),
                            _DashboardMenuTile(
                              icon: Icons.payment_rounded,
                              title: 'Metode Pembayaran',
                              subtitle:
                                  '${appState.paymentLabel} · ${appState.paymentDetail}',
                              onTap: () => AccountDashboardSheets
                                  .showPaymentMethodsSheet(context),
                            ),
                            const _TileDivider(),
                            _DashboardMenuTile(
                              icon: Icons.link_rounded,
                              title: 'Tautan Akun',
                              subtitle:
                                  '$connectedCount dari ${appState.linkedAccounts.length} akun terhubung (Google, WA, FB)',
                              onTap: () => AccountDashboardSheets
                                  .showLinkedAccountsSheet(context),
                            ),
                            const _TileDivider(),
                            _DashboardMenuTile(
                              icon: Icons.settings_rounded,
                              title: 'Pengaturan Aplikasi',
                              subtitle:
                                  'Notifikasi, Keamanan, Password & ${appState.appLanguage}',
                              onTap: () =>
                                  AccountDashboardSheets.showSettingsSheet(
                                context,
                              ),
                            ),
                            const _TileDivider(),
                            _DashboardMenuTile(
                              icon: Icons.help_outline_rounded,
                              title: 'Pusat Bantuan & Tentang',
                              subtitle: 'FAQ, Bantuan Order & CUKURIN v1.0.0',
                              onTap: () => AccountDashboardSheets
                                  .showHelpCenterSheet(
                                context,
                                onChatAdmin: onOpenChat,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 22),

                      // Favorite Barber / Service
                      Text(
                        'Favorite',
                        style: AppTextStyles.sectionTitle(color: AppColors.ink),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(22),
                          boxShadow: AppShadows.card,
                        ),
                        child: Row(
                          children: [
                            AppPhotoAvatar(
                              imagePath: favoriteBarber.imagePath,
                              width: 62,
                              height: 62,
                              borderRadius: 16,
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '${favoriteService.name} · ${favoriteBarber.name}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: AppTextStyles.sectionTitle(
                                      color: AppColors.ink,
                                    ),
                                  ),
                                  Text(
                                    favoriteBarber.specialty,
                                    style: AppTextStyles.caption(
                                      color: AppColors.gray,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    favoriteService.priceLabel,
                                    style: AppTextStyles.subheading(
                                      color: AppColors.amberDark,
                                    ).copyWith(fontSize: 17),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            GestureDetector(
                              onTap: onBookAgain,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 10,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.charcoal,
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                child: Text(
                                  'Book Again',
                                  style: AppTextStyles.captionBold(
                                    color: AppColors.amber,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),

                      Center(
                        child: TextButton.icon(
                          onPressed: () => _confirmLogout(context),
                          icon: const Icon(
                            Icons.logout_rounded,
                            color: AppColors.danger,
                            size: 18,
                          ),
                          label: Text(
                            'Logout',
                            style: AppTextStyles.captionBold(
                              color: AppColors.danger,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _StatPill extends StatelessWidget {
  const _StatPill({
    required this.label,
    required this.value,
    required this.icon,
    this.onTap,
  });

  final String label;
  final String value;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: AppColors.offWhite,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.inputBorder),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.amberDark, size: 18),
            const SizedBox(height: 4),
            Text(
              value,
              style: AppTextStyles.subheading(color: AppColors.ink),
            ),
            Text(
              label,
              style: AppTextStyles.micro(color: AppColors.gray),
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardMenuTile extends StatelessWidget {
  const _DashboardMenuTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.amber.withValues(alpha: 0.14),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: AppColors.amberDark, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.bodyMedium(color: AppColors.ink),
                  ),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.micro(color: AppColors.gray),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              color: AppColors.gray,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

class _TileDivider extends StatelessWidget {
  const _TileDivider();

  @override
  Widget build(BuildContext context) {
    return const Divider(
      height: 1,
      thickness: 1,
      indent: 70,
      color: AppColors.inputBorder,
    );
  }
}
