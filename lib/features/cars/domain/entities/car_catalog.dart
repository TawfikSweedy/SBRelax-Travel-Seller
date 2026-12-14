import 'package:sb_relax_and_travel_seller/shared/models/catalog_item.dart';

export 'package:sb_relax_and_travel_seller/shared/models/catalog_item.dart';

/// A car make and the models the form offers for it.
class CarBrand {
  const CarBrand({required this.item, required this.models});

  final CatalogItem item;
  final List<CatalogItem> models;

  String get id => item.id;
}

/// Fixed lists the Add / Edit Car form picks from.
///
/// Items are stored and sent by [CatalogItem.id]; labels are display only.
// TODO(backend): load brands, models and the other lists from the API.
abstract final class CarCatalog {
  static const List<CarBrand> brands = <CarBrand>[
    CarBrand(
      item: CatalogItem('toyota', 'Toyota', 'تويوتا'),
      models: <CatalogItem>[
        CatalogItem('land_cruiser', 'Land Cruiser', 'لاند كروزر'),
        CatalogItem('prado', 'Prado', 'برادو'),
        CatalogItem('camry', 'Camry', 'كامري'),
        CatalogItem('corolla', 'Corolla', 'كورولا'),
        CatalogItem('rav4', 'RAV4', 'راف فور'),
        CatalogItem('hilux', 'Hilux', 'هايلكس'),
      ],
    ),
    CarBrand(
      item: CatalogItem('hyundai', 'Hyundai', 'هيونداي'),
      models: <CatalogItem>[
        CatalogItem('elantra', 'Elantra', 'إلنترا'),
        CatalogItem('tucson', 'Tucson', 'توسان'),
        CatalogItem('sonata', 'Sonata', 'سوناتا'),
        CatalogItem('accent', 'Accent', 'أكسنت'),
        CatalogItem('santa_fe', 'Santa Fe', 'سانتا في'),
      ],
    ),
    CarBrand(
      item: CatalogItem('kia', 'Kia', 'كيا'),
      models: <CatalogItem>[
        CatalogItem('sportage', 'Sportage', 'سبورتاج'),
        CatalogItem('sorento', 'Sorento', 'سورينتو'),
        CatalogItem('cerato', 'Cerato', 'سيراتو'),
        CatalogItem('picanto', 'Picanto', 'بيكانتو'),
        CatalogItem('carnival', 'Carnival', 'كرنفال'),
      ],
    ),
    CarBrand(
      item: CatalogItem('mercedes', 'Mercedes-Benz', 'مرسيدس بنز'),
      models: <CatalogItem>[
        CatalogItem('c200', 'C200', 'C200'),
        CatalogItem('e300', 'E300', 'E300'),
        CatalogItem('s500', 'S500', 'S500'),
        CatalogItem('gle', 'GLE', 'GLE'),
        CatalogItem('g63', 'G63 AMG', 'G63 AMG'),
        CatalogItem('v_class', 'V-Class', 'V-Class'),
      ],
    ),
    CarBrand(
      item: CatalogItem('bmw', 'BMW', 'بي إم دبليو'),
      models: <CatalogItem>[
        CatalogItem('3_series', '3 Series', 'الفئة الثالثة'),
        CatalogItem('5_series', '5 Series', 'الفئة الخامسة'),
        CatalogItem('7_series', '7 Series', 'الفئة السابعة'),
        CatalogItem('x5', 'X5', 'X5'),
        CatalogItem('x7', 'X7', 'X7'),
      ],
    ),
    CarBrand(
      item: CatalogItem('nissan', 'Nissan', 'نيسان'),
      models: <CatalogItem>[
        CatalogItem('patrol', 'Patrol', 'باترول'),
        CatalogItem('altima', 'Altima', 'ألتيما'),
        CatalogItem('sunny', 'Sunny', 'صني'),
        CatalogItem('x_trail', 'X-Trail', 'إكس تريل'),
      ],
    ),
    CarBrand(
      item: CatalogItem('lexus', 'Lexus', 'لكزس'),
      models: <CatalogItem>[
        CatalogItem('lx600', 'LX 600', 'LX 600'),
        CatalogItem('es350', 'ES 350', 'ES 350'),
        CatalogItem('rx350', 'RX 350', 'RX 350'),
      ],
    ),
    CarBrand(
      item: CatalogItem('chevrolet', 'Chevrolet', 'شيفروليه'),
      models: <CatalogItem>[
        CatalogItem('tahoe', 'Tahoe', 'تاهو'),
        CatalogItem('suburban', 'Suburban', 'سوبربان'),
        CatalogItem('malibu', 'Malibu', 'ماليبو'),
      ],
    ),
    CarBrand(
      item: CatalogItem('ford', 'Ford', 'فورد'),
      models: <CatalogItem>[
        CatalogItem('explorer', 'Explorer', 'إكسبلورر'),
        CatalogItem('expedition', 'Expedition', 'إكسبديشن'),
        CatalogItem('mustang', 'Mustang', 'موستانج'),
      ],
    ),
    CarBrand(
      item: CatalogItem('land_rover', 'Land Rover', 'لاند روفر'),
      models: <CatalogItem>[
        CatalogItem('range_rover', 'Range Rover', 'رينج روفر'),
        CatalogItem('defender', 'Defender', 'ديفندر'),
        CatalogItem('discovery', 'Discovery', 'ديسكفري'),
      ],
    ),
  ];

  /// Newest first: next year down to [oldestYear].
  static List<int> years({DateTime? now}) {
    final latest = (now ?? DateTime.now()).year + 1;
    return <int>[for (var y = latest; y >= oldestYear; y--) y];
  }

  static const int oldestYear = 2005;

  static const List<CatalogItem> categories = <CatalogItem>[
    CatalogItem('suv', 'SUV / 4X4', 'دفع رباعي / SUV'),
    CatalogItem('luxury', 'Luxury / VIP', 'فاخرة / VIP'),
    CatalogItem('economy', 'Economy', 'اقتصادية'),
    CatalogItem('van', 'Van / Family', 'فان / عائلية'),
    CatalogItem('sedan', 'Sedan', 'سيدان'),
  ];

  static const List<int> doorOptions = <int>[2, 3, 4, 5, 6];
  static const List<int> seatOptions = <int>[2, 3, 4, 5, 6, 7, 8, 9];

  static const List<CatalogItem> features = <CatalogItem>[
    CatalogItem('gps', 'GPS Navigation', 'ملاحة GPS'),
    CatalogItem('bluetooth', 'Bluetooth', 'بلوتوث'),
    CatalogItem('sunroof', 'Panoramic Sunroof', 'فتحة سقف بانورامية'),
    CatalogItem('dual_ac', 'Dual-Zone Air Conditioning', 'تكييف ثنائي المناطق'),
    CatalogItem('leather_seats', 'Premium Leather Seats', 'مقاعد جلد فاخرة'),
    CatalogItem(
      'carplay',
      'Apple CarPlay & Android Auto',
      'Apple CarPlay و Android Auto',
    ),
    CatalogItem(
      'adaptive_cruise',
      'Adaptive Cruise Control',
      'مثبت سرعة تكيفي',
    ),
    CatalogItem('camera_360', '360° Surround Camera', 'كاميرا محيطية 360°'),
    CatalogItem(
      'rear_camera',
      'Rear Camera & Parking Sensors',
      'كاميرا خلفية وحساسات ركن',
    ),
    CatalogItem(
      'heated_seats',
      'Heated & Ventilated Seats',
      'مقاعد مدفأة ومهواة',
    ),
    CatalogItem(
      'wireless_charger',
      'Wireless Phone Charger',
      'شاحن هاتف لاسلكي',
    ),
    CatalogItem(
      'keyless',
      'Keyless Entry & Push Start',
      'دخول بدون مفتاح وتشغيل بزر',
    ),
    CatalogItem('child_seat', 'Certified Child Seat', 'مقعد أطفال معتمد'),
    CatalogItem(
      'tinted_windows',
      'Tinted Privacy Windows',
      'زجاج معتم للخصوصية',
    ),
    CatalogItem('premium_sound', 'Premium Sound System', 'نظام صوت فاخر'),
    CatalogItem('blind_spot', 'Blind Spot Monitoring', 'مراقبة النقطة العمياء'),
  ];

  static const List<CatalogItem> refundMethods = <CatalogItem>[
    CatalogItem(
      'original_payment',
      'Original payment method',
      'نفس وسيلة الدفع',
    ),
    CatalogItem('bank_transfer', 'Bank transfer', 'تحويل بنكي'),
    CatalogItem('cash', 'Cash on return', 'نقداً عند الإرجاع'),
  ];

  static const List<CatalogItem> refundTimelines = <CatalogItem>[
    CatalogItem('on_return', 'On vehicle return', 'عند إرجاع السيارة'),
    CatalogItem('within_7_days', 'Within 7 days', 'خلال 7 أيام'),
    CatalogItem('within_14_days', 'Within 14 days', 'خلال 14 يوماً'),
    CatalogItem('within_30_days', 'Within 30 days', 'خلال 30 يوماً'),
  ];

  static const List<CatalogItem> pickupOptions = <CatalogItem>[
    CatalogItem(CarPickupIds.airport, 'Airport pick-up', 'الاستلام من المطار'),
    CatalogItem(
      CarPickupIds.branch,
      'Agency branch pick-up',
      'الاستلام من فرع الوكالة',
    ),
    CatalogItem(
      CarPickupIds.delivery,
      'Delivery to customer Hotel / Home',
      'التوصيل لفندق / منزل العميل',
    ),
  ];

  static const List<CatalogItem> deliveryFeeTypes = <CatalogItem>[
    CatalogItem('free', 'Free Delivery', 'توصيل مجاني'),
    CatalogItem('fixed', 'Fixed delivery fee', 'رسوم توصيل ثابتة'),
    CatalogItem('by_distance', 'Charged by distance', 'حسب المسافة'),
  ];

  static const List<CatalogItem> insuranceTypes = <CatalogItem>[
    CatalogItem('comprehensive', 'Comprehensive', 'تأمين شامل'),
    CatalogItem('third_party', 'Third party', 'تأمين ضد الغير'),
    CatalogItem(
      'third_party_fire_theft',
      'Third party, fire & theft',
      'ضد الغير والحريق والسرقة',
    ),
  ];

  static CarBrand? brand(String? id) {
    for (final brand in brands) {
      if (brand.id == id) return brand;
    }
    return null;
  }

  static CatalogItem? model(String? brandId, String? modelId) =>
      CatalogItem.byId(
        brand(brandId)?.models ?? const <CatalogItem>[],
        modelId,
      );
}

abstract final class CarPickupIds {
  static const String airport = 'airport';
  static const String branch = 'branch';
  static const String delivery = 'delivery';
}
