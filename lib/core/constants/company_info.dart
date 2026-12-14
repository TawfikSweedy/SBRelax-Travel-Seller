/// SB Relax Travel's public contact details, shown on the Support pages.
// TODO(content): move to a remote config if these change often.
class CompanyInfo {
  const CompanyInfo._();

  static const String email = 'info@sbrelaxtravel.com';
  static const String website = 'http://www.sbrelaxtravel.com/';
  static const String omanPhone = '+968 9596 4118';
  static const String rwandaPhone = '+250 780 888 888';
  static const String burundiPhone = '+257 61 577 777';

  /// WhatsApp line for seller support.
  static const String whatsAppPhone = omanPhone;

  // TODO(release): replace with the store links once the app is published.
  static const String appShareUrl = website;

  static const String appVersion = '1.0.0';

  static final DateTime termsUpdatedOn = DateTime(2026, 12);
}
