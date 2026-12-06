import 'package:material_ui/material_ui.dart';
import '../data/mock_data.dart';

/// Shared application state so user interactions persist across all tabs & screens.
class AppState extends ChangeNotifier {
  AppState._();
  static final AppState instance = AppState._();

  // User profile
  String userName = 'Steven Rusthee';
  String userEmail = 'stevenrusthee99@gmail.com';
  String userPhone = '0812-3456-7890';
  String serviceAddress = 'Jl. Sudirman Kav. 52, Jakarta Selatan 12190';
  String paymentLabel = 'PayPal';
  String paymentDetail = '2121 6352 8465 ****';
  String bookingSchedule = 'Hari Ini · 16:00 WIB';

  // Account Dashboard: Wallet, Settings, Linked Accounts, Saved Addresses
  int walletBalance = 250000;
  bool pushNotificationsEnabled = true;
  bool promoEmailsEnabled = true;
  bool biometricLoginEnabled = false;
  String appLanguage = 'Bahasa Indonesia';

  final List<WalletTransaction> walletTransactions = [
    const WalletTransaction(
      id: 'tx1',
      title: 'Top Up Saldo via BCA VA',
      subtitle: 'Hari ini · 09:40',
      amount: 100000,
      isCredit: true,
    ),
    const WalletTransaction(
      id: 'tx2',
      title: 'Pembayaran Low Fade',
      subtitle: 'Kemarin · 16:15',
      amount: 35000,
      isCredit: false,
    ),
    const WalletTransaction(
      id: 'tx3',
      title: 'Cashback Member Gold',
      subtitle: '2 hari lalu · 11:05',
      amount: 25000,
      isCredit: true,
    ),
  ];

  final List<LinkedAccount> linkedAccounts = [
    LinkedAccount(
      id: 'google',
      provider: 'Google',
      accountLabel: 'stevenrusthee99@gmail.com',
      isConnected: true,
    ),
    LinkedAccount(
      id: 'whatsapp',
      provider: 'WhatsApp',
      accountLabel: '0812-3456-7890',
      isConnected: true,
    ),
    LinkedAccount(
      id: 'facebook',
      provider: 'Facebook',
      accountLabel: 'Belum ditautkan',
      isConnected: false,
    ),
    LinkedAccount(
      id: 'apple',
      provider: 'Apple ID',
      accountLabel: 'Belum ditautkan',
      isConnected: false,
    ),
  ];

  final List<SavedAddressItem> savedAddresses = [
    const SavedAddressItem(
      id: 'addr1',
      label: 'Kantor SCBD',
      address: 'Jl. Sudirman Kav. 52, Jakarta Selatan 12190',
    ),
    const SavedAddressItem(
      id: 'addr2',
      label: 'Rumah Kemang',
      address: 'Jl. Kemang Selatan VIII No. 12, Jakarta Selatan',
    ),
  ];

  // Cart & active orders
  final List<BookingCartItem> cartItems = [
    BookingCartItem(service: AppMockData.services[2], quantity: 1),
    BookingCartItem(service: AppMockData.services[3], quantity: 1),
    BookingCartItem(service: AppMockData.services[4], quantity: 1),
  ];

  final List<BarberOrder> orders = [
    BarberOrder(
      id: 'ORD-1042',
      title: 'Low Fade + Hair Wash',
      barberName: 'Sekala Barber',
      address: 'Jl. Sudirman Kav. 52, Jakarta Selatan',
      paymentMethod: 'PayPal (2121 ****)',
      schedule: 'Hari Ini · 16:00 WIB',
      totalLabel: 'Rp35.000',
      status: OrderStatus.active,
    ),
  ];

  VoucherItem? appliedVoucher = AppMockData.vouchers.first;
  final Set<String> favoriteBarberIds = {'sekala'};

  // Notifications
  final List<AppNotificationItem> notifications = [
    AppNotificationItem(
      id: 'n1',
      title: 'Your booking has been\naccepted by the barber',
      time: 'Recently',
      type: 'success',
    ),
    AppNotificationItem(
      id: 'n2',
      title: 'Top up Rp100.000 was successful',
      time: '10.00 Am',
      type: 'promo',
    ),
    AppNotificationItem(
      id: 'n3',
      title: 'Your booking has been canceled',
      time: '22 Juny 2021',
      type: 'canceled',
      isRead: true,
    ),
  ];

  // Chat history per thread id
  final Map<String, List<ChatMessage>> chatMessages = {
    'aimar': const [
      ChatMessage(
        isMe: false,
        text: 'Halo kak, ada yang bisa saya bantu untuk sesi cukur hari ini?',
        time: '19:55',
      ),
      ChatMessage(
        isMe: true,
        text: 'Halo kak, apakah slot jam 16:00 masih tersedia?',
        time: '19:58',
      ),
      ChatMessage(
        isMe: false,
        text: 'Your barber is on the way!',
        time: '20:00',
      ),
    ],
    'rusdhi': const [
      ChatMessage(
        isMe: false,
        text: 'See you at 4 PM today.',
        time: '20:00',
      ),
    ],
    'ilham': const [
      ChatMessage(
        isMe: false,
        text: 'Thank you for booking with us!',
        time: '20:00',
      ),
    ],
  };

  int get totalCartCount =>
      cartItems.fold<int>(0, (sum, item) => sum + item.quantity);

  int get subTotal => cartItems.fold<int>(
        0,
        (sum, item) => sum + (item.service.price * item.quantity),
      );

  int get homeVisitFee => cartItems.isEmpty ? 0 : 10000;

  int get discountAmount =>
      cartItems.isEmpty ? 0 : (appliedVoucher?.discountAmount ?? 0);

  int get totalAmount => cartItems.isEmpty
      ? 0
      : (subTotal + homeVisitFee - discountAmount).clamp(0, 99999999);

  bool get hasUnreadNotifications =>
      notifications.any((element) => !element.isRead);

  String formatRp(int amount) {
    final s = amount.toString();
    final buf = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      final revIdx = s.length - i;
      buf.write(s[i]);
      if (revIdx > 1 && revIdx % 3 == 1) {
        buf.write('.');
      }
    }
    return 'Rp$buf';
  }

  void updateProfile({String? name, String? email, String? phone}) {
    if (name != null && name.trim().isNotEmpty) userName = name.trim();
    if (email != null && email.trim().isNotEmpty) userEmail = email.trim();
    if (phone != null && phone.trim().isNotEmpty) userPhone = phone.trim();
    notifyListeners();
  }

  void updateAddress(String newAddress) {
    if (newAddress.trim().isEmpty) return;
    serviceAddress = newAddress.trim();
    notifyListeners();
  }

  void updatePayment(String label, String detail) {
    paymentLabel = label;
    paymentDetail = detail;
    notifyListeners();
  }

  void updateSchedule(String schedule) {
    bookingSchedule = schedule;
    notifyListeners();
  }

  void addService(BarberServiceItem service) {
    final idx = cartItems.indexWhere((e) => e.service.id == service.id);
    if (idx >= 0) {
      cartItems[idx].quantity += 1;
    } else {
      cartItems.add(BookingCartItem(service: service, quantity: 1));
    }
    notifyListeners();
  }

  void changeQuantity(int index, int delta) {
    if (index < 0 || index >= cartItems.length) return;
    final next = cartItems[index].quantity + delta;
    if (next <= 0) {
      cartItems.removeAt(index);
    } else {
      cartItems[index].quantity = next;
    }
    notifyListeners();
  }

  void removeCartItem(int index) {
    if (index < 0 || index >= cartItems.length) return;
    cartItems.removeAt(index);
    notifyListeners();
  }

  void clearCart() {
    cartItems.clear();
    notifyListeners();
  }

  void applyVoucher(VoucherItem? voucher) {
    appliedVoucher = voucher;
    notifyListeners();
  }

  void toggleFavoriteBarber(String barberId) {
    if (favoriteBarberIds.contains(barberId)) {
      favoriteBarberIds.remove(barberId);
    } else {
      favoriteBarberIds.add(barberId);
    }
    notifyListeners();
  }

  void placeOrder() {
    if (cartItems.isEmpty) return;
    final orderTotal = totalAmount;
    final summaryTitle = cartItems
        .map((e) =>
            e.quantity > 1 ? '${e.service.name} x${e.quantity}' : e.service.name)
        .join(', ');
    final newOrder = BarberOrder(
      id: 'ORD-${1043 + orders.length}',
      title: summaryTitle,
      barberName: cartItems.first.service.barberName,
      address: serviceAddress,
      paymentMethod: '$paymentLabel ($paymentDetail)',
      schedule: bookingSchedule,
      totalLabel: formatRp(orderTotal),
      status: OrderStatus.active,
    );
    orders.insert(0, newOrder);
    if (paymentLabel == 'CUKURIN Wallet' && walletBalance >= orderTotal) {
      walletBalance -= orderTotal;
      walletTransactions.insert(
        0,
        WalletTransaction(
          id: 'tx_${DateTime.now().millisecondsSinceEpoch}',
          title: 'Booking ${newOrder.id} · ${newOrder.barberName}',
          subtitle: 'Baru saja',
          amount: orderTotal,
          isCredit: false,
        ),
      );
    }
    notifications.insert(
      0,
      AppNotificationItem(
        id: 'n_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Booking ${newOrder.id} confirmed for ${newOrder.schedule}',
        time: 'Just now',
        type: 'success',
      ),
    );
    cartItems.clear();
    notifyListeners();
  }

  void cancelOrder(String orderId) {
    final idx = orders.indexWhere((o) => o.id == orderId);
    if (idx < 0) return;
    final order = orders[idx];
    order.status = OrderStatus.canceled;
    notifications.insert(
      0,
      AppNotificationItem(
        id: 'n_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Booking ${order.id} has been canceled',
        time: 'Just now',
        type: 'canceled',
      ),
    );
    notifyListeners();
  }

  void topUpWallet(int amount, String via) {
    if (amount <= 0) return;
    walletBalance += amount;
    walletTransactions.insert(
      0,
      WalletTransaction(
        id: 'tx_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Top Up Saldo via $via',
        subtitle: 'Baru saja',
        amount: amount,
        isCredit: true,
      ),
    );
    notifications.insert(
      0,
      AppNotificationItem(
        id: 'n_${DateTime.now().millisecondsSinceEpoch}',
        title: 'Top up ${formatRp(amount)} via $via berhasil',
        time: 'Just now',
        type: 'promo',
      ),
    );
    notifyListeners();
  }

  void toggleLinkedAccount(String id, {String? customHandle}) {
    final idx = linkedAccounts.indexWhere((a) => a.id == id);
    if (idx < 0) return;
    final item = linkedAccounts[idx];
    if (item.isConnected) {
      item.isConnected = false;
      item.accountLabel = 'Belum ditautkan';
    } else {
      item.isConnected = true;
      item.accountLabel = (customHandle != null && customHandle.trim().isNotEmpty)
          ? customHandle.trim()
          : switch (id) {
              'google' => userEmail,
              'whatsapp' => userPhone,
              'facebook' => userName,
              _ => 'Terhubung ke ${item.provider}',
            };
    }
    notifyListeners();
  }

  void setPushNotifications(bool enabled) {
    pushNotificationsEnabled = enabled;
    notifyListeners();
  }

  void setPromoEmails(bool enabled) {
    promoEmailsEnabled = enabled;
    notifyListeners();
  }

  void setBiometricLogin(bool enabled) {
    biometricLoginEnabled = enabled;
    notifyListeners();
  }

  void setAppLanguage(String language) {
    appLanguage = language;
    notifyListeners();
  }

  void addSavedAddress(String label, String address) {
    final cleanLabel = label.trim().isEmpty ? 'Alamat Baru' : label.trim();
    final cleanAddr = address.trim();
    if (cleanAddr.isEmpty) return;
    savedAddresses.insert(
      0,
      SavedAddressItem(
        id: 'addr_${DateTime.now().millisecondsSinceEpoch}',
        label: cleanLabel,
        address: cleanAddr,
      ),
    );
    serviceAddress = cleanAddr;
    notifyListeners();
  }

  void removeSavedAddress(String id) {
    savedAddresses.removeWhere((e) => e.id == id);
    notifyListeners();
  }

  void markAllNotificationsRead() {
    for (final n in notifications) {
      n.isRead = true;
    }
    notifyListeners();
  }

  void sendMessage(String threadId, String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return;
    final list = List<ChatMessage>.from(chatMessages[threadId] ?? []);
    list.add(ChatMessage(isMe: true, text: trimmed, time: 'Now'));
    chatMessages[threadId] = list;
    notifyListeners();
  }
}
