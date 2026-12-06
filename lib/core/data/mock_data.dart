/// Domain models & mock data matching the CUKURIN Figma flow.
class BarberProfile {
  const BarberProfile({
    required this.id,
    required this.initials,
    required this.name,
    required this.specialty,
    required this.rating,
    required this.distance,
    required this.distanceKm,
    required this.eta,
    required this.bio,
    required this.imagePath,
    required this.address,
  });

  final String id;
  final String initials;
  final String name;
  final String specialty;
  final String rating;
  final String distance;
  final double distanceKm;
  final String eta;
  final String bio;
  final String imagePath;
  final String address;
}

class BarberServiceItem {
  const BarberServiceItem({
    required this.id,
    required this.name,
    required this.barberName,
    required this.subtitle,
    required this.price,
    required this.priceLabel,
    required this.category,
    required this.imagePath,
  });

  final String id;
  final String name;
  final String barberName;
  final String subtitle;
  final int price;
  final String priceLabel;
  final String category;
  final String imagePath;
}

class VoucherItem {
  const VoucherItem({
    required this.badge,
    required this.leftHighlight,
    required this.leftSub,
    required this.title,
    required this.subtitle,
    required this.code,
    required this.isDark,
    required this.discountAmount,
  });

  final String badge;
  final String leftHighlight;
  final String leftSub;
  final String title;
  final String subtitle;
  final String code;
  final bool isDark;
  final int discountAmount;
}

class BookingCartItem {
  BookingCartItem({
    required this.service,
    this.quantity = 1,
  });

  final BarberServiceItem service;
  int quantity;
}

enum OrderStatus { active, completed, canceled }

class BarberOrder {
  BarberOrder({
    required this.id,
    required this.title,
    required this.barberName,
    required this.address,
    required this.paymentMethod,
    required this.schedule,
    required this.totalLabel,
    this.status = OrderStatus.active,
  });

  final String id;
  final String title;
  final String barberName;
  final String address;
  final String paymentMethod;
  final String schedule;
  final String totalLabel;
  OrderStatus status;
}

class ChatMessage {
  const ChatMessage({required this.isMe, required this.text, required this.time});

  final bool isMe;
  final String text;
  final String time;
}

class ChatThread {
  const ChatThread({
    required this.id,
    required this.initials,
    required this.name,
    required this.barberShop,
    required this.time,
    required this.lastMessage,
    required this.imagePath,
  });

  final String id;
  final String initials;
  final String name;
  final String barberShop;
  final String time;
  final String lastMessage;
  final String imagePath;
}

class AppNotificationItem {
  AppNotificationItem({
    required this.id,
    required this.title,
    required this.time,
    required this.type,
    this.isRead = false,
  });

  final String id;
  final String title;
  final String time;
  final String type; // 'success' | 'promo' | 'canceled'
  bool isRead;
}

class WalletTransaction {
  const WalletTransaction({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.isCredit,
  });

  final String id;
  final String title;
  final String subtitle;
  final int amount;
  final bool isCredit;
}

class LinkedAccount {
  LinkedAccount({
    required this.id,
    required this.provider,
    required this.accountLabel,
    required this.isConnected,
  });

  final String id;
  final String provider;
  String accountLabel;
  bool isConnected;
}

class SavedAddressItem {
  const SavedAddressItem({
    required this.id,
    required this.label,
    required this.address,
  });

  final String id;
  final String label;
  final String address;
}

class AppMockData {
  AppMockData._();

  static const List<BarberProfile> barbers = [
    BarberProfile(
      id: 'rafi',
      initials: 'RC',
      name: 'Rafi Cukur',
      specialty: 'Fade Specialist',
      rating: '4.9',
      distance: '1.2 km',
      distanceKm: 1.2,
      eta: '8 Mins',
      bio:
          'Professional barber with years of experience. Specialist in classic cuts, fades, and beard grooming, ready to visit your home.',
      imagePath: 'assets/images/barber_shop_1.jpg',
      address: 'Jl. Bintaro Utama Sektor 5, Tangerang Selatan',
    ),
    BarberProfile(
      id: 'dimas',
      initials: 'DB',
      name: 'Dimas Barber',
      specialty: 'Classic & Beard',
      rating: '4.8',
      distance: '2.0 km',
      distanceKm: 2.0,
      eta: '12 Mins',
      bio:
          'Experienced stylist specializing in classic scissor cuts, hot towel shaves, and modern beard shaping.',
      imagePath: 'assets/images/barber_shop_2.jpg',
      address: 'Jl. Fatmawati Raya No. 28, Jakarta Selatan',
    ),
    BarberProfile(
      id: 'sekala',
      initials: 'SB',
      name: 'Sekala Barber',
      specialty: 'Royal Cut',
      rating: '4.8',
      distance: '2.8 km',
      distanceKm: 2.8,
      eta: '12 Mins',
      bio:
          'Professional barber with years of experience. Specialist in classic cuts, fades, and beard grooming, ready to visit your home.',
      imagePath: 'assets/images/onboarding_hero.jpg',
      address: 'Jl. Kemang Selatan VIII No. 12, Jakarta Selatan',
    ),
    BarberProfile(
      id: 'royal',
      initials: 'RB',
      name: 'Royal Barber',
      specialty: 'Skin Fade & Lineup',
      rating: '4.9',
      distance: '3.1 km',
      distanceKm: 3.1,
      eta: '8 Mins',
      bio:
          'Precision clippers, sharp lineup, and tailored grooming packages delivered directly to your doorstep.',
      imagePath: 'assets/images/barber_shop_3.jpg',
      address: 'Jl. BSD Boulevard Utara, Tangerang',
    ),
    BarberProfile(
      id: 'gentle',
      initials: 'GB',
      name: 'Gentle Barber',
      specialty: 'Executive Grooming',
      rating: '4.7',
      distance: '8.5 km',
      distanceKm: 8.5,
      eta: '12 Mins',
      bio:
          'Clean, relaxed grooming session with hair wash, scalp massage, and styling finish.',
      imagePath: 'assets/images/barber_shop_1.jpg',
      address: 'Jl. Senopati No. 45, Kebayoran Baru',
    ),
    BarberProfile(
      id: 'classic',
      initials: 'CB',
      name: 'Classic Barber',
      specialty: 'Pompadour & Taper',
      rating: '4.8',
      distance: '11.4 km',
      distanceKm: 11.4,
      eta: '8 Mins',
      bio:
          'Timeless gentleman haircuts paired with soothing beard care and finishing tonic.',
      imagePath: 'assets/images/barber_shop_2.jpg',
      address: 'Jl. Menteng Raya No. 19, Jakarta Pusat',
    ),
  ];

  static const List<BarberServiceItem> services = [
    BarberServiceItem(
      id: 'classic_cut',
      name: 'Classic Haircut',
      barberName: 'Sekala Barber',
      subtitle: 'Home visit · 45 min',
      price: 35000,
      priceLabel: 'Rp35.000',
      category: 'Haircut',
      imagePath: 'assets/images/barber_shop_1.jpg',
    ),
    BarberServiceItem(
      id: 'cut_beard',
      name: 'Haircut + Beard Trim',
      barberName: 'Sekala Barber',
      subtitle: 'Home visit · 60 min',
      price: 55000,
      priceLabel: 'Rp55.000',
      category: 'Beard Trim',
      imagePath: 'assets/images/barber_shop_2.jpg',
    ),
    BarberServiceItem(
      id: 'low_fade',
      name: 'Low Fade',
      barberName: 'Sekala Barber',
      subtitle: 'Home visit · 45 min',
      price: 35000,
      priceLabel: 'Rp35.000',
      category: 'Haircut',
      imagePath: 'assets/images/barber_shop_2.jpg',
    ),
    BarberServiceItem(
      id: 'hair_wash',
      name: 'Hair Wash',
      barberName: 'Sekala Barber',
      subtitle: 'Studio / Home · 20 min',
      price: 10000,
      priceLabel: 'Rp10.000',
      category: 'Hair Spa',
      imagePath: 'assets/images/barber_shop_3.jpg',
    ),
    BarberServiceItem(
      id: 'hair_color',
      name: 'Hair Color',
      barberName: 'Sekala Barber',
      subtitle: 'Home visit · 45 min',
      price: 25000,
      priceLabel: 'Rp25.000',
      category: 'Hair Color',
      imagePath: 'assets/images/onboarding_hero.jpg',
    ),
    BarberServiceItem(
      id: 'hot_shave',
      name: 'Hot Towel Shave',
      barberName: 'Dimas Barber',
      subtitle: 'Home visit · 30 min',
      price: 25000,
      priceLabel: 'Rp25.000',
      category: 'Shave',
      imagePath: 'assets/images/barber_shop_3.jpg',
    ),
  ];

  static const List<VoucherItem> vouchers = [
    VoucherItem(
      badge: '30% OFF',
      leftHighlight: '30%',
      leftSub: 'OFF',
      title: 'FIRST CUT ROYAL',
      subtitle: 'Use code at instant booking checkout',
      code: 'CODE: COOLWATER',
      isDark: true,
      discountAmount: 20000,
    ),
    VoucherItem(
      badge: 'FREE',
      leftHighlight: 'FREE',
      leftSub: 'BEARD TRIM',
      title: 'BEARD TRIM ON US',
      subtitle: 'Free with any haircut booking',
      code: 'CODE: BEARDFREE',
      isDark: false,
      discountAmount: 15000,
    ),
    VoucherItem(
      badge: 'Rp15K OFF',
      leftHighlight: 'Rp15K',
      leftSub: 'OFF',
      title: 'HOME VISIT FEE OFF',
      subtitle: 'Min. booking Rp50.000 · This week',
      code: 'CODE: HOMEVISIT',
      isDark: true,
      discountAmount: 15000,
    ),
    VoucherItem(
      badge: '2X POINTS',
      leftHighlight: '2X',
      leftSub: 'POINTS',
      title: 'DOUBLE POINTS',
      subtitle: 'Loyalty points on weekends',
      code: 'CODE: POINTX2',
      isDark: false,
      discountAmount: 10000,
    ),
  ];

  static const List<ChatThread> chats = [
    ChatThread(
      id: 'aimar',
      initials: 'MA',
      name: 'Mr Aimar',
      barberShop: 'Sekala Barber',
      time: '20:00',
      lastMessage: 'Your barber is on the way!',
      imagePath: 'assets/images/barber_shop_1.jpg',
    ),
    ChatThread(
      id: 'rusdhi',
      initials: 'RH',
      name: 'Rusdhi Hilman',
      barberShop: 'Gentle Barber',
      time: '20:00',
      lastMessage: 'See you at 4 PM today.',
      imagePath: 'assets/images/barber_shop_2.jpg',
    ),
    ChatThread(
      id: 'ilham',
      initials: 'IJ',
      name: 'Ilham Joseph',
      barberShop: 'Classic Barber',
      time: '20:00',
      lastMessage: 'Thank you for booking with us!',
      imagePath: 'assets/images/barber_shop_3.jpg',
    ),
  ];
}
