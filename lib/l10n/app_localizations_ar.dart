// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'Sb Relax And Travel Seller';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get errorTitle => 'حدث خطأ ما';

  @override
  String get requiredField => 'هذا الحقل مطلوب';

  @override
  String get searchPlaceholder => 'بحث...';

  @override
  String get loadFailed => 'فشل تحميل البيانات';

  @override
  String get unknown => 'غير معروف';

  @override
  String get notAvailable => 'غير متاح';

  @override
  String get submit => 'إرسال';

  @override
  String get routeErrorMessage => 'تعذر فتح هذه الصفحة.';

  @override
  String get tabHome => 'الرئيسية';

  @override
  String get tabOrders => 'الطلبات';

  @override
  String get tabMore => 'المزيد';

  @override
  String get languageTitle => 'اللغة';

  @override
  String get languageEnglish => 'الإنجليزية';

  @override
  String get languageArabic => 'العربية';

  @override
  String get signInTitle => 'تسجيل الدخول';

  @override
  String get signInAgentSubtitle =>
      'مرحباً بعودتك! سجّل الدخول لإدارة فنادقك وسياراتك وطلباتك.';

  @override
  String get signInManagerSubtitle =>
      'مرحباً بعودتك! سجّل الدخول لإدارة شركتك والوكلاء.';

  @override
  String get roleAgent => 'وكيل';

  @override
  String get roleManager => 'مدير';

  @override
  String get emailAddressLabel => 'البريد الإلكتروني';

  @override
  String get emailHint => 'name@domain.com';

  @override
  String get passwordLabel => 'كلمة المرور';

  @override
  String get passwordHint => 'أدخل كلمة المرور';

  @override
  String get forgotPasswordLink => 'نسيت كلمة المرور؟';

  @override
  String get signInButton => 'تسجيل الدخول';

  @override
  String get dontHaveAccount => 'ليس لديك حساب؟';

  @override
  String get registerLink => 'تسجيل جديد';

  @override
  String get createAccountTitle => 'إنشاء حساب';

  @override
  String get createAccountSubtitle =>
      'سجّل كوكيل في SB Relax لإدراج فنادقك وسياراتك.';

  @override
  String get agentAccountBadge => 'حساب وكيل';

  @override
  String get firstNameLabel => 'الاسم الأول';

  @override
  String get firstNameHint => 'الاسم الأول';

  @override
  String get lastNameLabel => 'اسم العائلة';

  @override
  String get lastNameHint => 'اسم العائلة';

  @override
  String get companyNameLabel => 'اسم الشركة';

  @override
  String get companyNameHint => 'اسم الشركة';

  @override
  String get phoneNumberLabel => 'رقم الهاتف';

  @override
  String get phoneNumberHint => 'رقم الهاتف';

  @override
  String get confirmPasswordLabel => 'تأكيد كلمة المرور';

  @override
  String get confirmPasswordHint => 'أعد إدخال كلمة المرور';

  @override
  String get createAccountButton => 'إنشاء حساب';

  @override
  String get alreadyHaveAccount => 'لديك حساب بالفعل؟';

  @override
  String get loginLink => 'تسجيل الدخول';

  @override
  String get verifyEmailAppBarTitle => 'تأكيد البريد الإلكتروني';

  @override
  String get verifyYourEmailTitle => 'تأكيد بريدك الإلكتروني';

  @override
  String verifyEmailSubtitle(String email) {
    return 'أدخل رمز التحقق المكون من 4 أرقام المرسل إلى $email';
  }

  @override
  String get verifyButton => 'تحقق';

  @override
  String get didntReceiveCode => 'لم تستلم الرمز؟';

  @override
  String get resendCodeLink => 'إعادة إرسال الرمز';

  @override
  String resendAvailableIn(String time) {
    return 'إعادة الإرسال متاحة خلال $time';
  }

  @override
  String get invalidVerificationCode =>
      'رمز غير صحيح. يرجى التحقق والمحاولة مرة أخرى.';

  @override
  String get otpResentSuccess => 'تمت إعادة إرسال رمز التحقق.';

  @override
  String get forgotPasswordAppBarTitle => 'نسيت كلمة المرور';

  @override
  String get resetYourPasswordTitle => 'إعادة تعيين كلمة المرور';

  @override
  String get forgotPasswordSubtitle =>
      'أدخل البريد الإلكتروني المرتبط بحسابك وسنرسل لك رمزاً مكوناً من 4 أرقام.';

  @override
  String get sendCodeButton => 'إرسال الرمز';

  @override
  String get backToSignIn => 'العودة لتسجيل الدخول';

  @override
  String get verifyCodeAppBarTitle => 'تأكيد الرمز';

  @override
  String get checkYourEmailTitle => 'تحقق من بريدك الإلكتروني';

  @override
  String get newPasswordAppBarTitle => 'كلمة مرور جديدة';

  @override
  String get createNewPasswordTitle => 'إنشاء كلمة مرور جديدة';

  @override
  String get newPasswordLabel => 'كلمة المرور الجديدة';

  @override
  String get newPasswordHint => 'أدخل كلمة المرور الجديدة';

  @override
  String get confirmNewPasswordHint => 'أعد إدخال كلمة المرور الجديدة';

  @override
  String get updatePasswordButton => 'تحديث كلمة المرور';

  @override
  String get passwordUpdatedTitle => 'تم تحديث كلمة المرور';

  @override
  String get passwordUpdatedSubtitle =>
      'تم تغيير كلمة المرور بنجاح. سجّل الدخول بكلمة المرور الجديدة.';

  @override
  String get invalidEmailError => 'يرجى إدخال بريد إلكتروني صحيح.';

  @override
  String get passwordTooShortError =>
      'يجب أن تكون كلمة المرور 6 أحرف على الأقل.';

  @override
  String get passwordsDoNotMatchError => 'كلمتا المرور غير متطابقتين.';

  @override
  String get tabHotels => 'الفنادق';

  @override
  String get tabCars => 'السيارات';

  @override
  String get tabRequests => 'الطلبات';

  @override
  String get signOutButton => 'تسجيل الخروج';

  @override
  String get brandNameUpper => 'SB RELAX';

  @override
  String get agentWorkspaceLabel => 'مساحة عمل الوكيل';

  @override
  String get liveAgentSystem => 'نظام الوكيل المباشر';

  @override
  String get verifiedPartnerAccount => 'حساب شريك موثق';

  @override
  String welcomeBackName(String name) {
    return 'مرحباً بعودتك، $name';
  }

  @override
  String get homeHeroSubtitle =>
      'نظرة عامة فورية على فنادقك وسياراتك وحجوزاتك وقرارات الموافقة عبر شبكة SB Relax.';

  @override
  String get addHotelButton => 'إضافة فندق';

  @override
  String get addCarButton => 'إضافة سيارة';

  @override
  String get carRentalActivityLabel => 'نشاط تأجير السيارات';

  @override
  String get fleetSummaryTitle => 'ملخص الأسطول وطلبات التأجير';

  @override
  String get fleetSummarySubtitle =>
      'يتم احتساب كل رقم من مركبات حسابك وطلبات العملاء الفعلية فقط.';

  @override
  String get manageCarRequestsButton => 'إدارة طلبات السيارات';

  @override
  String get totalVehiclesMini => 'إجمالي المركبات';

  @override
  String get approvedVehiclesMini => 'المركبات المعتمدة';

  @override
  String get rentalRequestsMini => 'طلبات التأجير';

  @override
  String get needReviewMini => 'تحتاج مراجعة';

  @override
  String get confirmedCompletedMini => 'مؤكدة / مكتملة';

  @override
  String get confirmedValueMini => 'قيمة الطلبات المؤكدة';

  @override
  String get statTotalVehicles => 'إجمالي المركبات';

  @override
  String get statApprovedVehicles => 'المركبات المعتمدة';

  @override
  String get statTotalHotels => 'إجمالي الفنادق';

  @override
  String get statApprovedStays => 'الإقامات المعتمدة';

  @override
  String get statUnderReview => 'قيد المراجعة';

  @override
  String get statCustomerViews => 'مشاهدات العملاء';

  @override
  String get statGuestReviews => 'تقييمات الضيوف';

  @override
  String get statArchived => 'المؤرشفة';

  @override
  String get agentProfileVerificationTitle => 'ملف الوكيل والتحقق';

  @override
  String get statusActive => 'نشط';

  @override
  String get statusInactive => 'غير نشط';

  @override
  String get fullNameLabel => 'الاسم الكامل';

  @override
  String get memberSinceLabel => 'عضو منذ';

  @override
  String get portfolioReadinessTitle => 'جاهزية المحفظة';

  @override
  String get portfolioReadinessSubtitle =>
      'نسبة الإقامات المقدمة المعتمدة والظاهرة للعملاء حالياً.';

  @override
  String get liveStaysLabel => 'إقامات منشورة';

  @override
  String get pendingLabel => 'قيد الانتظار';

  @override
  String get totalLabel => 'الإجمالي';

  @override
  String get goToManageHotelsButton => 'الانتقال لإدارة الفنادق';

  @override
  String get recentHotelListingsTitle => 'أحدث قوائم الفنادق';

  @override
  String get recentHotelListingsSubtitle =>
      'أحدث الإقامات المقدمة أو المحدثة من حسابك.';

  @override
  String get viewAllStays => 'عرض كل الإقامات';

  @override
  String get noRecentListings => 'لا توجد قوائم فنادق حديثة بعد.';

  @override
  String get statusApproved => 'معتمد';

  @override
  String get statusUnderReview => 'قيد المراجعة';

  @override
  String get statusRejected => 'مرفوض';

  @override
  String get administrationNotePrefix => 'ملاحظة الإدارة:';

  @override
  String get manageHotelsTitle => 'إدارة الفنادق';

  @override
  String get hotelsPortfolioTab => 'إدارة محفظة الفنادق';

  @override
  String get hotelsInventoryTab => 'مخزون الغرف المباشر';

  @override
  String get liveSyncTag => 'مزامنة مباشرة';

  @override
  String get hotelsPortfolioSubtitle =>
      'تحكم كامل في سجلات فنادقك وصورها ومرافقها وأسعارها وحالة الموافقة المباشرة.';

  @override
  String get addNewHotelButton => 'إضافة فندق جديد';

  @override
  String get hotelsSearchHint => 'ابحث بالاسم أو المدينة أو الرقم المرجعي...';

  @override
  String get filterAll => 'الكل';

  @override
  String get statusSubmitted => 'مُرسَل';

  @override
  String get statusArchived => 'مؤرشف';

  @override
  String get editButton => 'تعديل';

  @override
  String get viewDetailsButton => 'عرض التفاصيل';

  @override
  String get restoreButton => 'استعادة';

  @override
  String priceUsd(String price) {
    return '$price دولار';
  }

  @override
  String get noHotelsTitle => 'لا توجد فنادق بعد';

  @override
  String get noHotelsMessage =>
      'أضف فندقك الأول وسيظهر هنا بعد إرساله للمراجعة.';

  @override
  String get noMatchingHotelsTitle => 'لا توجد فنادق مطابقة';

  @override
  String get noMatchingHotelsMessage => 'جرّب كلمة بحث أو فلتر حالة مختلفاً.';

  @override
  String get roomInventoryManagerTitle => 'مدير مخزون الغرف';

  @override
  String get roomInventoryManagerSubtitle =>
      'حدّث أعداد الغرف المتاحة في فنادقك دون الحاجة لإعادة المراجعة';

  @override
  String inventoryHotelsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فندق',
      few: '$count فنادق',
      two: 'فندقان',
      one: 'فندق واحد',
    );
    return '$_temp0';
  }

  @override
  String inventoryTotalRoomsCount(int count) {
    return 'إجمالي الغرف: $count';
  }

  @override
  String get inventoryInfoNote =>
      'يتحقق النظام من أعلى عدد غرف محجوزة في كل ليلة قادمة ويمنع تقليل المخزون إلى ما دونه. إعادة توزيع الغرف مع بقاء إجمالي الفندق كما هو تُطبَّق فوراً، أما تغيير إجمالي الفندق فيتطلب مراجعة الإدارة.';

  @override
  String get liveBadge => 'مباشر';

  @override
  String bookedTonight(int count) {
    return 'محجوز الليلة: $count';
  }

  @override
  String roomsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count غرفة',
      few: '$count غرف',
      two: 'غرفتان',
      one: 'غرفة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get totalRoomsLabel => 'إجمالي الغرف';

  @override
  String get saveInventoryButton => 'حفظ المخزون';

  @override
  String get noInventoryTitle => 'لا يوجد مخزون غرف بعد';

  @override
  String get noInventoryMessage =>
      'ستظهر أنواع الغرف الخاصة بفنادقك هنا بمجرد إضافتها.';

  @override
  String get inventorySavedMessage => 'تم حفظ مخزون الغرف.';

  @override
  String get hotelRestoredMessage => 'تمت استعادة الفندق وإرساله للمراجعة.';

  @override
  String get hotelDeletedMessage => 'تم حذف الفندق.';

  @override
  String get comingSoonMessage => 'قريباً.';

  @override
  String get detailsTitle => 'التفاصيل';

  @override
  String get deleteHotelButton => 'حذف الفندق';

  @override
  String get perNightSuffix => ' / ليلة';

  @override
  String get viewReviewsLink => 'عرض';

  @override
  String get popularFacilitiesTitle => 'أبرز المرافق';

  @override
  String get locationTitle => 'الموقع';

  @override
  String get descriptionTitle => 'الوصف';

  @override
  String get seeMore => 'عرض المزيد';

  @override
  String get seeLess => 'عرض أقل';

  @override
  String get editListingButton => 'تعديل الإعلان';

  @override
  String get galleryMoreLabel => 'المزيد';

  @override
  String get removeHotelTitle => 'حذف الفندق';

  @override
  String get removeHotelMessage =>
      'هل أنت متأكد من حذف هذا الفندق؟ لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get cancelButton => 'إلغاء';

  @override
  String get confirmButton => 'تأكيد';

  @override
  String get manageVehiclesTitle => 'إدارة المركبات';

  @override
  String get fleetManagementLabel => 'إدارة الأسطول';

  @override
  String get myVehiclesTitle => 'مركباتي';

  @override
  String get myVehiclesSubtitle =>
      'كل مركبة أضفتها وحالة الموافقة الحالية عليها.';

  @override
  String get addVehicleButton => 'إضافة مركبة';

  @override
  String get statTotal => 'الإجمالي';

  @override
  String get statPending => 'قيد الانتظار';

  @override
  String get filterAllStatuses => 'كل الحالات';

  @override
  String get carsSearchHint => 'ابحث بالموديل أو المدينة أو الرقم المرجعي...';

  @override
  String vehiclesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مركبة',
      many: '$count مركبة',
      few: '$count مركبات',
      two: 'مركبتان',
      one: 'مركبة واحدة',
      zero: 'لا توجد مركبات',
    );
    return '$_temp0';
  }

  @override
  String get noVehiclesTitle => 'لم يتم العثور على مركبات';

  @override
  String get noVehiclesMessage => 'أضف أول مركبة لك أو غيّر عوامل التصفية.';

  @override
  String seatsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مقعد',
      many: '$count مقعدًا',
      few: '$count مقاعد',
      two: 'مقعدان',
      one: 'مقعد واحد',
    );
    return '$_temp0';
  }

  @override
  String get transmissionAutomatic => 'أوتوماتيك';

  @override
  String get transmissionManual => 'يدوي';

  @override
  String get fuelPetrol => 'بنزين';

  @override
  String get fuelDiesel => 'ديزل';

  @override
  String get fuelHybrid => 'هجين';

  @override
  String get fuelElectric => 'كهرباء';

  @override
  String get perDaySuffix => ' / يوم';

  @override
  String get supplierInfoTitle => 'بيانات المورد';

  @override
  String get deleteCarButton => 'حذف السيارة';

  @override
  String get removeCarTitle => 'حذف السيارة';

  @override
  String get removeCarMessage =>
      'هل أنت متأكد من حذف هذه السيارة؟ لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get carDeletedMessage => 'تم حذف السيارة.';

  @override
  String get carRestoredMessage => 'تمت استعادة السيارة وإرسالها للمراجعة.';

  @override
  String get airConditioningFeature => 'تكييف هواء';

  @override
  String checkedBagsFeature(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حقيبة',
      many: '$count حقيبة',
      few: '$count حقائب',
      two: 'حقيبتان',
      one: 'حقيبة واحدة',
    );
    return '$_temp0';
  }

  @override
  String mileagePerRentalFeature(int km) {
    return '$km كم لكل إيجار';
  }

  @override
  String get unlimitedMileageFeature => 'عدد كيلومترات غير محدود';

  @override
  String get filterVehiclesTitle => 'تصفية المركبات';

  @override
  String get transmissionLabel => 'ناقل الحركة';

  @override
  String get fuelTypeLabel => 'نوع الوقود';

  @override
  String get filterAny => 'الكل';

  @override
  String get resetFiltersButton => 'إعادة ضبط';

  @override
  String get applyFiltersButton => 'تطبيق';

  @override
  String get addHotelTitle => 'إضافة فندق';

  @override
  String get editHotelTitle => 'تعديل الفندق';

  @override
  String get stepBasicInfo => 'البيانات الأساسية';

  @override
  String get stepHotelDetails => 'تفاصيل الفندق';

  @override
  String get stepRoomDetails => 'تفاصيل الغرف';

  @override
  String get stepHotelPhotos => 'صور الفندق';

  @override
  String get verifiedPartnerTitle => 'حساب شريك موثّق';

  @override
  String get hotelNameLabel => 'اسم الفندق';

  @override
  String get hotelNameHint => 'أدخل اسم الفندق';

  @override
  String get hotelDescriptionHint => 'وصف الفندق...';

  @override
  String get dailyPriceLabel => 'السعر اليومي';

  @override
  String get priceHint => '00.00';

  @override
  String get mapLocationLabel => 'حدد موقعك على الخريطة';

  @override
  String get setLocationHint => 'اضغط على الخريطة لتحديد موقع الفندق';

  @override
  String get hotelLocationTitle => 'موقع الفندق';

  @override
  String get cityLabel => 'المدينة';

  @override
  String get cityHint => 'مثال: عمّان';

  @override
  String get countryLabel => 'الدولة';

  @override
  String get countryHint => 'مثال: الأردن';

  @override
  String get fullAddressLabel => 'العنوان بالكامل';

  @override
  String get fullAddressHint => 'الشارع، المنطقة، المبنى...';

  @override
  String get saveButton => 'حفظ';

  @override
  String get hotelInfoTitle => 'أدخل بيانات الفندق';

  @override
  String get poolLabel => 'المسبح';

  @override
  String get poolPrivate => 'خاص';

  @override
  String get poolOutdoor => 'خارجي';

  @override
  String get beachfrontLabel => 'على الشاطئ';

  @override
  String get privateBeachLabel => 'شاطئ خاص';

  @override
  String get yesLabel => 'نعم';

  @override
  String get noLabel => 'لا';

  @override
  String get facilitiesServicesTitle => 'مرافق وخدمات الفندق';

  @override
  String get totalRoomsCapacityLabel => 'إجمالي غرف الفندق / السعة';

  @override
  String get quickPresetsLabel => 'اختيارات سريعة:';

  @override
  String get roomDetailsLabel => 'تفاصيل الغرف';

  @override
  String get roomsOfTypeLabel => 'غرف من هذا النوع';

  @override
  String get maxGuestsLabel => 'أقصى عدد ضيوف';

  @override
  String guestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ضيف',
      many: '$count ضيفًا',
      few: '$count ضيوف',
      two: 'ضيفان',
      one: 'ضيف واحد',
    );
    return '$_temp0';
  }

  @override
  String get chooseRoomTypeHint =>
      'اختر أنواع الغرف المتاحة في فندقك من الاختيارات بالأعلى.';

  @override
  String get uploadPhotosTitle => 'رفع صور الفندق';

  @override
  String get attachPhotosLabel => 'أرفق صورًا واضحة وعالية الجودة لفندقك';

  @override
  String selectPhotosHint(int count) {
    return 'اختر $count صور على الأقل';
  }

  @override
  String photosSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تم اختيار $count صورة',
      many: 'تم اختيار $count صورة',
      few: 'تم اختيار $count صور',
      two: 'تم اختيار صورتين',
      one: 'تم اختيار صورة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get backButton => 'رجوع';

  @override
  String get nextButton => 'التالي';

  @override
  String get submitButton => 'إرسال';

  @override
  String get hotelUnderReviewTitle => 'فندقك قيد المراجعة';

  @override
  String get hotelUnderReviewMessage =>
      'شكرًا لك! تم إرسال فندقك بنجاح. سيتواصل معك فريقنا المختص خلال 24-48 ساعة بالخطوات التالية.';

  @override
  String get hotelChangesSentTitle => 'تم إرسال التعديلات للمراجعة';

  @override
  String get hotelChangesSentMessage =>
      'شكرًا لك! تم إرسال تعديلاتك. سيراجعها فريقنا المختص خلال 24-48 ساعة.';

  @override
  String get closeButton => 'إغلاق';

  @override
  String get submitAnotherButton => 'إضافة فندق آخر';

  @override
  String get priceInvalidError => 'أدخل سعرًا أكبر من 0';

  @override
  String get locationRequiredError => 'حدد موقع الفندق';

  @override
  String get roomTypeRequiredError => 'اختر نوع غرفة واحدًا على الأقل';

  @override
  String roomsExceedCapacityError(int count) {
    return 'عدد غرف كل الأنواع ($count) أكبر من سعة الفندق';
  }

  @override
  String minPhotosError(int count) {
    return 'أضف $count صور على الأقل';
  }

  @override
  String get roomTypeBookedError =>
      'هذا النوع عليه حجوزات الليلة، لذلك لا يمكن حذفه.';

  @override
  String get pickPhotosError => 'تعذّر فتح الصور. حاول مرة أخرى.';

  @override
  String get addCarTitle => 'إضافة سيارة';

  @override
  String get editCarTitle => 'تعديل السيارة';

  @override
  String get stepPartnerInfo => 'بيانات الشريك';

  @override
  String get stepSpecsPricing => 'المواصفات والسعر';

  @override
  String get stepOfficialDocs => 'المستندات';

  @override
  String get stepCarPhotos => 'صور السيارة';

  @override
  String get partnerDetailsTitle => 'تأكد من صحة بياناتك الشخصية';

  @override
  String get fleetPartnershipTitle => 'شراكة أسطول موثقة';

  @override
  String get fleetPartnershipMessage =>
      'تخضع جميع سيارات الأسطول المسجلة لمراجعة جودة سريعة قبل نشرها.';

  @override
  String get carSpecsTitle => 'مواصفات السيارة والسعر وشروط الإيجار';

  @override
  String get carIdentitySection => 'ماركة السيارة والموديل وسنة الصنع';

  @override
  String get carBrandLabel => 'الماركة';

  @override
  String get carModelLabel => 'الموديل';

  @override
  String get carYearLabel => 'السنة';

  @override
  String get selectHint => 'اختر';

  @override
  String get chooseBrandFirstHint => 'اختر الماركة أولاً';

  @override
  String get carDisplayTitleLabel => 'اسم العرض الكامل:';

  @override
  String get vehicleCategoryLabel => 'فئة السيارة';

  @override
  String get carDescriptionHint => 'وصف السيارة...';

  @override
  String get technicalSpecsSection => 'المواصفات الفنية ونظام الدفع والسعة';

  @override
  String get doorsLabel => 'عدد الأبواب';

  @override
  String get seatsLabel => 'عدد المقاعد';

  @override
  String get driveSystemLabel => 'نظام الدفع';

  @override
  String get driveAwd => 'دفع رباعي AWD';

  @override
  String get driveFwd => 'دفع أمامي FWD';

  @override
  String get driveRwd => 'دفع خلفي RWD';

  @override
  String get luggageCapacityLabel => 'سعة الأمتعة';

  @override
  String get largeSuitcasesLabel => 'حقائب كبيرة';

  @override
  String get smallBagsLabel => 'حقائب صغيرة / حقائب يد';

  @override
  String get fuelPowerTypeLabel => 'نوع الوقود / الطاقة';

  @override
  String get featuresSection => 'المميزات والتجهيزات الفاخرة';

  @override
  String get pricingSection => 'التسعير والشروط المالية';

  @override
  String get dailyRentalPriceLabel => 'سعر الإيجار اليومي';

  @override
  String get longTermDiscountsLabel => 'خصومات الإيجار الطويل (اختياري)';

  @override
  String get weeklyDiscountLabel => 'خصم أسبوعي (7+ أيام)';

  @override
  String get monthlyDiscountLabel => 'خصم شهري (30+ يوم)';

  @override
  String get percentHint => 'مثال: 10';

  @override
  String get percentInvalidError => 'أدخل نسبة من 0 إلى 99';

  @override
  String get securityDepositLabel => 'مبلغ تأمين مسترد';

  @override
  String get depositRequiredOption => 'يتطلب مبلغ تأمين';

  @override
  String get noDepositOption => 'بدون مبلغ تأمين';

  @override
  String get depositAmountLabel => 'مبلغ التأمين (دولار)';

  @override
  String get refundMethodLabel => 'طريقة الاسترداد';

  @override
  String get refundTimelineLabel => 'مدة الاسترداد';

  @override
  String get mileageLimitLabel => 'حد الكيلومترات اليومي';

  @override
  String get unlimitedKmOption => 'كيلومترات غير محدودة';

  @override
  String get limitedKmOption => 'كيلومترات يومية محدودة';

  @override
  String get kmPerDayHint => 'كم في اليوم';

  @override
  String get amountInvalidError => 'أدخل رقماً أكبر من 0';

  @override
  String get chauffeurSection => 'خيارات السائق';

  @override
  String get selfDriveOption => 'قيادة ذاتية فقط';

  @override
  String get chauffeurOption => 'يتوفر سائق';

  @override
  String get handoverSection => 'نقاط الاستلام والتسليم';

  @override
  String get deliveryFeeTypeLabel => 'نوع رسوم التوصيل';

  @override
  String get carLocationLabel => 'حدد موقعك على الخريطة';

  @override
  String get carLocationTitle => 'موقع استلام السيارة';

  @override
  String get chooseOneError => 'اختر خياراً واحداً';

  @override
  String get pickupRequiredError => 'اختر نقطة استلام واحدة على الأقل';

  @override
  String get officialDocsTitle => 'المستندات الرسمية';

  @override
  String get confidentialDocsTitle => 'مستندات إدارية سرية';

  @override
  String get confidentialDocsMessage =>
      'يستخدمها فريق الجودة في SB Relax فقط للتحقق من السيارة.';

  @override
  String get registrationVinSection => 'التسجيل ورقم الشاسيه';

  @override
  String get plateNumberLabel => 'رقم اللوحة';

  @override
  String get plateNumberHint => 'مثال: ABC 1234';

  @override
  String get chassisNumberLabel => 'رقم الشاسيه';

  @override
  String get chassisNumberHint => 'رقم من 17 خانة';

  @override
  String get chassisInvalidError =>
      'أدخل رقم الشاسيه المكوّن من 17 خانة (حروف وأرقام)';

  @override
  String get registrationCardSection => 'رخصة السيارة';

  @override
  String get registrationExpiryLabel => 'تاريخ انتهاء الرخصة';

  @override
  String get dateHint => 'شهر/يوم/سنة';

  @override
  String get registrationFrontLabel => 'الوجه الأمامي للرخصة';

  @override
  String get uploadFrontHint => 'ارفع الوجه الأمامي';

  @override
  String get registrationBackLabel => 'الوجه الخلفي للرخصة';

  @override
  String get uploadBackHint => 'ارفع الوجه الخلفي';

  @override
  String get insuranceSection => 'وثيقة تأمين السيارة';

  @override
  String get insuranceTypeLabel => 'نوع التأمين';

  @override
  String get insuranceCompanyLabel => 'شركة التأمين';

  @override
  String get insuranceCompanyHint => 'اسم الشركة';

  @override
  String get insuranceExpiryLabel => 'تاريخ انتهاء التأمين';

  @override
  String get insurancePolicyLabel => 'وثيقة التأمين';

  @override
  String get uploadPolicyHint => 'ارفع وثيقة التأمين';

  @override
  String get documentRequiredError => 'ارفع هذا المستند';

  @override
  String get pickDocumentError => 'تعذر فتح الملف. حاول مرة أخرى.';

  @override
  String get uploadCarPhotosTitle => 'ارفع صور السيارة';

  @override
  String get attachCarPhotosLabel => 'أرفق صوراً واضحة وعالية الجودة لسيارتك';

  @override
  String get carUnderReviewTitle => 'سيارتك قيد المراجعة';

  @override
  String get carUnderReviewMessage =>
      'شكراً لك! تم إرسال سيارتك بنجاح. سيتواصل معك فريقنا المختص خلال 24-48 ساعة بالخطوات التالية.';

  @override
  String get hotelBookingsTab => 'حجوزات واستفسارات الفنادق';

  @override
  String get carRequestsTab => 'طلبات تأجير السيارات';

  @override
  String get statTotalInquiries => 'إجمالي الاستفسارات';

  @override
  String get statNewInquiries => 'استفسارات جديدة';

  @override
  String get statConfirmedStays => 'إقامات مؤكدة';

  @override
  String get statFollowedUp => 'تمت متابعتها';

  @override
  String get statNew => 'جديدة';

  @override
  String get statConfirmed => 'مؤكدة';

  @override
  String get statValue => 'القيمة';

  @override
  String get carRequestsLabel => 'إدارة تأجير السيارات';

  @override
  String get carRequestsTitle => 'طلبات تأجير سياراتك';

  @override
  String get carRequestsSubtitle =>
      'طلبات حقيقية للسيارات المسجلة في حسابك، مع متابعة آمنة للحالة وإدارة خاصة للمستندات.';

  @override
  String get hotelRequestsSearchHint =>
      'ابحث باسم الضيف أو الفندق أو رقم الحجز...';

  @override
  String get carRequestsSearchHint =>
      'ابحث باسم العميل أو السيارة أو رقم الطلب...';

  @override
  String get filterAllRequests => 'كل الطلبات';

  @override
  String get hotelFilterPending => 'طلب جديد (قيد الانتظار)';

  @override
  String get hotelFilterContacted => 'تم التواصل مع العميل';

  @override
  String get hotelFilterConfirmed => 'مؤكد ومعتمد';

  @override
  String get hotelFilterCancelled => 'ألغاه الضيف';

  @override
  String get hotelFilterCompleted => 'مغلق / مكتمل';

  @override
  String get carFilterPending => 'طلب جديد';

  @override
  String get requestStatusNew => 'طلب جديد';

  @override
  String get requestStatusContacted => 'تم التواصل';

  @override
  String get requestStatusConfirmed => 'مؤكد';

  @override
  String get requestStatusCancelled => 'ملغي';

  @override
  String get requestStatusCompleted => 'مكتمل';

  @override
  String get timeJustNow => 'الآن';

  @override
  String get timeYesterday => 'أمس';

  @override
  String get handoverAirport => 'الاستلام من المطار';

  @override
  String get handoverBranch => 'الاستلام من المكتب';

  @override
  String get handoverDelivery => 'التوصيل للفندق';

  @override
  String get noRequestsTitle => 'لا توجد طلبات';

  @override
  String get noRequestsMessage => 'ستظهر هنا طلبات الحجز الجديدة وتحديثاتها.';

  @override
  String get sortRequestsTitle => 'ترتيب الطلبات';

  @override
  String get sortNewest => 'الأحدث أولاً';

  @override
  String get sortOldest => 'الأقدم أولاً';

  @override
  String get sortHighestTotal => 'الأعلى قيمة';

  @override
  String get rejectButton => 'رفض';

  @override
  String get acceptButton => 'قبول';

  @override
  String get acceptRequestButton => 'قبول الطلب';

  @override
  String get bookingDetailsTitle => 'تفاصيل الحجز';

  @override
  String get requestDetailsTitle => 'تفاصيل الطلب';

  @override
  String get callButton => 'اتصال';

  @override
  String get whatsappButton => 'واتساب';

  @override
  String get emailButton => 'البريد';

  @override
  String get stayDetailsTitle => 'تفاصيل الإقامة';

  @override
  String get checkInLabel => 'تسجيل الوصول';

  @override
  String get checkOutLabel => 'تسجيل المغادرة';

  @override
  String get durationLabel => 'المدة';

  @override
  String get guestsLabel => 'الضيوف';

  @override
  String get roomsLabel => 'الغرف';

  @override
  String get guestInfoTitle => 'بيانات الضيف';

  @override
  String get customerInfoTitle => 'بيانات العميل';

  @override
  String get fullNameRowLabel => 'الاسم الكامل';

  @override
  String get phoneRowLabel => 'الهاتف';

  @override
  String get emailRowLabel => 'البريد الإلكتروني';

  @override
  String get nationalityLabel => 'الجنسية:';

  @override
  String get ageLabel => 'العمر';

  @override
  String get specialRequestsTitle => 'طلبات خاصة';

  @override
  String get priceSummaryTitle => 'ملخص السعر';

  @override
  String get taxesFeesLabel => 'الضرائب والرسوم';

  @override
  String get includedLabel => 'مشمولة';

  @override
  String get notIncludedLabel => 'غير مشمولة';

  @override
  String get securityDepositRowLabel => 'مبلغ التأمين';

  @override
  String get statusTimelineTitle => 'مراحل الطلب';

  @override
  String get timelineReceived => 'تم استلام الطلب';

  @override
  String get timelineContacted => 'تم التواصل مع العميل';

  @override
  String get timelineConfirmed => 'تم التأكيد والاعتماد';

  @override
  String get timelineCompleted => 'مكتمل';

  @override
  String get timelineRejected => 'مرفوض';

  @override
  String get timelineCancelled => 'ألغاه الضيف';

  @override
  String get timelinePending => 'قيد الانتظار';

  @override
  String get rentalDetailsTitle => 'تفاصيل الإيجار';

  @override
  String get pickupLabel => 'الاستلام';

  @override
  String get dropoffLabel => 'التسليم';

  @override
  String get pickupLocationLabel => 'مكان الاستلام';

  @override
  String get withDriverLabel => 'مع سائق';

  @override
  String get customerDocumentsTitle => 'مستندات العميل';

  @override
  String get documentVerified => 'موثّق';

  @override
  String get documentNotVerified => 'لم يُوثّق بعد';

  @override
  String get acceptBookingTitle => 'قبول هذا الحجز؟';

  @override
  String get acceptRentalTitle => 'قبول هذا الطلب؟';

  @override
  String get noteToGuestLabel => 'ملاحظة للضيف (اختياري)';

  @override
  String get noteToGuestHint => 'مثال: يسعدنا استقبالك!';

  @override
  String get noteToCustomerLabel => 'ملاحظة للعميل (اختياري)';

  @override
  String get noteToCustomerHint => 'مثال: تفاصيل الاستلام، الشخص المسؤول...';

  @override
  String get rejectBookingTitle => 'رفض هذا الحجز؟';

  @override
  String get rejectRentalTitle => 'رفض هذا الطلب؟';

  @override
  String get rejectReasonMessage => 'اختر السبب. سيتم إبلاغ العميل.';

  @override
  String get rejectMessageHint => 'أضف رسالة (اختياري)';

  @override
  String get requestAcceptedMessage => 'تم قبول الطلب وإبلاغ العميل.';

  @override
  String get requestRejectedMessage => 'تم رفض الطلب وإبلاغ العميل.';

  @override
  String get openLinkError => 'تعذر الفتح. حاول مرة أخرى.';

  @override
  String requestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طلب',
      many: '$count طلباً',
      few: '$count طلبات',
      two: 'طلبان',
      one: 'طلب واحد',
      zero: 'لا توجد طلبات',
    );
    return '$_temp0';
  }

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count دقيقة',
      few: 'منذ $count دقائق',
      two: 'منذ دقيقتين',
      one: 'منذ دقيقة',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count ساعة',
      few: 'منذ $count ساعات',
      two: 'منذ ساعتين',
      one: 'منذ ساعة',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منذ $count يوماً',
      few: 'منذ $count أيام',
      two: 'منذ يومين',
      one: 'منذ يوم',
    );
    return '$_temp0';
  }

  @override
  String nightsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ليلة',
      few: '$count ليالٍ',
      two: 'ليلتان',
      one: 'ليلة واحدة',
    );
    return '$_temp0';
  }

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوماً',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String adultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count بالغاً',
      few: '$count بالغين',
      two: 'بالغان',
      one: 'بالغ واحد',
    );
    return '$_temp0';
  }

  @override
  String childrenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طفلاً',
      few: '$count أطفال',
      two: 'طفلان',
      one: 'طفل واحد',
    );
    return '$_temp0';
  }

  @override
  String ageYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سنة',
      few: '$count سنوات',
      two: 'سنتان',
      one: 'سنة واحدة',
    );
    return '$_temp0';
  }

  @override
  String receivedAgo(String time) {
    return 'استُلم $time';
  }

  @override
  String refundableAmount(String amount) {
    return '$amount (مسترد)';
  }

  @override
  String acceptBookingMessage(String name, String hotel, String dates) {
    return 'سيتم إبلاغ $name بتأكيد الإقامة في $hotel ($dates).';
  }

  @override
  String acceptRentalMessage(String name, String car, String dates) {
    return 'سيتم إبلاغ $name بحجز $car للفترة $dates.';
  }

  @override
  String get moreTitle => 'المزيد';

  @override
  String get verifiedPartnerLabel => 'شريك موثّق';

  @override
  String get yourAccountSection => 'حسابك';

  @override
  String get businessSection => 'الأعمال';

  @override
  String get moreInfoSection => 'معلومات إضافية';

  @override
  String get yourProfileItem => 'ملفك الشخصي';

  @override
  String get changePasswordItem => 'تغيير كلمة المرور';

  @override
  String get notificationsItem => 'الإشعارات';

  @override
  String get languageItem => 'اللغة';

  @override
  String get addCarForRentItem => 'إضافة سيارة للإيجار';

  @override
  String get earningsWalletItem => 'الأرباح والمحفظة';

  @override
  String get supportDeskItem => 'مكتب الدعم';

  @override
  String get soonBadge => 'قريباً';

  @override
  String get aboutUsItem => 'من نحن';

  @override
  String get contactUsItem => 'تواصل معنا';

  @override
  String get supportItem => 'الدعم';

  @override
  String get shareAppItem => 'مشاركة التطبيق';

  @override
  String get termsPrivacyItem => 'الشروط والخصوصية';

  @override
  String get logOutButton => 'تسجيل الخروج';

  @override
  String get logOutTitle => 'تسجيل الخروج؟';

  @override
  String get logOutMessage =>
      'هل أنت متأكد أنك تريد تسجيل الخروج من حساب الوكيل؟';

  @override
  String appVersion(String version) {
    return 'الإصدار $version';
  }

  @override
  String shareAppMessage(String url) {
    return 'أدر فنادقك وسيارات الإيجار مع تطبيق SB Relax & Travel للبائعين: $url';
  }

  @override
  String get chooseLanguageTitle => 'اختر اللغة';

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String get accountInfoTitle => 'معلومات الحساب';

  @override
  String get emailLabel => 'البريد الإلكتروني';

  @override
  String get phoneLabel => 'الهاتف';

  @override
  String get phoneInvalidError => 'يرجى إدخال رقم هاتف صحيح.';

  @override
  String get profileSavedMessage => 'تم تحديث ملفك الشخصي.';

  @override
  String get profileUnchangedMessage => 'لا يوجد ما يُحفظ. بياناتك لم تتغير.';

  @override
  String get emailVerifiedMessage => 'تم تأكيد بريدك الإلكتروني وتحديثه.';

  @override
  String get codeResentMessage => 'تم إرسال رمز جديد إلى بريدك الإلكتروني.';

  @override
  String verifyNewEmailSubtitle(String email) {
    return 'أدخل رمز التحقق المكوّن من 4 أرقام المرسل إلى $email.';
  }

  @override
  String get profileLoadError => 'تعذر تحميل ملفك الشخصي.';

  @override
  String get changePasswordTitle => 'تغيير كلمة المرور';

  @override
  String get changePasswordSubtitle =>
      'استخدم 6 أحرف على الأقل، وتجنب استخدام كلمة مرور تستخدمها في موقع آخر.';

  @override
  String get currentPasswordLabel => 'كلمة المرور الحالية';

  @override
  String get currentPasswordHint => 'أدخل كلمة المرور الحالية';

  @override
  String get samePasswordError =>
      'يجب أن تختلف كلمة المرور الجديدة عن الحالية.';

  @override
  String get passwordChangedMessage => 'تم تغيير كلمة المرور.';

  @override
  String get notificationsTitle => 'الإشعارات';

  @override
  String get notificationsSubtitle =>
      'اختر التحديثات التي تريد استلامها على هذا الجهاز.';

  @override
  String get notifyBookingRequests => 'طلبات حجز الفنادق';

  @override
  String get notifyBookingRequestsHint => 'الحجوزات الجديدة واستفسارات النزلاء';

  @override
  String get notifyRentalRequests => 'طلبات تأجير السيارات';

  @override
  String get notifyRentalRequestsHint =>
      'طلبات الإيجار الجديدة ومستندات العملاء';

  @override
  String get notifyListingReviews => 'تحديثات مراجعة الإعلانات';

  @override
  String get notifyListingReviewsHint =>
      'عند اعتماد فندق أو سيارة أو طلب تعديلات';

  @override
  String get notifyNews => 'الأخبار والعروض';

  @override
  String get notifyNewsHint => 'نصائح وتحديثات من SB Relax Travel';

  @override
  String get aboutUsTitle => 'من نحن';

  @override
  String get aboutIntroTitle => 'شريكك الموثوق في رحلتك نحو التميز العالمي';

  @override
  String get aboutIntroBody =>
      'في SB Relax Travel نجمع بين الخبرة العميقة والخدمة الاستثنائية لنقدم حلولاً متكاملة في السفر وتأسيس الشركات وإجراءات التأشيرات، مع التزام راسخ بالجودة والموثوقية.';

  @override
  String get aboutMissionTitle => 'مهمتنا';

  @override
  String get aboutMissionBody =>
      'تقديم خدمات سفر وتأسيس شركات استثنائية تفوق توقعات عملائنا، من خلال تبسيط الإجراءات المعقدة وتقديم دعم مهني مستمر يضمن نجاحهم وراحة بالهم في كل خطوة.';

  @override
  String get aboutVisionTitle => 'رؤيتنا';

  @override
  String get aboutVisionBody =>
      'أن نكون الوجهة الأولى والموثوقة عالمياً للأفراد والشركات الباحثين عن حلول سفر واستثمار موثوقة، وأن نضع معايير جديدة للتميز في تقديم الخدمات السياحية والتجارية.';

  @override
  String get aboutWhyTitle => 'لماذا تختارنا؟';

  @override
  String get aboutWhyBody =>
      'نتميز بتقديم خدمات متكاملة مبنية على ركائز قوية تضمن لك تجربة لا مثيل لها.';

  @override
  String get aboutTrustTitle => 'الثقة والموثوقية';

  @override
  String get aboutTrustBody =>
      'نلتزم بأعلى معايير الشفافية والنزاهة في جميع تعاملاتنا لضمان حقوقك وأمان بياناتك.';

  @override
  String get aboutExperienceTitle => 'خبرة واسعة';

  @override
  String get aboutExperienceBody =>
      'فريق من الخبراء المتمرسين في إنجاز المعاملات السياحية وتأسيس الشركات لضمان سرعة التنفيذ.';

  @override
  String get aboutExcellenceTitle => 'التميز في الخدمة';

  @override
  String get aboutExcellenceBody =>
      'نحرص على تقديم أعلى مستويات الجودة والاهتمام بأدق التفاصيل لتلبية احتياجاتك بأقصى درجات الاحترافية.';

  @override
  String get aboutNetworkTitle => 'شبكة عالمية';

  @override
  String get aboutNetworkBody =>
      'علاقات قوية وشراكات استراتيجية في أهم الوجهات العالمية لنوفر لك خيارات استثمارية وسياحية مميزة.';

  @override
  String get supportTitle => 'الدعم';

  @override
  String get getInTouchTitle => 'تواصل معنا';

  @override
  String get getInTouchSubtitle => 'نحن هنا لمساعدتك على مدار الساعة';

  @override
  String get callUsLabel => 'اتصل بنا';

  @override
  String get emailUsLabel => 'راسلنا';

  @override
  String get websiteLabel => 'الموقع الإلكتروني';

  @override
  String get workingHoursLabel => 'ساعات العمل';

  @override
  String get workingHoursWeekdays => 'الاثنين - السبت: 08:00 ص - 08:00 م';

  @override
  String get workingHoursSunday => 'الأحد: 09:00 ص - 05:00 م';

  @override
  String get ourOfficesTitle => 'مكاتبنا';

  @override
  String get countryOman => 'عُمان';

  @override
  String get countryRwanda => 'رواندا';

  @override
  String get countryBurundi => 'بوروندي';

  @override
  String get omanOffice => 'مكتب عُمان';

  @override
  String get rwandaOffice => 'مكتب رواندا';

  @override
  String get burundiOffice => 'مكتب بوروندي';

  @override
  String get omanOfficeAddress => 'مسقط، سلطنة عُمان';

  @override
  String get rwandaOfficeAddress => 'كيغالي، رواندا';

  @override
  String get burundiOfficeAddress => 'بوجمبورا، بوروندي';

  @override
  String get contactUsTitle => 'تواصل معنا';

  @override
  String get contactUsSubtitle => 'اختر طريقة التواصل مع فريقنا.';

  @override
  String get callAction => 'اتصال';

  @override
  String get whatsAppAction => 'واتساب';

  @override
  String get termsTitle => 'الشروط والخصوصية';

  @override
  String termsUpdated(String date) {
    return 'آخر تحديث: $date';
  }

  @override
  String get termsUseTitle => 'استخدام تطبيق البائعين';

  @override
  String get termsUseBody =>
      'التطبيق مخصص للشركاء المسجلين الذين يعرضون فنادق وسيارات إيجار لدى SB Relax Travel. أنت مسؤول عن دقة إعلاناتك وأسعارك وتوفرها، وعن الرد على طلبات الحجز والإيجار في الوقت المناسب.';

  @override
  String get termsListingsTitle => 'الإعلانات والمراجعة';

  @override
  String get termsListingsBody =>
      'تتم مراجعة كل إعلان جديد أو تعديل من قِبل فريقنا قبل نشره. قد نطلب مستندات إضافية أو نرفض الإعلان إذا لم يستوفِ معاييرنا.';

  @override
  String get termsDataTitle => 'بياناتك';

  @override
  String get termsDataBody =>
      'نستخدم بيانات حسابك ومستنداتك فقط للتحقق من نشاطك التجاري ومعالجة الحجوزات والتواصل معك. ويجب استخدام بيانات العملاء التي تصلك للحجز المرتبط بها فقط.';

  @override
  String get termsContactTitle => 'الاستفسارات';

  @override
  String termsContactBody(String email) {
    return 'لأي استفسار حول هذه الشروط أو بياناتك، تواصل معنا عبر $email.';
  }

  @override
  String get sendMessageTitle => 'أرسل لنا رسالة';

  @override
  String get contactSupportTitle => 'دعم على مدار الساعة';

  @override
  String get contactSupportBody => 'نحن هنا من أجلك دائمًا';

  @override
  String get contactQuickTitle => 'استجابة سريعة';

  @override
  String get contactQuickBody => 'نرد عليك في أسرع وقت ممكن';

  @override
  String get contactTrustTitle => 'موثوق وآمن';

  @override
  String get contactTrustBody => 'رضاك هو أولويتنا';

  @override
  String get yourNameLabel => 'الاسم';

  @override
  String get yourNameHint => 'أدخل اسمك';

  @override
  String get yourEmailLabel => 'البريد الإلكتروني';

  @override
  String get yourEmailHint => 'أدخل بريدك الإلكتروني';

  @override
  String get yourPhoneLabel => 'رقم الهاتف';

  @override
  String get yourPhoneHint => 'أدخل رقم هاتفك';

  @override
  String get subjectLabel => 'الموضوع';

  @override
  String get subjectHint => 'الموضوع';

  @override
  String get yourMessageLabel => 'رسالتك';

  @override
  String get yourMessageHint => 'اكتب رسالتك';

  @override
  String get sendButton => 'إرسال';

  @override
  String get messageSentMessage => 'تم إرسال رسالتك، وسنتواصل معك قريبًا.';

  @override
  String get tabApprovals => 'الموافقات';

  @override
  String get tabModules => 'الأقسام';

  @override
  String get tabMessages => 'الرسائل';

  @override
  String get adminPortalLabel => 'بوابة الإدارة';

  @override
  String get superAdminRole => 'مدير عام';

  @override
  String get allCountries => 'كل الدول';

  @override
  String get adminControlPortalTitle => 'بوابة تحكم الإدارة';

  @override
  String get adminPortalSubtitle => 'نظام إدارة SB Relax للسفر والسياحة';

  @override
  String get pendingTasksTitle => 'مطلوب إجراء (مهام معلّقة)';

  @override
  String get pendingTasksMessage =>
      'لديك طلبات دفعها العملاء بانتظار مراجعتك الرسمية للمستندات.';

  @override
  String get eVisasAwaitingReview => 'تأشيرات إلكترونية بانتظار المراجعة';

  @override
  String get companySetupsPending => 'تأسيس شركات معلّق';

  @override
  String get totalPendingLabel => 'إجمالي المعلّق';

  @override
  String get todaysProfitLabel => 'ربح اليوم';

  @override
  String get monthProfitLabel => 'ربح هذا الشهر';

  @override
  String get totalSalesLabel => 'إجمالي المبيعات';

  @override
  String usdAmount(String amount) {
    return '$amount USD';
  }

  @override
  String get recentFlightBookingsTitle => 'أحدث حجوزات الطيران (حالة الـ API)';

  @override
  String flightApiActive(String provider) {
    return '$provider نشط';
  }

  @override
  String flightApiInactive(String provider) {
    return '$provider متوقف';
  }

  @override
  String get flightStatusConfirmed => 'مؤكد';

  @override
  String get flightStatusPending => 'معلّق';

  @override
  String get flightStatusExpired => 'منتهي';

  @override
  String get managerSectionComingSoon => 'هذا القسم قريبًا.';

  @override
  String get moduleFlightBookings => 'حجوزات الطيران';

  @override
  String get moduleEVisas => 'التأشيرات الإلكترونية';

  @override
  String get moduleBusinessSetup => 'تأسيس الشركات';

  @override
  String get moduleHotelListings => 'قوائم الفنادق';

  @override
  String get moduleCarListings => 'قوائم السيارات';

  @override
  String get moduleTouristTrips => 'الرحلات السياحية';

  @override
  String get moduleMessages => 'الرسائل';

  @override
  String get moduleNewsletter => 'النشرة البريدية';

  @override
  String get moduleRolesPermissions => 'الأدوار والصلاحيات';

  @override
  String get accessWriteReply => 'كتابة ورد';

  @override
  String get accessRead => 'قراءة';

  @override
  String get targetCountryLabel => 'الدولة المستهدفة';

  @override
  String get passportLabel => 'جواز السفر';

  @override
  String get submittedOnLabel => 'تاريخ التقديم';

  @override
  String get proposedNameLabel => 'الاسم المقترح';

  @override
  String get altNamesLabel => 'أسماء بديلة';

  @override
  String get packageLabel => 'الباقة';

  @override
  String get agentLabel => 'الوكيل';

  @override
  String get approvalSubmitted => 'مُقدَّم';

  @override
  String get approvalUnderReview => 'قيد المراجعة';

  @override
  String get reviewButton => 'مراجعة';

  @override
  String get viewManageButton => 'عرض وإدارة';

  @override
  String submittedWithAge(String date, int days) {
    return '$date · $days يوم';
  }

  @override
  String get approvalApproved => 'موافق عليه';

  @override
  String get approvalRejected => 'مرفوض';

  @override
  String get approvalCancelled => 'ملغي';

  @override
  String get statTotalApplications => 'إجمالي الطلبات';

  @override
  String get statApprovedVisas => 'تأشيرات موافق عليها';

  @override
  String get statRejectedCancelled => 'مرفوض / ملغي';

  @override
  String get statSupportedCountries => 'الدول المدعومة';

  @override
  String get eVisaApplicationsTitle => 'طلبات التأشيرة الإلكترونية';

  @override
  String get filterSortButton => 'فلترة وترتيب';

  @override
  String get applicationReviewCenterTitle => 'مركز مراجعة الطلبات';

  @override
  String get digitalPassportLabel => 'جواز سفر رقمي';

  @override
  String get eVisaDeptLabel => 'قسم التأشيرات';

  @override
  String get fullNameCaps => 'الاسم الكامل';

  @override
  String get passportNoCaps => 'رقم الجواز';

  @override
  String get authorityCaps => 'جهة الإصدار';

  @override
  String get dateOfBirthCaps => 'تاريخ الميلاد';

  @override
  String get dateOfExpiryCaps => 'تاريخ الانتهاء';

  @override
  String get travelContactDetailsTitle => 'تفاصيل السفر والتواصل';

  @override
  String get destinationLabel => 'الوجهة';

  @override
  String get travelDateLabel => 'تاريخ السفر';

  @override
  String get stayDurationLabel => 'مدة الإقامة';

  @override
  String get visitPurposeLabel => 'غرض الزيارة';

  @override
  String get directContactLabel => 'بيانات التواصل';

  @override
  String get applicationDocumentsTitle => 'مستندات الطلب';

  @override
  String fileSizeKb(int size) {
    return '$size ك.ب';
  }

  @override
  String get reviewVerificationTitle => 'حالة المراجعة والتحقق';

  @override
  String get setApplicationStatus => 'تحديد حالة الطلب';

  @override
  String get reviewerNotesLabel => 'ملاحظات المراجع الرسمية';

  @override
  String get applyDecisionButton => 'تطبيق القرار';

  @override
  String get decisionAppliedMessage => 'تم تطبيق القرار.';

  @override
  String get documentPreviewUnavailable => 'معاينة المستند غير متاحة حاليًا.';

  @override
  String get activeBusinessSetupRequests => 'طلبات تأسيس الشركات النشطة';

  @override
  String totalRequestsCount(int count) {
    return 'الإجمالي: $count طلب';
  }

  @override
  String get manageCompanyRequestTitle => 'إدارة طلب الشركة';

  @override
  String referenceLabel(String reference) {
    return 'المرجع: $reference';
  }

  @override
  String get dynamicFormDataTitle => 'بيانات النموذج الديناميكية';

  @override
  String get noDynamicData => 'لا توجد بيانات ديناميكية مسجلة لهذا الطلب';

  @override
  String get companySetupTitle => 'تأسيس الشركة';

  @override
  String get proposedNamesCaps => 'الأسماء المقترحة';

  @override
  String get countryLegalEntityCaps => 'الدولة والكيان القانوني';

  @override
  String get selectedPackageCaps => 'الباقة المختارة';

  @override
  String get businessActivityCaps => 'النشاط التجاري';

  @override
  String get registeredAddressCaps => 'العنوان المسجل';

  @override
  String get notAvailableValue => '(غير متاح)';

  @override
  String get capitalDetailsTitle => 'تفاصيل رأس المال';

  @override
  String get totalCapitalCaps => 'إجمالي رأس المال';

  @override
  String get shareValueCaps => 'قيمة السهم';

  @override
  String get sharesCountCaps => 'عدد الأسهم';

  @override
  String get agentOfferPricingTitle => 'عرض الوكيل وتسعير الطلب';

  @override
  String get agentCodeCaps => 'الوكيل / الكود';

  @override
  String get basePriceCaps => 'السعر الأساسي';

  @override
  String get discountCaps => 'الخصم';

  @override
  String get finalTotalCaps => 'الإجمالي النهائي';

  @override
  String amountWithCurrency(String amount, String currency) {
    return '$amount $currency';
  }

  @override
  String get partnersDirectorsTitle => 'الشركاء والمديرون';

  @override
  String get ownershipLabel => 'نسبة الملكية:';

  @override
  String get emailColonLabel => 'البريد الإلكتروني:';

  @override
  String get phoneColonLabel => 'الهاتف:';

  @override
  String percentValue(String value) {
    return '$value%';
  }

  @override
  String get documentsVerificationTitle => 'التحقق من المستندات';

  @override
  String documentOwner(String name) {
    return '($name)';
  }

  @override
  String get previewButton => 'معاينة';

  @override
  String get advisorDecisionTitle => 'قرار المستشار';

  @override
  String get workflowStatusLabel => 'حالة سير العمل (النظام) *';

  @override
  String get workflowStatusHint =>
      'حالة النظام التي تعتمد عليها الإحصائيات وعدادات المهام المعلقة في لوحة التحكم.';

  @override
  String get approvedCompleted => 'تمت الموافقة / مكتمل';

  @override
  String get customerStatusNoteTitle => 'ملاحظة الحالة للعميل';

  @override
  String get customerStatusNoteHint =>
      'ملاحظة اختيارية تظهر للعميل دون إخفاء حالة سير العمل.';

  @override
  String get advisorNotesLabel => 'ملاحظات المستشار (تظهر للعميل)';

  @override
  String get emailAttachmentTitle => 'إرسال مرفق للعميل بالبريد';

  @override
  String get emailAttachmentHint =>
      'يُرسل الملف فقط إلى البريد المسجل في هذا الطلب ولا يُحفظ على الخادم.';

  @override
  String get attachmentLabel => 'المرفق (PDF أو صورة، حتى 5 ميجابايت)';

  @override
  String get emailSubjectLabel => 'عنوان البريد (اختياري)';

  @override
  String get customerMessageLabel => 'رسالة للعميل (اختياري)';

  @override
  String get sendAttachmentButton => 'إرسال المرفق للعميل';

  @override
  String get saveStatusButton => 'حفظ الحالة';

  @override
  String get statusSavedMessage => 'تم حفظ الحالة.';

  @override
  String get attachmentSentMessage => 'تم إرسال المرفق للعميل.';

  @override
  String get attachmentRequiredError => 'اختر ملفًا لإرساله.';

  @override
  String get attachmentTooLargeError => 'يجب ألا يتجاوز حجم الملف 5 ميجابايت.';

  @override
  String get attachmentTypeError => 'يمكن إرسال ملفات PDF أو الصور فقط.';

  @override
  String get agentAccountsTitle => 'حسابات الوكلاء';

  @override
  String get agentAccountsSubtitle =>
      'حسابات الوكلاء الجديدة والنشطة والموقوفة';

  @override
  String get hotelListingsSubtitle => 'مراجعة العقارات ونشرها';

  @override
  String get statNewApplications => 'طلبات جديدة';

  @override
  String newCountValue(int count) {
    return '$count جديد';
  }

  @override
  String get statApprovedActive => 'معتمد ونشط';

  @override
  String get statRejectedApplications => 'طلبات مرفوضة';

  @override
  String get statAllAccounts => 'كل الحسابات';

  @override
  String get pendingAgentApplicationsTitle =>
      'طلبات وكلاء جديدة بانتظار المراجعة';

  @override
  String accountsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '($count حساب)',
      few: '($count حسابات)',
      two: '(حسابان)',
      one: '(حساب واحد)',
      zero: '(لا حسابات)',
    );
    return '$_temp0';
  }

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '($count عنصر)',
      few: '($count عناصر)',
      two: '(عنصران)',
      one: '(عنصر واحد)',
      zero: '(لا عناصر)',
    );
    return '$_temp0';
  }

  @override
  String get statTotalListings => 'إجمالي القوائم';

  @override
  String get statNewSubmissions => 'طلبات مقدمة جديدة';

  @override
  String get hotelStatusNew => 'جديد';

  @override
  String get filterInReview => 'قيد المراجعة';

  @override
  String get hotelListingApplicationsTitle => 'طلبات إدراج الفنادق';

  @override
  String get contactWhatsAppLabel => 'التواصل وواتساب';

  @override
  String get emailVerificationLabel => 'تأكيد البريد';

  @override
  String get unverifiedValue => 'غير مؤكد';

  @override
  String get verifiedValue => 'مؤكد';

  @override
  String get registrationAuditLabel => 'التسجيل والتدقيق';

  @override
  String get viewButton => 'عرض';

  @override
  String get approveAction => 'اعتماد';

  @override
  String get rejectAction => 'رفض';

  @override
  String get emailMustBeVerifiedHint => 'يجب تأكيد البريد أولاً';

  @override
  String get agentStatusPendingEmail => 'بانتظار تأكيد البريد';

  @override
  String get agentStatusPendingReview => 'بانتظار المراجعة';

  @override
  String get agentStatusActive => 'نشط';

  @override
  String get agentStatusSuspended => 'موقوف';

  @override
  String get locationLabel => 'الموقع';

  @override
  String get ownerContactLabel => 'المالك / التواصل';

  @override
  String get submittedLabel => 'تاريخ التقديم';

  @override
  String pricePerNight(String price) {
    return '$price / الليلة';
  }

  @override
  String roomsLower(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count غرفة',
      few: '$count غرف',
      two: 'غرفتان',
      one: 'غرفة واحدة',
    );
    return '$_temp0';
  }

  @override
  String guestsLower(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ضيف',
      few: '$count ضيوف',
      two: 'ضيفان',
      one: 'ضيف واحد',
    );
    return '$_temp0';
  }

  @override
  String registeredOn(String date) {
    return 'التسجيل: $date';
  }

  @override
  String get personalAgencyInfoTitle => 'البيانات الشخصية والوكالة';

  @override
  String get agentNameLabel => 'اسم الوكيل:';

  @override
  String get companyNameColonLabel => 'اسم الشركة:';

  @override
  String get emailVerificationColonLabel => 'تأكيد البريد:';

  @override
  String get accountIdLabel => 'معرّف الحساب:';

  @override
  String get notVerifiedValue => 'غير مؤكد';

  @override
  String get chatWithAgentWhatsApp => 'تواصل مع الوكيل عبر واتساب';

  @override
  String get chatViaWhatsApp => 'محادثة عبر واتساب';

  @override
  String get administrativeDecisionTitle => 'القرار الإداري';

  @override
  String get decisionApproveActivate => 'اعتماد وتفعيل';

  @override
  String get decisionApproveActivateHint =>
      'يمنح وصولاً كاملاً لبوابة الوكيل وإدراج الفنادق';

  @override
  String get decisionSuspendAccount => 'إيقاف الحساب';

  @override
  String get decisionSuspendAccountHint =>
      'يعطّل وصول الوكيل مؤقتاً ويُبلغه بذلك';

  @override
  String get decisionReturnUnderReview => 'إعادة للمراجعة';

  @override
  String get decisionReturnUnderReviewHint => 'تعليق الطلب لمزيد من التحقق';

  @override
  String get decisionRejectApplication => 'رفض الطلب';

  @override
  String get decisionRejectApplicationHint => 'رفض مع إرسال التوضيح عبر البريد';

  @override
  String get adminNotesRequiredLabel =>
      'ملاحظات الإدارة أو السبب (مطلوب عند الرفض):';

  @override
  String get rejectionReasonRequiredError => 'أضف سبباً قبل الرفض.';

  @override
  String get emailNotVerifiedError => 'يجب أن يؤكد الوكيل بريده قبل الاعتماد.';

  @override
  String get emailCopiedMessage => 'تم نسخ البريد.';

  @override
  String get copyEmailTooltip => 'نسخ البريد';

  @override
  String get hotelDescriptionTitle => 'وصف الفندق';

  @override
  String get locationAddressTitle => 'الموقع والعنوان';

  @override
  String addressWithCountry(String address, String country) {
    return '$address ($country)';
  }

  @override
  String latitudeValue(String value) {
    return 'خط العرض: $value';
  }

  @override
  String longitudeValue(String value) {
    return 'خط الطول: $value';
  }

  @override
  String get openInGoogleMaps => 'فتح في خرائط Google';

  @override
  String get roomsCapacityTypesTitle => 'سعة الغرف وأنواعها';

  @override
  String get totalRoomsCountLabel => 'إجمالي عدد الغرف:';

  @override
  String get primaryRoomTypeLabel => 'نوع الغرفة الأساسي:';

  @override
  String get roomTypesPricingLabel => 'أنواع الغرف وأسعارها:';

  @override
  String get primaryTag => 'أساسي';

  @override
  String get ownerInformationTitle => 'بيانات المالك';

  @override
  String get fullNameColonLabel => 'الاسم الكامل:';

  @override
  String get proposedPriceLabel => 'السعر المقترح:';

  @override
  String get registeredAccountLabel => 'الحساب المسجّل:';

  @override
  String accountWithEmail(String name, String email) {
    return '$name ($email)';
  }

  @override
  String get decisionApprovePublish => 'اعتماد ونشر';

  @override
  String get decisionApprovePublishHint => 'سيتم اعتماد الفندق وإتاحته للحجز';

  @override
  String get decisionPutUnderReview => 'وضع قيد المراجعة';

  @override
  String get decisionPutUnderReviewHint =>
      'تعليق لحين التوضيح أو تعديلات المالك';

  @override
  String get decisionRejectListing => 'رفض الإدراج';

  @override
  String get decisionRejectListingHint => 'رفض الفندق مع ملاحظات توضيحية';

  @override
  String get adminCommentsOptionalLabel => 'تعليقات وملاحظات الإدارة (اختياري)';

  @override
  String photoCounter(int current, int total) {
    return '$current / $total';
  }

  @override
  String get nothingToReview => 'لا يوجد ما يحتاج مراجعة هنا.';

  @override
  String get emailAddressColonLabel => 'البريد الإلكتروني:';

  @override
  String get phoneNumberColonLabel => 'رقم الهاتف:';

  @override
  String get facilitiesAndServicesTitle => 'المرافق والخدمات';

  @override
  String get carListingsOverline => 'إدارة الأسطول';

  @override
  String get carListingRequestsTitle => 'طلبات إدراج السيارات';

  @override
  String get carListingRequestsSubtitle =>
      'راجع بيانات المركبة ومستندات التحقق الخاصة قبل النشر.';

  @override
  String get carSearchHint => 'ابحث بالمرجع أو السيارة أو الوكيل...';

  @override
  String get priceLabel => 'السعر';

  @override
  String get dateLabel => 'التاريخ';

  @override
  String get vehicleSectionTitle => 'المركبة';

  @override
  String get vinLabel => 'رقم الهيكل (VIN)';

  @override
  String get plateLabel => 'رقم اللوحة';

  @override
  String get transmissionDriveLabel => 'ناقل الحركة / الدفع';

  @override
  String get seatsDoorsLabel => 'المقاعد / الأبواب';

  @override
  String get fuelLabel => 'الوقود';

  @override
  String get agentAndContactTitle => 'الوكيل والتواصل';

  @override
  String get companyLabel => 'الشركة';

  @override
  String get nameLabel => 'الاسم';

  @override
  String get pricingAndTermsTitle => 'الأسعار والشروط';

  @override
  String get dailyLabel => 'يومي';

  @override
  String get depositLabel => 'التأمين المسترد';

  @override
  String get mileageLabel => 'حد الكيلومترات';

  @override
  String get registrationAndInsuranceTitle => 'التسجيل والتأمين';

  @override
  String get privateDocumentsTitle => 'مستندات خاصة — للإدارة فقط';

  @override
  String get administrationDecisionTitle => 'قرار الإدارة';

  @override
  String get adminNotesOrRejectionHint => 'ملاحظات الإدارة أو سبب الرفض...';

  @override
  String get saveDecisionButton => 'حفظ القرار';

  @override
  String get weeklyDiscountShortLabel => 'خصم أسبوعي';

  @override
  String get monthlyDiscountShortLabel => 'خصم شهري';

  @override
  String get registrationExpiryShortLabel => 'انتهاء التسجيل';

  @override
  String get insuranceTypeShortLabel => 'نوع التأمين';

  @override
  String get insuranceCompanyShortLabel => 'شركة التأمين';

  @override
  String get insuranceExpiryShortLabel => 'انتهاء التأمين';

  @override
  String get statTotalBookings => 'إجمالي الحجوزات';

  @override
  String get statIssuedTickets => 'التذاكر المصدرة';

  @override
  String get statFlightRevenue => 'إيرادات الطيران';

  @override
  String get statCancellations => 'الإلغاءات';

  @override
  String get statActiveMarkups => 'هوامش الربح النشطة';

  @override
  String get activeFlightBookingsLogTitle => 'سجل حجوزات الطيران النشطة';

  @override
  String get exportCsvButton => 'تصدير CSV';

  @override
  String get filterExpired => 'منتهي';

  @override
  String get flightStatusCancelled => 'ملغي';

  @override
  String get customerLabel => 'العميل';

  @override
  String get eTicketNumberLabel => 'رقم التذكرة الإلكترونية';

  @override
  String get flightAndRouteLabel => 'الرحلة والمسار';

  @override
  String get paymentStatusLabel => 'حالة الدفع';

  @override
  String get notIssuedValue => 'لم تصدر';

  @override
  String get viewJourneyDetailsButton => 'عرض تفاصيل الرحلة والمسافرين';

  @override
  String get nothingToExportMessage => 'لا توجد حجوزات للتصدير.';

  @override
  String pnrTicketLine(String pnr, String ticketId) {
    return 'رقم الحجز: $pnr · رقم التذكرة: $ticketId';
  }

  @override
  String get journeyDetailsTitle => 'تفاصيل الرحلة';

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hoursس $minutesد';
  }

  @override
  String get nonStopLabel => 'مباشرة';

  @override
  String stopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count توقف',
      few: '$count توقفات',
      two: 'توقفان',
      one: 'توقف واحد',
    );
    return '$_temp0';
  }

  @override
  String departFromAirport(String airport) {
    return 'المغادرة من $airport';
  }

  @override
  String arriveAtAirport(String airport) {
    return 'الوصول إلى $airport';
  }

  @override
  String flightDurationLine(String duration) {
    return 'مدة الرحلة: $duration';
  }

  @override
  String get aircraftLabel => 'الطائرة';

  @override
  String get flightNumberLabel => 'رقم الرحلة';

  @override
  String get cabinBaggageLabel => 'حقيبة المقصورة';

  @override
  String get checkedBaggageLabel => 'الأمتعة المسجلة';

  @override
  String get policiesConditionsTitle => 'السياسات والشروط';

  @override
  String get flightChangePolicyLabel => 'سياسة تغيير الرحلة';

  @override
  String get orderChangePolicyLabel => 'سياسة تعديل الطلب';

  @override
  String get orderRefundPolicyLabel => 'سياسة استرداد الطلب';

  @override
  String get passengersTitle => 'المسافرون';

  @override
  String passengerAdult(int index) {
    return 'بالغ $index';
  }

  @override
  String passengerChild(int index) {
    return 'طفل $index';
  }

  @override
  String passengerInfant(int index) {
    return 'رضيع $index';
  }

  @override
  String eTicketValue(String number) {
    return 'التذكرة: $number';
  }

  @override
  String get dateOfBirthLabel => 'تاريخ الميلاد';

  @override
  String get nationalityPassportLabel => 'الجنسية / الجواز';

  @override
  String get eMailLabel => 'البريد الإلكتروني';

  @override
  String get contactNumberLabel => 'رقم التواصل';

  @override
  String get flightInformationTitle => 'معلومات الرحلة';

  @override
  String flightSummaryLine(String airline, String origin, String destination,
      String date, String time) {
    return '$airline ($origin إلى $destination) يوم $date الساعة $time';
  }

  @override
  String get fareDescriptionHeader => 'الوصف';

  @override
  String priceCurrencyHeader(String currency) {
    return 'السعر ($currency)';
  }

  @override
  String get baseFareLabel => 'السعر الأساسي';

  @override
  String totalPaidLabel(String currency) {
    return 'الإجمالي المدفوع ($currency)';
  }

  @override
  String get closeWindowButton => 'إغلاق';

  @override
  String get fareTaxesGdsFeesLabel => 'ضرائب ورسوم GDS';

  @override
  String get incomingMessagesTitle => 'الرسائل الواردة';

  @override
  String totalMessagesCount(int count) {
    return 'الإجمالي: $count رسالة';
  }

  @override
  String get filterUnread => 'غير مقروءة';

  @override
  String get filterRead => 'مقروءة';

  @override
  String get markReadButton => 'تحديد كمقروءة';

  @override
  String get noMessagesText => 'لا توجد رسائل هنا.';

  @override
  String get incomingMessageDetailsTitle => 'تفاصيل الرسالة الواردة';

  @override
  String get senderCaps => 'المرسل';

  @override
  String get emailCaps => 'البريد الإلكتروني';

  @override
  String get phoneCaps => 'الهاتف';

  @override
  String get sentDateCaps => 'تاريخ الإرسال';

  @override
  String get subjectCaps => 'الموضوع';

  @override
  String get messageContentCaps => 'نص الرسالة';

  @override
  String messageDateTime(String date, String time) {
    return '$date، $time';
  }

  @override
  String get replyViaEmailButton => 'الرد بالبريد';

  @override
  String get touristPlacesTab => 'الأماكن والرحلات السياحية';

  @override
  String get webTourBookingsTab => 'حجوزات واستفسارات الموقع';

  @override
  String get touristPlacesSubtitle =>
      'إدارة الأماكن السياحية والأنشطة والتذاكر';

  @override
  String get tourInquiriesSubtitle =>
      'مراجعة استفسارات العملاء من الموقع ومعالجتها';

  @override
  String get statTotalPlaces => 'إجمالي الأماكن';

  @override
  String get statActiveCountries => 'الدول النشطة';

  @override
  String get statFeaturedSpots => 'الأماكن المميزة';

  @override
  String get statFreeEntry => 'دخول مجاني';

  @override
  String get countryCategoriesTitle => 'تصنيف الدول';

  @override
  String get countryCategoriesHint => 'اختر دولة لتصفية المعالم';

  @override
  String allCountriesCount(int count) {
    return 'كل الدول $count';
  }

  @override
  String countryWithCount(String country, int count) {
    return '$country $count';
  }

  @override
  String get allCategoriesChip => 'كل الفئات';

  @override
  String get categoryMainAttraction => 'معلم رئيسي';

  @override
  String get categoryHistorical => 'تاريخي وتراثي';

  @override
  String get categoryNature => 'طبيعة ومناظر';

  @override
  String get categoryMainAttractionTag => 'معلم رئيسي';

  @override
  String get categoryHistoricalTag => 'تاريخي';

  @override
  String get categoryNatureTag => 'طبيعة';

  @override
  String get placesDirectoryTitle => 'دليل الأماكن والرحلات السياحية';

  @override
  String placesCount(int count) {
    return '($count مكان)';
  }

  @override
  String get featuredChip => '⭐ مميز';

  @override
  String get countryCityLabel => 'الدولة والمدينة';

  @override
  String get placeCategoryLabel => 'الفئة';

  @override
  String get ticketPriceLabel => 'سعر التذكرة';

  @override
  String get visitingHoursLabel => 'ساعات الزيارة';

  @override
  String durationLine(String duration) {
    return '⏱ $duration';
  }

  @override
  String get freeEntryValue => 'مجاني';

  @override
  String get deletePlaceButton => 'حذف المكان';

  @override
  String get deletePlaceTitle => 'حذف المكان؟';

  @override
  String deletePlaceMessage(String name) {
    return 'سيتم حذف $name من الدليل.';
  }

  @override
  String get statTotalRequests => 'إجمالي الطلبات';

  @override
  String get statPendingReview => 'بانتظار المراجعة';

  @override
  String get statCompletedTours => 'الرحلات المكتملة';

  @override
  String get statCancelledTours => 'الملغاة';

  @override
  String chipWithCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String inquirySourceLine(String source, String date) {
    return '🌐 $source · $date';
  }

  @override
  String get customerContactLabel => 'العميل والتواصل';

  @override
  String get attractionLabel => 'المعلم';

  @override
  String get dateVisitorsLabel => 'التاريخ والزوار';

  @override
  String ticketsCount(int count) {
    return '$count تذكرة';
  }

  @override
  String dateTicketsLine(String date, String tickets) {
    return '$date · $tickets';
  }

  @override
  String get selectedAddOnsLabel => 'الإضافات المختارة';

  @override
  String get noAddOnsValue => 'بدون إضافات';

  @override
  String get totalAmountLabel => 'المبلغ الإجمالي';

  @override
  String addOnShort(String name, String price) {
    return '$name ($price)';
  }

  @override
  String addOnLong(String name, String price) {
    return '$name +$price';
  }

  @override
  String get deleteButton => 'حذف';

  @override
  String get deleteInquiryTitle => 'حذف الاستفسار؟';

  @override
  String deleteInquiryMessage(String reference) {
    return 'سيتم حذف الاستفسار $reference.';
  }

  @override
  String get changeStatusTooltip => 'تغيير الحالة';

  @override
  String get tourInquiryDetailsTitle => 'تفاصيل استفسار الرحلة';

  @override
  String get customerInformationTitle => 'بيانات العميل:';

  @override
  String get nameColonLabel => 'الاسم:';

  @override
  String get submittedAtColonLabel => 'تاريخ الإرسال:';

  @override
  String get destinationScheduleTitle => 'الوجهة والموعد:';

  @override
  String get attractionColonLabel => 'المعلم:';

  @override
  String get countryCityColonLabel => 'الدولة والمدينة:';

  @override
  String get departureDateColonLabel => 'تاريخ الانطلاق:';

  @override
  String get visitorsTicketsColonLabel => 'الزوار / التذاكر:';

  @override
  String get extraServicesTitle => 'الخدمات الإضافية والنقل:';

  @override
  String get travellersIdentitiesTitle => 'المسافرون والهويات المحمية:';

  @override
  String travellerLine(int index, String name) {
    return '$index. $name';
  }

  @override
  String get travellerAdult => 'بالغ';

  @override
  String get travellerChild => 'طفل';

  @override
  String get travellerInfant => 'رضيع';

  @override
  String travellerMeta(String type, String document) {
    return '$type · $document';
  }

  @override
  String get viewIdentityLink => 'عرض الهوية';

  @override
  String get identityUnavailableMessage => 'لم يتم رفع وثيقة هوية.';

  @override
  String get totalEstimatedCostTitle => 'التكلفة التقديرية الإجمالية:';

  @override
  String get customerNotesTitle => 'ملاحظات وطلبات العميل:';

  @override
  String get chatOnWhatsAppButton => 'محادثة واتساب';

  @override
  String get standardTicketPriceLabel => 'سعر التذكرة العادية';

  @override
  String perPersonSuffix(String currency) {
    return '$currency / للفرد';
  }

  @override
  String get suggestedDurationLabel => 'المدة المقترحة';

  @override
  String get bestTimeToVisitLabel => 'أفضل وقت للزيارة';

  @override
  String get aboutDestinationTitle => 'عن هذه الوجهة';

  @override
  String get openInGoogleMapsButton => 'فتح في خرائط جوجل';

  @override
  String get amenitiesHighlightsTitle => 'المرافق والمميزات';

  @override
  String reviewsCountLabel(int count) {
    return '($count تقييم)';
  }

  @override
  String get switchLanguageLabel => 'English';

  @override
  String get adminTeamTitle => 'فريق الإدارة والصلاحيات';

  @override
  String get adminTeamSubtitle => 'إدارة حسابات مسؤولي لوحة التحكم وصلاحياتهم';

  @override
  String get roleAdmin => 'مسؤول';

  @override
  String get roleUser => 'مستخدم';

  @override
  String get roleSuperAdminDescription =>
      'وصول كامل: إدارة المسؤولين، وتغيير الأدوار، وحذف المستخدمين، والوصول إلى كل الأقسام.';

  @override
  String get roleAdminDescription =>
      'وصول للوحة التحكم: مراجعة الحجوزات والتأشيرات والشركات والرسائل. لا يمكنه إدارة المسؤولين الآخرين.';

  @override
  String get roleUserDescription =>
      'مستخدم عادي للموقع. بدون صلاحيات على لوحة التحكم.';

  @override
  String get youBadge => 'أنت';

  @override
  String get roleLabel => 'الدور';

  @override
  String get lastLoginLabel => 'آخر دخول';

  @override
  String get createdLabel => 'تاريخ الإنشاء';

  @override
  String get permissionsAssignmentButton => 'تعيين الصلاحيات والمسمى الوظيفي';

  @override
  String get permissionsAssignmentTitle => 'تعيين الصلاحيات والمسمى الوظيفي';

  @override
  String get noAdminsText => 'لا توجد حسابات مسؤولين بعد.';

  @override
  String adminNameWithEmail(String name, String email) {
    return '$name ($email)';
  }

  @override
  String get jobTitleLabel => 'المسمى الوظيفي / الوظيفة *';

  @override
  String get jobTitleHint => 'مثال: أخصائي تأشيرات';

  @override
  String get moduleAccessTitle => 'صلاحيات الوصول للصفحات والأقسام';

  @override
  String get allowedCountriesTitle => 'الدول المسموحة للخدمات المفعلة *';

  @override
  String get allowedCountriesHint =>
      'يطبّق الخادم ذلك على العرض والتحديثات والتحقق من المستندات.';

  @override
  String selectedCountLabel(int count) {
    return '$count محددة';
  }

  @override
  String get selectAllButton => 'تحديد الكل';

  @override
  String get clearAllButton => 'إلغاء الكل';

  @override
  String get accessNone => 'بدون وصول';

  @override
  String get accessWrite => 'كتابة ورد';

  @override
  String get moduleDashboardAnalytics => 'تحليلات لوحة التحكم';

  @override
  String get moduleAuditLogs => 'سجلات التدقيق';

  @override
  String get saveChangesButton => 'حفظ التغييرات';

  @override
  String get permissionsSavedMessage => 'تم حفظ الصلاحيات.';

  @override
  String get jobTitleRequiredError => 'أدخل المسمى الوظيفي.';

  @override
  String get countriesRequiredError => 'اختر دولة واحدة على الأقل.';

  @override
  String get targetCountryTitle => 'الدولة المستهدفة';

  @override
  String get applyFiltersFullButton => 'تطبيق الفلاتر';
}
