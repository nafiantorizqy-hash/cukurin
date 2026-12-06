import 'package:material_ui/material_ui.dart';
import '../../../core/state/app_state.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/app_widgets.dart';

/// Interactive Account Dashboard bottom sheets (Wallet, Linked Accounts,
/// Settings, Saved Addresses, Payment Methods, and Help Center).
class AccountDashboardSheets {
  AccountDashboardSheets._();

  static Widget _sheetHeader(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Center(
          child: Container(
            width: 48,
            height: 4,
            decoration: BoxDecoration(
              color: AppColors.amberTint,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        const SizedBox(height: 16),
        Text(title, style: AppTextStyles.heading(color: AppColors.ink)),
        const SizedBox(height: 4),
        Text(subtitle, style: AppTextStyles.caption(color: AppColors.gray)),
      ],
    );
  }

  static void showWalletSheet(BuildContext context, {bool focusTopUp = false}) {
    final appState = AppState.instance;
    const nominals = [50000, 100000, 250000, 500000];
    const channels = ['BCA VA', 'QRIS', 'GoPay', 'OVO'];
    var selectedNominal = 100000;
    var selectedChannel = 'BCA VA';
    final customCtrl = TextEditingController();

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetCtx) => StatefulBuilder(
        builder: (sheetCtx, setModalState) => ListenableBuilder(
          listenable: appState,
          builder: (context, _) => Padding(
            padding: EdgeInsets.fromLTRB(
              24,
              18,
              24,
              MediaQuery.of(sheetCtx).viewInsets.bottom + 24,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sheetHeader(
                    'CUKURIN Wallet',
                    'Kelola saldo, isi ulang instan, & riwayat transaksi',
                  ),
                  const SizedBox(height: 16),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: AppGradients.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Saldo Tersedia',
                              style: AppTextStyles.caption(
                                color: AppColors.sandText,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              appState.formatRp(appState.walletBalance),
                              style: AppTextStyles.title(
                                color: AppColors.amber,
                              ),
                            ),
                          ],
                        ),
                        const Icon(
                          Icons.account_balance_wallet_rounded,
                          color: AppColors.amber,
                          size: 34,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'Top Up Saldo',
                    style: AppTextStyles.sectionTitle(color: AppColors.ink),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: nominals.map((n) {
                      final active =
                          selectedNominal == n && customCtrl.text.trim().isEmpty;
                      return GestureDetector(
                        onTap: () => setModalState(() {
                          selectedNominal = n;
                          customCtrl.clear();
                        }),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: active
                                ? AppColors.charcoal
                                : AppColors.amberTint,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            appState.formatRp(n),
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
                  const SizedBox(height: 10),
                  AppTextField(
                    hint: 'Atau ketik nominal lain (mis. 75000)',
                    controller: customCtrl,
                    keyboardType: TextInputType.number,
                    prefixIcon: Icons.payments_outlined,
                    height: 50,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: channels.map((ch) {
                      final active = selectedChannel == ch;
                      return GestureDetector(
                        onTap: () => setModalState(() => selectedChannel = ch),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: active
                                ? AppColors.amber
                                : AppColors.inputBorder,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            ch,
                            style: AppTextStyles.micro(
                              color: AppColors.ink,
                            ).copyWith(fontWeight: FontWeight.w700),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 14),
                  AppPrimaryButton(
                    height: 50,
                    label: 'Top Up Sekarang',
                    onTap: () {
                      final parsedCustom = int.tryParse(
                        customCtrl.text.replaceAll(RegExp(r'[^0-9]'), ''),
                      );
                      final amount = (parsedCustom != null && parsedCustom > 0)
                          ? parsedCustom
                          : selectedNominal;
                      appState.topUpWallet(amount, selectedChannel);
                      customCtrl.clear();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Top up ${appState.formatRp(amount)} via $selectedChannel berhasil!',
                          ),
                        ),
                      );
                      if (focusTopUp) {
                        Navigator.of(sheetCtx).pop();
                      }
                    },
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Riwayat Transaksi',
                    style: AppTextStyles.sectionTitle(color: AppColors.ink),
                  ),
                  const SizedBox(height: 10),
                  ...appState.walletTransactions.take(5).map((tx) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.offWhite,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.inputBorder),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            tx.isCredit
                                ? Icons.arrow_downward_rounded
                                : Icons.arrow_upward_rounded,
                            size: 18,
                            color:
                                tx.isCredit ? AppColors.success : AppColors.danger,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  tx.title,
                                  style: AppTextStyles.captionBold(
                                    color: AppColors.ink,
                                  ),
                                ),
                                Text(
                                  tx.subtitle,
                                  style: AppTextStyles.micro(
                                    color: AppColors.gray,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            '${tx.isCredit ? '+' : '-'}${appState.formatRp(tx.amount)}',
                            style: AppTextStyles.captionBold(
                              color: tx.isCredit
                                  ? AppColors.success
                                  : AppColors.danger,
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    ).whenComplete(customCtrl.dispose);
  }

  static void showLinkedAccountsSheet(BuildContext context) {
    final appState = AppState.instance;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetCtx) => ListenableBuilder(
        listenable: appState,
        builder: (context, _) => Padding(
          padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sheetHeader(
                'Tautan Akun',
                'Hubungkan akun agar login & verifikasi booking lebih cepat',
              ),
              const SizedBox(height: 16),
              ...appState.linkedAccounts.map((acc) {
                final icon = switch (acc.id) {
                  'google' => Icons.g_mobiledata_rounded,
                  'whatsapp' => Icons.chat_rounded,
                  'facebook' => Icons.facebook_rounded,
                  _ => Icons.apple_rounded,
                };
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.offWhite,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: acc.isConnected
                          ? AppColors.amber.withValues(alpha: 0.45)
                          : AppColors.inputBorder,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: acc.isConnected
                              ? AppColors.charcoal
                              : AppColors.grayLight,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          icon,
                          color: acc.isConnected
                              ? AppColors.amber
                              : AppColors.gray,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              acc.provider,
                              style: AppTextStyles.bodyMedium(
                                color: AppColors.ink,
                              ),
                            ),
                            Text(
                              acc.accountLabel,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.micro(
                                color: acc.isConnected
                                    ? AppColors.success
                                    : AppColors.gray,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Switch(
                        value: acc.isConnected,
                        activeTrackColor: AppColors.amber,
                        onChanged: (_) => appState.toggleLinkedAccount(acc.id),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  static void showSettingsSheet(BuildContext context) {
    final appState = AppState.instance;
    final oldPassCtrl = TextEditingController();
    final newPassCtrl = TextEditingController();
    var showChangePass = false;

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetCtx) => StatefulBuilder(
        builder: (sheetCtx, setModalState) => ListenableBuilder(
          listenable: appState,
          builder: (context, _) => Padding(
            padding: EdgeInsets.fromLTRB(
              24,
              18,
              24,
              MediaQuery.of(sheetCtx).viewInsets.bottom + 24,
            ),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sheetHeader(
                    'Pengaturan Akun',
                    'Atur notifikasi, keamanan login, dan bahasa aplikasi',
                  ),
                  const SizedBox(height: 16),
                  _SwitchTile(
                    icon: Icons.notifications_active_outlined,
                    title: 'Notifikasi Status Booking',
                    subtitle: 'Info kedatangan barber & konfirmasi pesanan',
                    value: appState.pushNotificationsEnabled,
                    onChanged: appState.setPushNotifications,
                  ),
                  _SwitchTile(
                    icon: Icons.local_offer_outlined,
                    title: 'Email Promo & Voucher',
                    subtitle: 'Penawaran spesial member gold mingguan',
                    value: appState.promoEmailsEnabled,
                    onChanged: appState.setPromoEmails,
                  ),
                  _SwitchTile(
                    icon: Icons.fingerprint_rounded,
                    title: 'Kunci Biometrik / PIN',
                    subtitle: 'Verifikasi saat pembayaran CUKURIN Wallet',
                    value: appState.biometricLoginEnabled,
                    onChanged: appState.setBiometricLogin,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Bahasa Aplikasi',
                    style: AppTextStyles.captionBold(color: AppColors.gray),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: ['Bahasa Indonesia', 'English'].map((lang) {
                      final active = appState.appLanguage == lang;
                      return Padding(
                        padding: const EdgeInsets.only(right: 10),
                        child: GestureDetector(
                          onTap: () => appState.setAppLanguage(lang),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: active
                                  ? AppColors.charcoal
                                  : AppColors.amberTint,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              lang,
                              style: AppTextStyles.captionBold(
                                color: active
                                    ? AppColors.amber
                                    : AppColors.amberDark,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () => setModalState(
                      () => showChangePass = !showChangePass,
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.offWhite,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppColors.inputBorder),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.lock_reset_rounded,
                            color: AppColors.amberDark,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Ubah Password Akun',
                              style: AppTextStyles.bodyMedium(
                                color: AppColors.ink,
                              ),
                            ),
                          ),
                          Icon(
                            showChangePass
                                ? Icons.expand_less_rounded
                                : Icons.expand_more_rounded,
                            color: AppColors.gray,
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (showChangePass) ...[
                    const SizedBox(height: 12),
                    AppTextField(
                      hint: 'Password Saat Ini',
                      controller: oldPassCtrl,
                      obscureText: true,
                      height: 50,
                    ),
                    const SizedBox(height: 10),
                    AppTextField(
                      hint: 'Password Baru (min. 6 karakter)',
                      controller: newPassCtrl,
                      obscureText: true,
                      height: 50,
                    ),
                    const SizedBox(height: 12),
                    AppPrimaryButton(
                      height: 48,
                      label: 'Perbarui Password',
                      onTap: () {
                        if (newPassCtrl.text.trim().length < 6) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content:
                                  Text('Password baru minimal 6 karakter'),
                            ),
                          );
                          return;
                        }
                        oldPassCtrl.clear();
                        newPassCtrl.clear();
                        setModalState(() => showChangePass = false);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Password akun berhasil diubah!'),
                          ),
                        );
                      },
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    ).whenComplete(() {
      oldPassCtrl.dispose();
      newPassCtrl.dispose();
    });
  }

  static void showSavedAddressesSheet(BuildContext context) {
    final appState = AppState.instance;
    final labelCtrl = TextEditingController();
    final addrCtrl = TextEditingController();

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetCtx) => ListenableBuilder(
        listenable: appState,
        builder: (context, _) => Padding(
          padding: EdgeInsets.fromLTRB(
            24,
            18,
            24,
            MediaQuery.of(sheetCtx).viewInsets.bottom + 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _sheetHeader(
                  'Alamat Tersimpan',
                  'Pilih alamat utama atau tambahkan lokasi home service baru',
                ),
                const SizedBox(height: 16),
                ...appState.savedAddresses.map((item) {
                  final active = appState.serviceAddress == item.address;
                  return GestureDetector(
                    onTap: () => appState.updateAddress(item.address),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: active ? AppColors.amberTint : AppColors.offWhite,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: active ? AppColors.amber : AppColors.inputBorder,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            active
                                ? Icons.check_circle_rounded
                                : Icons.location_on_outlined,
                            color: active ? AppColors.amberDark : AppColors.gray,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.label,
                                  style: AppTextStyles.bodyMedium(
                                    color: AppColors.ink,
                                  ),
                                ),
                                Text(
                                  item.address,
                                  style: AppTextStyles.caption(
                                    color: AppColors.bodyMuted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (appState.savedAddresses.length > 1)
                            GestureDetector(
                              onTap: () => appState.removeSavedAddress(item.id),
                              child: const Icon(
                                Icons.delete_outline_rounded,
                                color: AppColors.danger,
                                size: 20,
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 12),
                Text(
                  'Tambah Alamat Baru',
                  style: AppTextStyles.sectionTitle(color: AppColors.ink),
                ),
                const SizedBox(height: 8),
                AppTextField(
                  hint: 'Label (mis. Apartemen / Rumah)',
                  controller: labelCtrl,
                  height: 48,
                ),
                const SizedBox(height: 8),
                AppTextField(
                  hint: 'Ketik alamat lengkap...',
                  controller: addrCtrl,
                  height: 52,
                ),
                const SizedBox(height: 12),
                AppPrimaryButton(
                  height: 48,
                  label: 'Simpan & Jadikan Utama',
                  onTap: () {
                    if (addrCtrl.text.trim().isEmpty) return;
                    appState.addSavedAddress(labelCtrl.text, addrCtrl.text);
                    labelCtrl.clear();
                    addrCtrl.clear();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    ).whenComplete(() {
      labelCtrl.dispose();
      addrCtrl.dispose();
    });
  }

  static void showPaymentMethodsSheet(BuildContext context) {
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
      (label: 'Tunai', defaultDetail: 'Bayar langsung ke barber'),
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
            18,
            24,
            MediaQuery.of(sheetCtx).viewInsets.bottom + 24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sheetHeader(
                'Metode Pembayaran Default',
                'Digunakan otomatis saat kamu melakukan Confirm Booking',
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: methods.map((m) {
                  final active = selectedLabel == m.label;
                  return GestureDetector(
                    onTap: () => setModalState(() {
                      selectedLabel = m.label;
                      detailCtrl.text = m.defaultDetail;
                    }),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color:
                            active ? AppColors.charcoal : AppColors.amberTint,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        m.label,
                        style: AppTextStyles.captionBold(
                          color:
                              active ? AppColors.amber : AppColors.amberDark,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 14),
              AppTextField(
                hint: 'Nomor rekening / e-wallet / catatan',
                controller: detailCtrl,
                prefixIcon: Icons.credit_card_rounded,
              ),
              const SizedBox(height: 16),
              AppPrimaryButton(
                label: 'Simpan Metode Pembayaran',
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

  static void showHelpCenterSheet(
    BuildContext context, {
    VoidCallback? onChatAdmin,
  }) {
    const faqs = [
      (
        q: 'Bagaimana cara memesan barber ke rumah?',
        a: 'Pilih barber atau layanan di Home, tambahkan ke keranjang, atur alamat & jadwal di halaman Confirm Booking, lalu konfirmasi.',
      ),
      (
        q: 'Apakah pesanan aktif bisa dibatalkan?',
        a: 'Bisa. Buka tab Orders -> pilih sub-tab Pesanan -> tekan Batalkan Pesanan pada order yang masih berstatus Aktif.',
      ),
      (
        q: 'Bagaimana cara bayar pakai CUKURIN Wallet?',
        a: 'Isi saldo melalui kartu CUKURIN Wallet di Dashboard Akun, lalu pilih CUKURIN Wallet saat checkout.',
      ),
      (
        q: 'Bagaimana menautkan akun Google / WhatsApp?',
        a: 'Masuk ke Dashboard Akun -> Tautan Akun, lalu aktifkan switch pada penyedia akun yang ingin dihubungkan.',
      ),
    ];

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetCtx) => Padding(
        padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _sheetHeader(
                'Pusat Bantuan & Tentang Aplikasi',
                'CUKURIN Home Barbershop · Versi 1.0.0',
              ),
              const SizedBox(height: 14),
              ...faqs.map(
                (f) => Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  decoration: BoxDecoration(
                    color: AppColors.offWhite,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.inputBorder),
                  ),
                  child: ExpansionTile(
                    tilePadding: const EdgeInsets.symmetric(horizontal: 14),
                    childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
                    title: Text(
                      f.q,
                      style: AppTextStyles.captionBold(color: AppColors.ink),
                    ),
                    children: [
                      Text(
                        f.a,
                        style: AppTextStyles.caption(color: AppColors.bodyMuted),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 14),
              if (onChatAdmin != null)
                AppPrimaryButton(
                  height: 50,
                  label: 'Hubungi Barber / Admin via Chat',
                  onTap: () {
                    Navigator.of(sheetCtx).pop();
                    onChatAdmin();
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  const _SwitchTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.offWhite,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.inputBorder),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.amberDark, size: 22),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: AppTextStyles.bodyMedium(color: AppColors.ink)),
                Text(subtitle, style: AppTextStyles.micro(color: AppColors.gray)),
              ],
            ),
          ),
          Switch(
            value: value,
            activeTrackColor: AppColors.amber,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
