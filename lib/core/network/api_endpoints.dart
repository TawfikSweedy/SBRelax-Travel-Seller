class ApiEndpoints {
  const ApiEndpoints._();

  // TODO(backend): replace with the real URL when it is provided.
  static const String defaultBaseUrl = 'https://api.example.com/api/v1';

  // TODO(backend): replace with the real dev URL when it is provided.
  static const String devBaseUrl = 'https://dev.api.example.com/api/v1';

  // TODO(backend): replace with the real staging URL when it is provided.
  static const String stagingBaseUrl = 'https://staging.api.example.com/api/v1';

  // TODO(backend): replace with the real image base URL when it is provided.
  static const String imageBaseUrl = 'https://api.example.com';

  // Auth endpoints
  // TODO(backend): confirm auth endpoints.
  static const String signIn = '/auth/sign-in';
  static const String signUp = '/auth/sign-up';
  static const String otpVerify = '/auth/otp/verify';
  static const String otpResend = '/auth/otp/resend';
  static const String refreshToken = '/auth/refresh';
  static const String signOut = '/auth/sign-out';
  static const String me = '/auth/me';
  static const String forgotPassword = '/auth/forgot-password';
  static const String verifyResetCode = '/auth/forgot-password/verify';
  static const String resetPassword = '/auth/forgot-password/reset';

  // Seller profile endpoints
  // TODO(backend): confirm profile endpoints.
  static const String profile = '/seller/profile';
  static const String verifyEmailChange = '/seller/profile/email/verify';
  static const String resendEmailChangeCode = '/seller/profile/email/resend';
  static const String changePassword = '/auth/change-password';
  static const String contactMessages = '/seller/support/messages';

  // Seller Home endpoints
  // TODO(backend): confirm home overview endpoint.
  static const String homeOverview = '/seller/home/overview';
  static const String managerHomeOverview = '/admin/home/overview';
  static const String managerApprovals = '/admin/approvals/pending';
  static const String managerModules = '/admin/modules';
  static const String managerEVisas = '/admin/e-visas';
  static String managerEVisa(String id) => '/admin/e-visas/$id';
  static String managerEVisaDecision(String id) =>
      '/admin/e-visas/$id/decision';
  static const String managerBusinessSetups = '/admin/business-setups';
  static String managerBusinessSetup(String id) => '/admin/business-setups/$id';
  static String managerBusinessSetupStatus(String id) =>
      '/admin/business-setups/$id/status';
  static String managerBusinessSetupEmail(String id) =>
      '/admin/business-setups/$id/email-attachment';
  static const String managerAgentAccounts = '/admin/agent-accounts';
  static String managerAgentAccount(String id) => '/admin/agent-accounts/$id';
  static String managerAgentAccountDecision(String id) =>
      '/admin/agent-accounts/$id/decision';
  static const String managerTouristPlaces = '/admin/tourist-places';
  static String managerTouristPlace(String id) => '/admin/tourist-places/$id';
  static String managerTouristPlaceStatus(String id) =>
      '/admin/tourist-places/$id/status';
  static const String managerTourInquiries = '/admin/tour-inquiries';
  static String managerTourInquiry(String id) => '/admin/tour-inquiries/$id';
  static String managerTourInquiryStatus(String id) =>
      '/admin/tour-inquiries/$id/status';
  static const String managerMessages = '/admin/messages';
  static String managerMessage(String id) => '/admin/messages/$id';
  static String managerMessageRead(String id) => '/admin/messages/$id/read';
  static const String managerCountries = '/admin/countries';
  static const String managerAdminTeam = '/admin/team';
  static String managerAdminPermissions(String id) =>
      '/admin/team/$id/permissions';
  static const String managerFlightBookings = '/admin/flight-bookings';
  static String managerFlightBooking(String id) => '/admin/flight-bookings/$id';
  static const String managerCarListings = '/admin/car-listings';
  static String managerCarListing(String id) => '/admin/car-listings/$id';
  static String managerCarListingDecision(String id) =>
      '/admin/car-listings/$id/decision';
  static const String managerHotelListings = '/admin/hotel-listings';
  static String managerHotelListing(String id) => '/admin/hotel-listings/$id';
  static String managerHotelListingDecision(String id) =>
      '/admin/hotel-listings/$id/decision';

  // Seller Hotels endpoints
  // TODO(backend): confirm hotels endpoints.
  static const String hotels = '/seller/hotels';
  static String hotel(String id) => '/seller/hotels/$id';
  static String restoreHotel(String id) => '/seller/hotels/$id/restore';
  static const String hotelsInventory = '/seller/hotels/inventory';

  // Seller Cars endpoints
  // TODO(backend): confirm cars endpoints.
  static const String cars = '/seller/cars';
  static String car(String id) => '/seller/cars/$id';
  static String restoreCar(String id) => '/seller/cars/$id/restore';

  // TODO(backend): confirm booking / rental requests endpoints.
  static const String hotelRequests = '/seller/requests/hotels';
  static const String carRequests = '/seller/requests/cars';
  static String acceptHotelRequest(String id) =>
      '/seller/requests/hotels/$id/accept';
  static String rejectHotelRequest(String id) =>
      '/seller/requests/hotels/$id/reject';
  static String acceptCarRequest(String id) =>
      '/seller/requests/cars/$id/accept';
  static String rejectCarRequest(String id) =>
      '/seller/requests/cars/$id/reject';
}
