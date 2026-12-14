import 'package:sb_relax_and_travel_seller/shared/models/catalog_item.dart';

export 'package:sb_relax_and_travel_seller/shared/models/catalog_item.dart';

/// Fixed lists the Add / Edit Hotel form picks from.
///
/// Items are stored and sent by [CatalogItem.id]; labels are display only.
// TODO(backend): load these lists from the API once it provides them.
class FacilityCategory {
  const FacilityCategory({required this.name, required this.items});

  final CatalogItem name;
  final List<CatalogItem> items;
}

class HotelFacilityIds {
  const HotelFacilityIds._();

  static const String outdoorPool = 'outdoor_pool';
  static const String privatePool = 'private_pool';
  static const String beachfront = 'beachfront';
  static const String privateBeachArea = 'private_beach_area';
}

class HotelCatalog {
  const HotelCatalog._();

  static const List<FacilityCategory> facilityCategories = <FacilityCategory>[
    FacilityCategory(
      name: CatalogItem('accessibility', 'Accessibility', 'إمكانية الوصول'),
      items: <CatalogItem>[
        CatalogItem(
          'wheelchair_accessible',
          'Wheelchair Accessible',
          'مناسب للكراسي المتحركة',
        ),
        CatalogItem('accessible_rooms', 'Accessible Rooms', 'غرف مجهزة'),
        CatalogItem('elevator', 'Elevator', 'مصعد'),
      ],
    ),
    FacilityCategory(
      name: CatalogItem('business', 'Business', 'الأعمال'),
      items: <CatalogItem>[
        CatalogItem('business_centre', 'Business Centre', 'مركز أعمال'),
        CatalogItem('meeting_rooms', 'Meeting Rooms', 'غرف اجتماعات'),
        CatalogItem('conference_hall', 'Conference Hall', 'قاعة مؤتمرات'),
        CatalogItem('banquet_hall', 'Banquet Hall', 'قاعة احتفالات'),
      ],
    ),
    FacilityCategory(
      name: CatalogItem('entertainment', 'Entertainment', 'الترفيه'),
      items: <CatalogItem>[
        CatalogItem('entertainment', 'Entertainment', 'أنشطة ترفيهية'),
        CatalogItem('live_music', 'Live music', 'موسيقى حية'),
        CatalogItem('tennis_court', 'Tennis Court', 'ملعب تنس'),
        CatalogItem('nightclub', 'Nightclub', 'ملهى ليلي'),
        CatalogItem('games_room', 'Games Room', 'غرفة ألعاب'),
        CatalogItem('golf_course', 'Golf Course', 'ملعب جولف'),
      ],
    ),
    FacilityCategory(
      name: CatalogItem('essentials', 'Essentials', 'الأساسيات'),
      items: <CatalogItem>[
        CatalogItem('free_wifi', 'Free Wi-Fi', 'واي فاي مجاني'),
        CatalogItem('parking', 'Parking', 'موقف سيارات'),
        CatalogItem('room_service', 'Room Service', 'خدمة الغرف'),
        CatalogItem('front_desk_24h', '24-Hour Front Desk', 'استقبال 24 ساعة'),
        CatalogItem('daily_housekeeping', 'Daily housekeeping', 'تنظيف يومي'),
      ],
    ),
    FacilityCategory(
      name: CatalogItem('family', 'Family', 'العائلة'),
      items: <CatalogItem>[
        CatalogItem('kids_club', 'Kids Club', 'نادي أطفال'),
        CatalogItem('children_playground', 'Children Playground', 'ملعب أطفال'),
        CatalogItem('babysitting', 'Babysitting Service', 'رعاية أطفال'),
        CatalogItem('baby_cots', 'Baby Cots', 'أسرّة أطفال'),
      ],
    ),
    FacilityCategory(
      name: CatalogItem('food_drink', 'Food & Drink', 'الطعام والشراب'),
      items: <CatalogItem>[
        CatalogItem('restaurant', 'Restaurant', 'مطعم'),
        CatalogItem('bar', 'Bar', 'بار'),
        CatalogItem('breakfast', 'Breakfast', 'إفطار'),
        CatalogItem('buffet', 'Buffet', 'بوفيه'),
        CatalogItem('cafe', 'Cafe', 'مقهى'),
        CatalogItem(
          'special_diet_menus',
          'Special Diet Menus',
          'قوائم غذائية خاصة',
        ),
      ],
    ),
    FacilityCategory(
      name: CatalogItem('luxury', 'Luxury', 'الفخامة'),
      items: <CatalogItem>[
        CatalogItem('concierge', 'Concierge Service', 'خدمة الكونسيرج'),
        CatalogItem('butler', 'Butler Service', 'خدمة خادم شخصي'),
        CatalogItem(
          'private_check_in_out',
          'Private Check-In and Check-Out',
          'تسجيل دخول وخروج خاص',
        ),
        CatalogItem('helipad', 'Helipad', 'مهبط طائرات مروحية'),
      ],
    ),
    FacilityCategory(
      name: CatalogItem('pets', 'Pets', 'الحيوانات الأليفة'),
      items: <CatalogItem>[
        CatalogItem('pet_friendly', 'Pet friendly', 'يسمح بالحيوانات الأليفة'),
      ],
    ),
    FacilityCategory(
      name: CatalogItem('pools_beach', 'Pools & Beach', 'المسابح والشاطئ'),
      items: <CatalogItem>[
        CatalogItem(HotelFacilityIds.outdoorPool, 'Outdoor Pool', 'مسبح خارجي'),
        CatalogItem('indoor_pool', 'Indoor Pool', 'مسبح داخلي'),
        CatalogItem(HotelFacilityIds.beachfront, 'Beachfront', 'على الشاطئ'),
        CatalogItem('heated_pool', 'Heated pool', 'مسبح مدفأ'),
        CatalogItem(HotelFacilityIds.privatePool, 'Private pool', 'مسبح خاص'),
        CatalogItem('children_pool', 'Children pool', 'مسبح أطفال'),
        CatalogItem(
          HotelFacilityIds.privateBeachArea,
          'Private Beach Area',
          'شاطئ خاص',
        ),
        CatalogItem(
          'water_sports',
          'Water Sports Facilities',
          'مرافق رياضات مائية',
        ),
      ],
    ),
    FacilityCategory(
      name: CatalogItem('rooms', 'Rooms', 'الغرف'),
      items: <CatalogItem>[
        CatalogItem('air_conditioning', 'Air conditioning', 'تكييف هواء'),
        CatalogItem('heating', 'Heating', 'تدفئة'),
        CatalogItem('minibar', 'Minibar', 'ميني بار'),
        CatalogItem('family_rooms', 'Family rooms', 'غرف عائلية'),
        CatalogItem(
          'non_smoking_rooms',
          'Non-Smoking Rooms',
          'غرف لغير المدخنين',
        ),
        CatalogItem('smoking_rooms', 'Smoking Rooms', 'غرف للمدخنين'),
        CatalogItem('soundproof_rooms', 'Soundproof Rooms', 'غرف عازلة للصوت'),
        CatalogItem('private_balcony', 'Private Balcony', 'شرفة خاصة'),
        CatalogItem('kitchenette', 'Kitchenette', 'مطبخ صغير'),
        CatalogItem('in_room_safe', 'In-Room Safe', 'خزنة في الغرفة'),
      ],
    ),
    FacilityCategory(
      name: CatalogItem('safety', 'Safety', 'الأمان'),
      items: <CatalogItem>[
        CatalogItem(
          'safety_front_desk_24h',
          '24-Hour Front Desk',
          'استقبال 24 ساعة',
        ),
        CatalogItem(
          'cctv',
          'CCTV in Common Areas',
          'كاميرات في الأماكن العامة',
        ),
        CatalogItem('smoke_alarms', 'Smoke alarms', 'أجهزة إنذار الدخان'),
      ],
    ),
    FacilityCategory(
      name: CatalogItem(
        'additional_services',
        'Additional services',
        'خدمات إضافية',
      ),
      items: <CatalogItem>[
        CatalogItem('laundry', 'Laundry Service', 'خدمة غسيل الملابس'),
        CatalogItem('luggage_storage', 'Luggage Storage', 'تخزين الأمتعة'),
        CatalogItem('currency_exchange', 'Currency Exchange', 'صرف العملات'),
        CatalogItem('tour_desk', 'Tour Desk', 'مكتب جولات سياحية'),
      ],
    ),
    FacilityCategory(
      name: CatalogItem('sustainability', 'Sustainability', 'الاستدامة'),
      items: <CatalogItem>[
        CatalogItem('solar_power', 'Solar power', 'طاقة شمسية'),
        CatalogItem(
          'sustainability_certified',
          'Sustainability certified',
          'حاصل على شهادة استدامة',
        ),
      ],
    ),
    FacilityCategory(
      name: CatalogItem('transport', 'Transport', 'المواصلات'),
      items: <CatalogItem>[
        CatalogItem('airport_shuttle', 'Airport shuttle', 'نقل من وإلى المطار'),
        CatalogItem('car_rental', 'Car rental', 'تأجير سيارات'),
        CatalogItem('valet_parking', 'Valet parking', 'خدمة صف السيارات'),
        CatalogItem(
          'ev_charging',
          'Electric Vehicle Charging',
          'شحن السيارات الكهربائية',
        ),
      ],
    ),
    FacilityCategory(
      name: CatalogItem('wellness', 'Wellness', 'العافية'),
      items: <CatalogItem>[
        CatalogItem(
          'spa_wellness',
          'Spa and wellness centre',
          'سبا ومركز عافية',
        ),
        CatalogItem('sauna', 'Sauna', 'ساونا'),
        CatalogItem('fitness_centre', 'Fitness Centre', 'مركز لياقة'),
        CatalogItem('steam_room', 'Steam Room', 'غرفة بخار'),
        CatalogItem('massage', 'Massage Services', 'خدمات التدليك'),
        CatalogItem('beauty_salon', 'Beauty Salon', 'صالون تجميل'),
      ],
    ),
  ];

  static const List<CatalogItem> roomTypes = <CatalogItem>[
    CatalogItem('king_bed', '1 King Bed', 'سرير كينج واحد'),
    CatalogItem('single_beds', '2 Single Beds', 'سريران منفصلان'),
    CatalogItem('deluxe_room', 'Deluxe Room', 'غرفة ديلوكس'),
    CatalogItem('executive_suite', 'Executive Suite', 'جناح تنفيذي'),
    CatalogItem('family_suite', 'Family Suite', 'جناح عائلي'),
    CatalogItem('presidential_suite', 'Presidential Suite', 'جناح رئاسي'),
    CatalogItem('studio_apartment', 'Studio Apartment', 'شقة استوديو'),
    CatalogItem('private_villa', 'Private Villa', 'فيلا خاصة'),
  ];

  static final Map<String, CatalogItem> _facilitiesById = <String, CatalogItem>{
    for (final category in facilityCategories)
      for (final item in category.items) item.id: item,
  };

  static CatalogItem? facility(String id) => _facilitiesById[id];

  static CatalogItem? roomType(String id) {
    for (final type in roomTypes) {
      if (type.id == id) return type;
    }
    return null;
  }

  /// Matches a room type sent by name (e.g. "Deluxe Room") to its preset.
  static CatalogItem? roomTypeByName(String name) {
    final key = name.trim().toLowerCase();
    for (final type in roomTypes) {
      if (type.id == key ||
          type.en.toLowerCase() == key ||
          type.ar == name.trim()) {
        return type;
      }
    }
    return null;
  }
}
