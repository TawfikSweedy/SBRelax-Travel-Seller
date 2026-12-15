// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Sb Relax And Travel Seller';

  @override
  String get retry => 'Retry';

  @override
  String get errorTitle => 'Something went wrong';

  @override
  String get requiredField => 'This field is required';

  @override
  String get searchPlaceholder => 'Search...';

  @override
  String get loadFailed => 'Failed to load data';

  @override
  String get unknown => 'Unknown';

  @override
  String get notAvailable => 'Not available';

  @override
  String get submit => 'Submit';

  @override
  String get routeErrorMessage => 'Unable to open this page.';

  @override
  String get tabHome => 'Home';

  @override
  String get tabOrders => 'Orders';

  @override
  String get tabMore => 'More';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'Arabic';

  @override
  String get signInTitle => 'Sign In';

  @override
  String get signInAgentSubtitle =>
      'Welcome back! Sign in to manage your hotels, cars and requests.';

  @override
  String get signInManagerSubtitle =>
      'Welcome back! Sign in to manage your company and agents.';

  @override
  String get roleAgent => 'Agent';

  @override
  String get roleManager => 'Manager';

  @override
  String get emailAddressLabel => 'Email Address';

  @override
  String get emailHint => 'name@domain.com';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get forgotPasswordLink => 'Forgot Password?';

  @override
  String get signInButton => 'Sign In';

  @override
  String get dontHaveAccount => 'Don’t have an account?';

  @override
  String get registerLink => 'Register';

  @override
  String get createAccountTitle => 'Create Account';

  @override
  String get createAccountSubtitle =>
      'Register as an SB Relax agent to list your hotels and cars.';

  @override
  String get agentAccountBadge => 'Agent Account';

  @override
  String get firstNameLabel => 'First Name';

  @override
  String get firstNameHint => 'First Name';

  @override
  String get lastNameLabel => 'Last Name';

  @override
  String get lastNameHint => 'Last Name';

  @override
  String get companyNameLabel => 'Company Name';

  @override
  String get companyNameHint => 'Company Name';

  @override
  String get phoneNumberLabel => 'Phone Number';

  @override
  String get phoneNumberHint => 'Phone Number';

  @override
  String get confirmPasswordLabel => 'Confirm Password';

  @override
  String get confirmPasswordHint => 'Re-enter Password';

  @override
  String get createAccountButton => 'Create Account';

  @override
  String get alreadyHaveAccount => 'You have an account?';

  @override
  String get loginLink => 'Login';

  @override
  String get verifyEmailAppBarTitle => 'Verify Email';

  @override
  String get verifyYourEmailTitle => 'Verify Your Email';

  @override
  String verifyEmailSubtitle(String email) {
    return 'Enter the 4-digit verification code sent to $email';
  }

  @override
  String get verifyButton => 'Verify';

  @override
  String get didntReceiveCode => 'Didn\'t receive a code?';

  @override
  String get resendCodeLink => 'Resend Code';

  @override
  String resendAvailableIn(String time) {
    return 'Resend available in $time';
  }

  @override
  String get invalidVerificationCode =>
      'Invalid code. Please check and try again.';

  @override
  String get otpResentSuccess => 'Verification code resent.';

  @override
  String get forgotPasswordAppBarTitle => 'Forgot Password';

  @override
  String get resetYourPasswordTitle => 'Reset your password';

  @override
  String get forgotPasswordSubtitle =>
      'Enter the email linked to your account and we’ll send you a 4-digit code.';

  @override
  String get sendCodeButton => 'Send Code';

  @override
  String get backToSignIn => 'Back to Sign In';

  @override
  String get verifyCodeAppBarTitle => 'Verify Code';

  @override
  String get checkYourEmailTitle => 'Check your email';

  @override
  String get newPasswordAppBarTitle => 'New Password';

  @override
  String get createNewPasswordTitle => 'Create a new password';

  @override
  String get newPasswordLabel => 'New Password';

  @override
  String get newPasswordHint => 'Enter new password';

  @override
  String get confirmNewPasswordHint => 'Re-enter new password';

  @override
  String get updatePasswordButton => 'Update Password';

  @override
  String get passwordUpdatedTitle => 'Password updated';

  @override
  String get passwordUpdatedSubtitle =>
      'Your password was changed successfully. Sign in with your new password.';

  @override
  String get invalidEmailError => 'Please enter a valid email address.';

  @override
  String get passwordTooShortError => 'Password must be at least 6 characters.';

  @override
  String get passwordsDoNotMatchError => 'Passwords do not match.';

  @override
  String get tabHotels => 'Hotels';

  @override
  String get tabCars => 'Cars';

  @override
  String get tabRequests => 'Requests';

  @override
  String get signOutButton => 'Sign Out';

  @override
  String get brandNameUpper => 'SB RELAX';

  @override
  String get agentWorkspaceLabel => 'AGENT WORKSPACE';

  @override
  String get liveAgentSystem => 'Live Agent System';

  @override
  String get verifiedPartnerAccount => 'Verified Partner Account';

  @override
  String welcomeBackName(String name) {
    return 'Welcome back, $name';
  }

  @override
  String get homeHeroSubtitle =>
      'Real-time overview of your hotels, vehicles, bookings, and approval decisions across the SB Relax network.';

  @override
  String get addHotelButton => 'Add Hotel';

  @override
  String get addCarButton => 'Add Car';

  @override
  String get carRentalActivityLabel => 'CAR RENTAL ACTIVITY';

  @override
  String get fleetSummaryTitle => 'Fleet & Rental Request Summary';

  @override
  String get fleetSummarySubtitle =>
      'Every figure is calculated from your account’s vehicles and real customer requests only.';

  @override
  String get manageCarRequestsButton => 'Manage Car Requests';

  @override
  String get totalVehiclesMini => 'Total vehicles';

  @override
  String get approvedVehiclesMini => 'Approved vehicles';

  @override
  String get rentalRequestsMini => 'Rental requests';

  @override
  String get needReviewMini => 'Need review';

  @override
  String get confirmedCompletedMini => 'Confirmed / completed';

  @override
  String get confirmedValueMini => 'Confirmed request value';

  @override
  String get statTotalVehicles => 'Total Vehicles';

  @override
  String get statApprovedVehicles => 'Approved Vehicles';

  @override
  String get statTotalHotels => 'Total Hotels';

  @override
  String get statApprovedStays => 'Approved Stays';

  @override
  String get statUnderReview => 'Under Review';

  @override
  String get statCustomerViews => 'Customer Views';

  @override
  String get statGuestReviews => 'Guest Reviews';

  @override
  String get statArchived => 'Archived';

  @override
  String get agentProfileVerificationTitle => 'Agent Profile & Verification';

  @override
  String get statusActive => 'Active';

  @override
  String get statusInactive => 'Inactive';

  @override
  String get fullNameLabel => 'Full Name';

  @override
  String get memberSinceLabel => 'Member Since';

  @override
  String get portfolioReadinessTitle => 'Portfolio Readiness';

  @override
  String get portfolioReadinessSubtitle =>
      'Percentage of your submitted stays currently approved and visible to customers.';

  @override
  String get liveStaysLabel => 'Live Stays';

  @override
  String get pendingLabel => 'Pending';

  @override
  String get totalLabel => 'Total';

  @override
  String get goToManageHotelsButton => 'Go to Manage Hotels';

  @override
  String get recentHotelListingsTitle => 'Recent Hotel Listings';

  @override
  String get recentHotelListingsSubtitle =>
      'Latest stays submitted or updated by your account.';

  @override
  String get viewAllStays => 'View All Stays';

  @override
  String get noRecentListings => 'No recent hotel listings yet.';

  @override
  String get statusApproved => 'Approved';

  @override
  String get statusUnderReview => 'Under Review';

  @override
  String get statusRejected => 'Rejected';

  @override
  String get administrationNotePrefix => 'Administration note:';

  @override
  String get manageHotelsTitle => 'Manage Hotels';

  @override
  String get hotelsPortfolioTab => 'Manage Hotel Portfolio';

  @override
  String get hotelsInventoryTab => 'Live Room Inventory & Stock';

  @override
  String get liveSyncTag => 'Live Sync';

  @override
  String get hotelsPortfolioSubtitle =>
      'Full control of your hotel records, photos, amenities, pricing, and live approval status.';

  @override
  String get addNewHotelButton => 'Add New Hotel';

  @override
  String get hotelsSearchHint => 'Search by name, city or reference...';

  @override
  String get filterAll => 'All';

  @override
  String get statusSubmitted => 'Submitted';

  @override
  String get statusArchived => 'Archived';

  @override
  String get editButton => 'Edit';

  @override
  String get viewDetailsButton => 'View Details';

  @override
  String get restoreButton => 'Restore';

  @override
  String priceUsd(String price) {
    return '$price USD';
  }

  @override
  String get noHotelsTitle => 'No hotels yet';

  @override
  String get noHotelsMessage =>
      'Add your first hotel and it will appear here after submission for review.';

  @override
  String get noMatchingHotelsTitle => 'No matching hotels';

  @override
  String get noMatchingHotelsMessage =>
      'Try a different search term or status filter.';

  @override
  String get roomInventoryManagerTitle => 'Room Inventory Manager';

  @override
  String get roomInventoryManagerSubtitle =>
      'Update available room counts across your hotels without triggering a re-review cycle';

  @override
  String inventoryHotelsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Hotels',
      one: '1 Hotel',
    );
    return '$_temp0';
  }

  @override
  String inventoryTotalRoomsCount(int count) {
    return '$count Total Rooms';
  }

  @override
  String get inventoryInfoNote =>
      'The system checks peak committed rooms on every upcoming night and prevents reducing inventory below them. Redistributing rooms while keeping the hotel total unchanged applies immediately; changing the hotel total requires admin review.';

  @override
  String get liveBadge => 'Live';

  @override
  String bookedTonight(int count) {
    return 'Booked tonight: $count';
  }

  @override
  String roomsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Rooms',
      one: '1 Room',
    );
    return '$_temp0';
  }

  @override
  String get totalRoomsLabel => 'Total rooms';

  @override
  String get saveInventoryButton => 'Save Inventory';

  @override
  String get noInventoryTitle => 'No room inventory yet';

  @override
  String get noInventoryMessage =>
      'Room types from your hotels will appear here once they are added.';

  @override
  String get inventorySavedMessage => 'Room inventory saved.';

  @override
  String get hotelRestoredMessage => 'Hotel restored and sent for review.';

  @override
  String get hotelDeletedMessage => 'Hotel removed.';

  @override
  String get comingSoonMessage => 'Coming soon.';

  @override
  String get detailsTitle => 'Details';

  @override
  String get deleteHotelButton => 'Delete Hotel';

  @override
  String get perNightSuffix => ' / Night';

  @override
  String get viewReviewsLink => 'View';

  @override
  String get popularFacilitiesTitle => 'Most Popular Facilities';

  @override
  String get locationTitle => 'Location';

  @override
  String get descriptionTitle => 'Description';

  @override
  String get seeMore => 'See more';

  @override
  String get seeLess => 'See less';

  @override
  String get editListingButton => 'Edit Listing';

  @override
  String get galleryMoreLabel => 'More';

  @override
  String get removeHotelTitle => 'Remove Hotel';

  @override
  String get removeHotelMessage =>
      'Are you sure you want to remove this hotel? This action can\'t be undone.';

  @override
  String get cancelButton => 'Cancel';

  @override
  String get confirmButton => 'Confirm';

  @override
  String get manageVehiclesTitle => 'Manage Vehicles';

  @override
  String get fleetManagementLabel => 'FLEET MANAGEMENT';

  @override
  String get myVehiclesTitle => 'My Vehicles';

  @override
  String get myVehiclesSubtitle =>
      'Every vehicle you submitted and its current approval status.';

  @override
  String get addVehicleButton => 'Add Vehicle';

  @override
  String get statTotal => 'Total';

  @override
  String get statPending => 'Pending';

  @override
  String get filterAllStatuses => 'All statuses';

  @override
  String get carsSearchHint => 'Search by model, city or reference...';

  @override
  String vehiclesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vehicles',
      one: '1 vehicle',
    );
    return '$_temp0';
  }

  @override
  String get noVehiclesTitle => 'No vehicles found';

  @override
  String get noVehiclesMessage =>
      'Add your first vehicle or change the filters.';

  @override
  String seatsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Seats',
      one: '1 Seat',
    );
    return '$_temp0';
  }

  @override
  String get transmissionAutomatic => 'Automatic';

  @override
  String get transmissionManual => 'Manual';

  @override
  String get fuelPetrol => 'Petrol';

  @override
  String get fuelDiesel => 'Diesel';

  @override
  String get fuelHybrid => 'Hybrid';

  @override
  String get fuelElectric => 'Electric';

  @override
  String get perDaySuffix => ' / Day';

  @override
  String get supplierInfoTitle => 'Supplier Info';

  @override
  String get deleteCarButton => 'Delete Car';

  @override
  String get removeCarTitle => 'Remove Car';

  @override
  String get removeCarMessage =>
      'Are you sure you want to remove this car? This action can\'t be undone.';

  @override
  String get carDeletedMessage => 'Car removed.';

  @override
  String get carRestoredMessage => 'Car restored and sent for review.';

  @override
  String get airConditioningFeature => 'Air conditioning';

  @override
  String checkedBagsFeature(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count checked bags',
      one: '1 checked bag',
    );
    return '$_temp0';
  }

  @override
  String mileagePerRentalFeature(int km) {
    return '$km km per rental';
  }

  @override
  String get unlimitedMileageFeature => 'Unlimited mileage';

  @override
  String get filterVehiclesTitle => 'Filter vehicles';

  @override
  String get transmissionLabel => 'Transmission';

  @override
  String get fuelTypeLabel => 'Fuel type';

  @override
  String get filterAny => 'Any';

  @override
  String get resetFiltersButton => 'Reset';

  @override
  String get applyFiltersButton => 'Apply';

  @override
  String get addHotelTitle => 'Add Hotel';

  @override
  String get editHotelTitle => 'Edit Hotel';

  @override
  String get stepBasicInfo => 'Basic Info';

  @override
  String get stepHotelDetails => 'Hotel Details';

  @override
  String get stepRoomDetails => 'Room Details';

  @override
  String get stepHotelPhotos => 'Hotel Photos';

  @override
  String get verifiedPartnerTitle => 'Verified Partner Account';

  @override
  String get hotelNameLabel => 'Hotel Name';

  @override
  String get hotelNameHint => 'Enter Hotel Name';

  @override
  String get hotelDescriptionHint => 'Hotel description...';

  @override
  String get dailyPriceLabel => 'Daily Price';

  @override
  String get priceHint => '00.00';

  @override
  String get mapLocationLabel => 'Select your location on map';

  @override
  String get setLocationHint => 'Tap the map to set the hotel location';

  @override
  String get hotelLocationTitle => 'Hotel location';

  @override
  String get cityLabel => 'City';

  @override
  String get cityHint => 'e.g. Amman';

  @override
  String get countryLabel => 'Country';

  @override
  String get countryHint => 'e.g. Jordan';

  @override
  String get fullAddressLabel => 'Full address';

  @override
  String get fullAddressHint => 'Street, area, building...';

  @override
  String get saveButton => 'Save';

  @override
  String get hotelInfoTitle => 'Enter Hotel information';

  @override
  String get poolLabel => 'Pool';

  @override
  String get poolPrivate => 'Private';

  @override
  String get poolOutdoor => 'Outdoor';

  @override
  String get beachfrontLabel => 'Beachfront';

  @override
  String get privateBeachLabel => 'Private Beach Area';

  @override
  String get yesLabel => 'Yes';

  @override
  String get noLabel => 'No';

  @override
  String get facilitiesServicesTitle => 'Hotel facilities & services';

  @override
  String get totalRoomsCapacityLabel => 'Total Rooms in Hotel / Capacity';

  @override
  String get quickPresetsLabel => 'Quick Presets:';

  @override
  String get roomDetailsLabel => 'Room Details';

  @override
  String get roomsOfTypeLabel => 'Rooms of this type';

  @override
  String get maxGuestsLabel => 'Max Guests';

  @override
  String guestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Guests',
      one: '1 Guest',
    );
    return '$_temp0';
  }

  @override
  String get chooseRoomTypeHint =>
      'Pick the room types your hotel offers from the presets above.';

  @override
  String get uploadPhotosTitle => 'Upload Hotel photos';

  @override
  String get attachPhotosLabel =>
      'Attach clear and high quality photos for your Hotel';

  @override
  String selectPhotosHint(int count) {
    return 'Select at least $count photos';
  }

  @override
  String photosSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photos selected',
      one: '1 photo selected',
    );
    return '$_temp0';
  }

  @override
  String get backButton => 'Back';

  @override
  String get nextButton => 'Next';

  @override
  String get submitButton => 'Submit';

  @override
  String get hotelUnderReviewTitle => 'Your Hotel Under Review';

  @override
  String get hotelUnderReviewMessage =>
      'Thank you! Your hotel has been successfully submitted. Our specialist team will contact you within 24-48 hours with the next steps.';

  @override
  String get hotelChangesSentTitle => 'Changes Sent for Review';

  @override
  String get hotelChangesSentMessage =>
      'Thank you! Your changes have been submitted. Our specialist team will review them within 24-48 hours.';

  @override
  String get closeButton => 'Close';

  @override
  String get submitAnotherButton => 'Submit Another';

  @override
  String get priceInvalidError => 'Enter a price greater than 0';

  @override
  String get locationRequiredError => 'Set the hotel location';

  @override
  String get roomTypeRequiredError => 'Choose at least one room type';

  @override
  String roomsExceedCapacityError(int count) {
    return 'Rooms of all types ($count) are more than the hotel capacity';
  }

  @override
  String minPhotosError(int count) {
    return 'Add at least $count photos';
  }

  @override
  String get roomTypeBookedError =>
      'This room type has bookings tonight, so it can\'t be removed.';

  @override
  String get pickPhotosError => 'Couldn\'t open your photos. Please try again.';

  @override
  String get addCarTitle => 'Add Car';

  @override
  String get editCarTitle => 'Edit Car';

  @override
  String get stepPartnerInfo => 'Partner Info';

  @override
  String get stepSpecsPricing => 'Specs & Pricing';

  @override
  String get stepOfficialDocs => 'Official Docs';

  @override
  String get stepCarPhotos => 'Car Photos';

  @override
  String get partnerDetailsTitle => 'Enter your accurate personal details';

  @override
  String get fleetPartnershipTitle => 'Verified Fleet Partnership';

  @override
  String get fleetPartnershipMessage =>
      'All registered fleet vehicles undergo a quick quality review before listing.';

  @override
  String get carSpecsTitle => 'Vehicle Specs, Pricing & Rental Terms';

  @override
  String get carIdentitySection => 'Car Brand, Model & Year';

  @override
  String get carBrandLabel => 'Brand / Make';

  @override
  String get carModelLabel => 'Model';

  @override
  String get carYearLabel => 'Year';

  @override
  String get selectHint => 'Select';

  @override
  String get chooseBrandFirstHint => 'Choose the brand first';

  @override
  String get carDisplayTitleLabel => 'Full Car Display Title:';

  @override
  String get vehicleCategoryLabel => 'Vehicle Category';

  @override
  String get carDescriptionHint => 'Car description...';

  @override
  String get technicalSpecsSection =>
      'Technical Specs, Drivetrain & Capacities';

  @override
  String get doorsLabel => 'Number of Doors';

  @override
  String get seatsLabel => 'Number of Seats';

  @override
  String get driveSystemLabel => 'Drive System';

  @override
  String get driveAwd => 'AWD (4MATIC)';

  @override
  String get driveFwd => 'FWD';

  @override
  String get driveRwd => 'RWD';

  @override
  String get luggageCapacityLabel => 'Luggage Capacity';

  @override
  String get largeSuitcasesLabel => 'Large Suitcases';

  @override
  String get smallBagsLabel => 'Small / Cabin Bags';

  @override
  String get fuelPowerTypeLabel => 'Fuel / Power Type';

  @override
  String get featuresSection => 'Features & Luxury Equipment';

  @override
  String get pricingSection => 'Pricing & Financial Terms';

  @override
  String get dailyRentalPriceLabel => 'Daily Rental Price';

  @override
  String get longTermDiscountsLabel => 'Long-Term Rental Discounts (Optional)';

  @override
  String get weeklyDiscountLabel => 'Weekly Discount (7+ Days)';

  @override
  String get monthlyDiscountLabel => 'Monthly Discount (30+ Days)';

  @override
  String get percentHint => 'e.g. 10';

  @override
  String get percentInvalidError => 'Enter a percentage from 0 to 99';

  @override
  String get securityDepositLabel => 'Refundable Security Deposit';

  @override
  String get depositRequiredOption => 'Security Deposit Required';

  @override
  String get noDepositOption => 'No Deposit Required';

  @override
  String get depositAmountLabel => 'Deposit Amount (USD)';

  @override
  String get refundMethodLabel => 'Refund Method';

  @override
  String get refundTimelineLabel => 'Refund Timeline';

  @override
  String get mileageLimitLabel => 'Daily Mileage Limit';

  @override
  String get unlimitedKmOption => 'Unlimited KM';

  @override
  String get limitedKmOption => 'Limited Daily KM';

  @override
  String get kmPerDayHint => 'KM per day';

  @override
  String get amountInvalidError => 'Enter a number above 0';

  @override
  String get chauffeurSection => 'Chauffeur & Driver Options';

  @override
  String get selfDriveOption => 'Self-Driver Only';

  @override
  String get chauffeurOption => 'Chauffeur & Driver Available';

  @override
  String get handoverSection => 'Pick-up & Handover Points';

  @override
  String get deliveryFeeTypeLabel => 'Delivery Fee Type';

  @override
  String get carLocationLabel => 'Select your location on map';

  @override
  String get carLocationTitle => 'Car pick-up location';

  @override
  String get chooseOneError => 'Choose one option';

  @override
  String get pickupRequiredError => 'Choose at least one pick-up point';

  @override
  String get officialDocsTitle => 'Official documents';

  @override
  String get confidentialDocsTitle => 'Confidential Administration Documents';

  @override
  String get confidentialDocsMessage =>
      'Used solely by the SB Relax quality compliance team for vehicle verification.';

  @override
  String get registrationVinSection => 'Registration & VIN Identity';

  @override
  String get plateNumberLabel => 'Plate Number';

  @override
  String get plateNumberHint => 'e.g. ABC 1234';

  @override
  String get chassisNumberLabel => 'Chassis Number';

  @override
  String get chassisNumberHint => '17 Digit Number';

  @override
  String get chassisInvalidError =>
      'Enter the 17-character VIN (letters and digits)';

  @override
  String get registrationCardSection => 'Vehicle Registration Card';

  @override
  String get registrationExpiryLabel => 'Registration Expiry Date';

  @override
  String get dateHint => 'mm/dd/yy';

  @override
  String get registrationFrontLabel => 'Registration Front Side';

  @override
  String get uploadFrontHint => 'Upload front';

  @override
  String get registrationBackLabel => 'Registration Back Side';

  @override
  String get uploadBackHint => 'Upload back';

  @override
  String get insuranceSection => 'Vehicle Official Insurance Policy';

  @override
  String get insuranceTypeLabel => 'Insurance Type';

  @override
  String get insuranceCompanyLabel => 'Insurance Company';

  @override
  String get insuranceCompanyHint => 'Company name';

  @override
  String get insuranceExpiryLabel => 'Insurance Expiry Date';

  @override
  String get insurancePolicyLabel => 'Insurance Policy Document';

  @override
  String get uploadPolicyHint => 'Upload Insurance Policy';

  @override
  String get documentRequiredError => 'Upload this document';

  @override
  String get pickDocumentError => 'Couldn\'t open the file. Please try again.';

  @override
  String get uploadCarPhotosTitle => 'Upload car photos';

  @override
  String get attachCarPhotosLabel =>
      'Attach clear and high quality photos for your car';

  @override
  String get carUnderReviewTitle => 'Your Car Under Review';

  @override
  String get carUnderReviewMessage =>
      'Thank you! Your car has been successfully submitted. Our specialist team will contact you within 24-48 hours with the next steps.';

  @override
  String get hotelBookingsTab => 'Hotel Bookings & Inquiries';

  @override
  String get carRequestsTab => 'Car Rental Requests';

  @override
  String get statTotalInquiries => 'Total Inquiries';

  @override
  String get statNewInquiries => 'New Inquiries';

  @override
  String get statConfirmedStays => 'Confirmed Stays';

  @override
  String get statFollowedUp => 'Followed Up';

  @override
  String get statNew => 'New';

  @override
  String get statConfirmed => 'Confirmed';

  @override
  String get statValue => 'Value';

  @override
  String get carRequestsLabel => 'CAR RENTAL MANAGEMENT';

  @override
  String get carRequestsTitle => 'Your Car Rental Requests';

  @override
  String get carRequestsSubtitle =>
      'Real requests for vehicles owned by your account, with secure status and private-document management.';

  @override
  String get hotelRequestsSearchHint =>
      'Search by guest, hotel or booking ID...';

  @override
  String get carRequestsSearchHint =>
      'Search by customer, car or request ID...';

  @override
  String get filterAllRequests => 'All Requests';

  @override
  String get hotelFilterPending => 'New Request (Pending)';

  @override
  String get hotelFilterContacted => 'Customer Contacted';

  @override
  String get hotelFilterConfirmed => 'Confirmed & Approved';

  @override
  String get hotelFilterCancelled => 'Cancelled by Guest';

  @override
  String get hotelFilterCompleted => 'Closed / Completed';

  @override
  String get carFilterPending => 'New request';

  @override
  String get requestStatusNew => 'New Request';

  @override
  String get requestStatusContacted => 'Contacted';

  @override
  String get requestStatusConfirmed => 'Confirmed';

  @override
  String get requestStatusCancelled => 'Cancelled';

  @override
  String get requestStatusCompleted => 'Completed';

  @override
  String get timeJustNow => 'Just now';

  @override
  String get timeYesterday => 'Yesterday';

  @override
  String get handoverAirport => 'Airport pick-up';

  @override
  String get handoverBranch => 'Office pick-up';

  @override
  String get handoverDelivery => 'Hotel delivery';

  @override
  String get noRequestsTitle => 'No requests here';

  @override
  String get noRequestsMessage =>
      'New booking requests and their updates will show up here.';

  @override
  String get sortRequestsTitle => 'Sort requests';

  @override
  String get sortNewest => 'Newest first';

  @override
  String get sortOldest => 'Oldest first';

  @override
  String get sortHighestTotal => 'Highest total';

  @override
  String get rejectButton => 'Reject';

  @override
  String get acceptButton => 'Accept';

  @override
  String get acceptRequestButton => 'Accept Request';

  @override
  String get bookingDetailsTitle => 'Booking Details';

  @override
  String get requestDetailsTitle => 'Request Details';

  @override
  String get callButton => 'Call';

  @override
  String get whatsappButton => 'WhatsApp';

  @override
  String get emailButton => 'Email';

  @override
  String get stayDetailsTitle => 'Stay Details';

  @override
  String get checkInLabel => 'Check-in';

  @override
  String get checkOutLabel => 'Check-out';

  @override
  String get durationLabel => 'Duration';

  @override
  String get guestsLabel => 'Guests';

  @override
  String get roomsLabel => 'Rooms';

  @override
  String get guestInfoTitle => 'Guest Information';

  @override
  String get customerInfoTitle => 'Customer Information';

  @override
  String get fullNameRowLabel => 'Full name';

  @override
  String get phoneRowLabel => 'Phone';

  @override
  String get emailRowLabel => 'Email';

  @override
  String get nationalityLabel => 'Nationality:';

  @override
  String get ageLabel => 'Age';

  @override
  String get specialRequestsTitle => 'Special Requests';

  @override
  String get priceSummaryTitle => 'Price Summary';

  @override
  String get taxesFeesLabel => 'Taxes & fees';

  @override
  String get includedLabel => 'Included';

  @override
  String get notIncludedLabel => 'Not included';

  @override
  String get securityDepositRowLabel => 'Security deposit';

  @override
  String get statusTimelineTitle => 'Status Timeline';

  @override
  String get timelineReceived => 'Request received';

  @override
  String get timelineContacted => 'Customer contacted';

  @override
  String get timelineConfirmed => 'Confirmed & approved';

  @override
  String get timelineCompleted => 'Completed';

  @override
  String get timelineRejected => 'Rejected';

  @override
  String get timelineCancelled => 'Cancelled by guest';

  @override
  String get timelinePending => 'Pending';

  @override
  String get rentalDetailsTitle => 'Rental Details';

  @override
  String get pickupLabel => 'Pick-up';

  @override
  String get dropoffLabel => 'Drop-off';

  @override
  String get pickupLocationLabel => 'Pick-up location';

  @override
  String get withDriverLabel => 'With driver';

  @override
  String get customerDocumentsTitle => 'Customer Documents';

  @override
  String get documentVerified => 'Verified';

  @override
  String get documentNotVerified => 'Not verified yet';

  @override
  String get acceptBookingTitle => 'Accept this booking?';

  @override
  String get acceptRentalTitle => 'Accept this request?';

  @override
  String get noteToGuestLabel => 'Note to guest (optional)';

  @override
  String get noteToGuestHint => 'e.g. Looking forward to hosting you!';

  @override
  String get noteToCustomerLabel => 'Note to customer (optional)';

  @override
  String get noteToCustomerHint => 'e.g. Pick-up details, contact person...';

  @override
  String get rejectBookingTitle => 'Reject this booking?';

  @override
  String get rejectRentalTitle => 'Reject this request?';

  @override
  String get rejectReasonMessage =>
      'Choose a reason. The customer will be notified.';

  @override
  String get rejectMessageHint => 'Add a message (optional)';

  @override
  String get requestAcceptedMessage =>
      'Request accepted. The customer has been notified.';

  @override
  String get requestRejectedMessage =>
      'Request rejected. The customer has been notified.';

  @override
  String get openLinkError => 'Couldn\'t open this. Please try again.';

  @override
  String requestsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count requests',
      one: '1 request',
    );
    return '$_temp0';
  }

  @override
  String minutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count min ago',
      one: '1 min ago',
    );
    return '$_temp0';
  }

  @override
  String hoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count h ago',
      one: '1 h ago',
    );
    return '$_temp0';
  }

  @override
  String daysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String nightsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nights',
      one: '1 night',
    );
    return '$_temp0';
  }

  @override
  String daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String adultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Adults',
      one: '1 Adult',
    );
    return '$_temp0';
  }

  @override
  String childrenCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Children',
      one: '1 Child',
    );
    return '$_temp0';
  }

  @override
  String ageYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count years',
      one: '1 year',
    );
    return '$_temp0';
  }

  @override
  String receivedAgo(String time) {
    return 'Received $time';
  }

  @override
  String refundableAmount(String amount) {
    return '$amount (refundable)';
  }

  @override
  String acceptBookingMessage(String name, String hotel, String dates) {
    return '$name will be notified that the stay at $hotel ($dates) is confirmed.';
  }

  @override
  String acceptRentalMessage(String name, String car, String dates) {
    return '$name will be notified that the $car is reserved for $dates.';
  }

  @override
  String get moreTitle => 'More';

  @override
  String get verifiedPartnerLabel => 'Verified Partner';

  @override
  String get yourAccountSection => 'Your Account';

  @override
  String get businessSection => 'Business';

  @override
  String get moreInfoSection => 'More Info';

  @override
  String get yourProfileItem => 'Your Profile';

  @override
  String get changePasswordItem => 'Change Password';

  @override
  String get notificationsItem => 'Notifications';

  @override
  String get languageItem => 'Language';

  @override
  String get addCarForRentItem => 'Add Car For Rent';

  @override
  String get earningsWalletItem => 'Earnings & Wallet';

  @override
  String get supportDeskItem => 'Support Desk';

  @override
  String get soonBadge => 'Soon';

  @override
  String get aboutUsItem => 'About Us';

  @override
  String get contactUsItem => 'Contact Us';

  @override
  String get supportItem => 'Support';

  @override
  String get shareAppItem => 'Share App';

  @override
  String get termsPrivacyItem => 'Terms & Privacy';

  @override
  String get logOutButton => 'Log Out';

  @override
  String get logOutTitle => 'Log out?';

  @override
  String get logOutMessage =>
      'Are you sure you want to log out of your agent account?';

  @override
  String appVersion(String version) {
    return 'Version $version';
  }

  @override
  String shareAppMessage(String url) {
    return 'Manage your hotels and rental cars with SB Relax & Travel Seller: $url';
  }

  @override
  String get chooseLanguageTitle => 'Choose Language';

  @override
  String get profileTitle => 'Profile';

  @override
  String get accountInfoTitle => 'Account Information';

  @override
  String get emailLabel => 'Email';

  @override
  String get phoneLabel => 'Phone';

  @override
  String get phoneInvalidError => 'Please enter a valid phone number.';

  @override
  String get profileSavedMessage => 'Your profile has been updated.';

  @override
  String get profileUnchangedMessage =>
      'Nothing to save. Your details are unchanged.';

  @override
  String get emailVerifiedMessage =>
      'Your email has been verified and updated.';

  @override
  String get codeResentMessage => 'A new code has been sent to your email.';

  @override
  String verifyNewEmailSubtitle(String email) {
    return 'Enter the 4-digit verification code sent to $email.';
  }

  @override
  String get profileLoadError => 'We couldn\'t load your profile.';

  @override
  String get changePasswordTitle => 'Change Password';

  @override
  String get changePasswordSubtitle =>
      'Use at least 6 characters. Avoid reusing a password from another site.';

  @override
  String get currentPasswordLabel => 'Current Password';

  @override
  String get currentPasswordHint => 'Enter current password';

  @override
  String get samePasswordError =>
      'The new password must be different from the current one.';

  @override
  String get passwordChangedMessage => 'Your password has been changed.';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String get notificationsSubtitle =>
      'Choose which updates you want to receive on this device.';

  @override
  String get notifyBookingRequests => 'Hotel booking requests';

  @override
  String get notifyBookingRequestsHint => 'New bookings and guest inquiries';

  @override
  String get notifyRentalRequests => 'Car rental requests';

  @override
  String get notifyRentalRequestsHint =>
      'New rental requests and customer documents';

  @override
  String get notifyListingReviews => 'Listing review updates';

  @override
  String get notifyListingReviewsHint =>
      'When a hotel or car is approved or needs changes';

  @override
  String get notifyNews => 'News & offers';

  @override
  String get notifyNewsHint => 'Tips and updates from SB Relax Travel';

  @override
  String get aboutUsTitle => 'About Us';

  @override
  String get aboutIntroTitle =>
      'Your Trusted Partner in the Journey to Global Excellence';

  @override
  String get aboutIntroBody =>
      'At SB Relax Travel, we combine deep expertise with exceptional service to provide comprehensive solutions in travel, company formation, and visa processing, with an unwavering commitment to quality and reliability.';

  @override
  String get aboutMissionTitle => 'Our Mission';

  @override
  String get aboutMissionBody =>
      'To deliver exceptional travel and company formation services that exceed our clients\' expectations by simplifying complex procedures and providing continuous professional support ensuring their success and peace of mind at every step.';

  @override
  String get aboutVisionTitle => 'Our Vision';

  @override
  String get aboutVisionBody =>
      'To be the premier, globally trusted destination for individuals and businesses seeking reliable travel and investment solutions, and to set new standards of excellence in delivering tourism and commercial services.';

  @override
  String get aboutWhyTitle => 'Why Choose Us?';

  @override
  String get aboutWhyBody =>
      'We stand out by providing comprehensive services built on strong pillars that guarantee an unparalleled experience.';

  @override
  String get aboutTrustTitle => 'Trust & Reliability';

  @override
  String get aboutTrustBody =>
      'We adhere to the highest standards of transparency and integrity in all our dealings to ensure your rights and data security.';

  @override
  String get aboutExperienceTitle => 'Extensive Experience';

  @override
  String get aboutExperienceBody =>
      'A team of seasoned experts in processing tourism transactions and company formation to ensure swift execution.';

  @override
  String get aboutExcellenceTitle => 'Excellence in Service';

  @override
  String get aboutExcellenceBody =>
      'We are dedicated to delivering supreme quality and attention to the finest details to fulfill your needs with utmost professionalism.';

  @override
  String get aboutNetworkTitle => 'Global Network';

  @override
  String get aboutNetworkBody =>
      'Strong relationships and strategic partnerships in top global destinations to provide you with premium investment and tourism options.';

  @override
  String get supportTitle => 'Support';

  @override
  String get getInTouchTitle => 'Get in Touch';

  @override
  String get getInTouchSubtitle => 'We\'re Here to Help You 24/7';

  @override
  String get callUsLabel => 'Call Us';

  @override
  String get emailUsLabel => 'Email Us';

  @override
  String get websiteLabel => 'Website';

  @override
  String get workingHoursLabel => 'Working Hours';

  @override
  String get workingHoursWeekdays => 'Monday - Saturday: 08:00 AM - 08:00 PM';

  @override
  String get workingHoursSunday => 'Sunday: 09:00 AM - 05:00 PM';

  @override
  String get ourOfficesTitle => 'Our Offices';

  @override
  String get countryOman => 'Oman';

  @override
  String get countryRwanda => 'Rwanda';

  @override
  String get countryBurundi => 'Burundi';

  @override
  String get omanOffice => 'Oman Office';

  @override
  String get rwandaOffice => 'Rwanda Office';

  @override
  String get burundiOffice => 'Burundi Office';

  @override
  String get omanOfficeAddress => 'Muscat, Sultanate of Oman';

  @override
  String get rwandaOfficeAddress => 'Kigali, Rwanda';

  @override
  String get burundiOfficeAddress => 'Bujumbura, Burundi';

  @override
  String get contactUsTitle => 'Contact Us';

  @override
  String get contactUsSubtitle => 'Pick how you\'d like to reach our team.';

  @override
  String get callAction => 'Call';

  @override
  String get whatsAppAction => 'WhatsApp';

  @override
  String get termsTitle => 'Terms & Privacy';

  @override
  String termsUpdated(String date) {
    return 'Last updated: $date';
  }

  @override
  String get termsUseTitle => 'Using the seller app';

  @override
  String get termsUseBody =>
      'The app is for registered partners who list hotels and rental cars with SB Relax Travel. You are responsible for keeping your listings, prices and availability accurate, and for answering booking and rental requests on time.';

  @override
  String get termsListingsTitle => 'Listings and reviews';

  @override
  String get termsListingsBody =>
      'Every new listing or change is reviewed by our team before it goes live. We may ask for more documents, or decline a listing that does not meet our standards.';

  @override
  String get termsDataTitle => 'Your data';

  @override
  String get termsDataBody =>
      'We use your account details and documents only to verify your business, process bookings and contact you. Customer details shared with you must be used only for the related booking.';

  @override
  String get termsContactTitle => 'Questions';

  @override
  String termsContactBody(String email) {
    return 'For any question about these terms or your data, contact us at $email.';
  }

  @override
  String get sendMessageTitle => 'Send Us a Message';

  @override
  String get contactSupportTitle => '24/7 Support';

  @override
  String get contactSupportBody => 'We\'re always here for you';

  @override
  String get contactQuickTitle => 'Quick Response';

  @override
  String get contactQuickBody => 'We reply as soon as possible';

  @override
  String get contactTrustTitle => 'Trusted & Secure';

  @override
  String get contactTrustBody => 'Your satisfaction is our priority';

  @override
  String get yourNameLabel => 'Your Name';

  @override
  String get yourNameHint => 'Enter your name';

  @override
  String get yourEmailLabel => 'Your Email';

  @override
  String get yourEmailHint => 'Enter your email';

  @override
  String get yourPhoneLabel => 'Your Phone Number';

  @override
  String get yourPhoneHint => 'Enter your phone number';

  @override
  String get subjectLabel => 'Subject';

  @override
  String get subjectHint => 'Subject';

  @override
  String get yourMessageLabel => 'Your Message';

  @override
  String get yourMessageHint => 'Enter your message';

  @override
  String get sendButton => 'Send';

  @override
  String get messageSentMessage =>
      'Your message has been sent. We\'ll get back to you soon.';

  @override
  String get tabApprovals => 'Approvals';

  @override
  String get tabModules => 'Modules';

  @override
  String get tabMessages => 'Messages';

  @override
  String get adminPortalLabel => 'Admin Portal';

  @override
  String get superAdminRole => 'Super Admin';

  @override
  String get allCountries => 'All countries';

  @override
  String get adminControlPortalTitle => 'Admin Control Portal';

  @override
  String get adminPortalSubtitle =>
      'SB Relax Travel & Tourism Management System';

  @override
  String get pendingTasksTitle => 'Action Required (Pending Tasks)';

  @override
  String get pendingTasksMessage =>
      'You have applications paid by clients awaiting your official document review.';

  @override
  String get eVisasAwaitingReview => 'E-Visas Awaiting Review';

  @override
  String get companySetupsPending => 'Company Setups Pending';

  @override
  String get totalPendingLabel => 'TOTAL PENDING';

  @override
  String get todaysProfitLabel => 'TODAY\'S PROFIT';

  @override
  String get monthProfitLabel => 'THIS MONTH\'S PROFIT';

  @override
  String get totalSalesLabel => 'TOTAL SALES';

  @override
  String usdAmount(String amount) {
    return 'USD $amount';
  }

  @override
  String get recentFlightBookingsTitle => 'Recent Flight Bookings (API Status)';

  @override
  String flightApiActive(String provider) {
    return '$provider Active';
  }

  @override
  String flightApiInactive(String provider) {
    return '$provider Offline';
  }

  @override
  String get flightStatusConfirmed => 'CONFIRMED';

  @override
  String get flightStatusPending => 'PENDING';

  @override
  String get flightStatusExpired => 'EXPIRED';

  @override
  String get managerSectionComingSoon => 'This section is coming soon.';

  @override
  String get moduleFlightBookings => 'Flight Bookings';

  @override
  String get moduleEVisas => 'E-Visas';

  @override
  String get moduleBusinessSetup => 'Business Setup';

  @override
  String get moduleHotelListings => 'Hotel Listings';

  @override
  String get moduleCarListings => 'Car Listings';

  @override
  String get moduleTouristTrips => 'Tourist Trips';

  @override
  String get moduleMessages => 'Messages';

  @override
  String get moduleNewsletter => 'Newsletter';

  @override
  String get moduleRolesPermissions => 'Roles & Permissions';

  @override
  String get accessWriteReply => 'Write & Reply';

  @override
  String get accessRead => 'Read';

  @override
  String get targetCountryLabel => 'Target Country';

  @override
  String get passportLabel => 'Passport';

  @override
  String get submittedOnLabel => 'Submitted';

  @override
  String get proposedNameLabel => 'Proposed Name';

  @override
  String get altNamesLabel => 'Alt';

  @override
  String get packageLabel => 'Package';

  @override
  String get agentLabel => 'Agent';

  @override
  String get approvalSubmitted => 'Submitted';

  @override
  String get approvalUnderReview => 'Under Review';

  @override
  String get reviewButton => 'Review';

  @override
  String get viewManageButton => 'View & Manage';

  @override
  String submittedWithAge(String date, int days) {
    return '$date · ${days}d';
  }

  @override
  String get approvalApproved => 'Approved';

  @override
  String get approvalRejected => 'Rejected';

  @override
  String get approvalCancelled => 'Cancelled';

  @override
  String get statTotalApplications => 'Total Applications';

  @override
  String get statApprovedVisas => 'Approved Visas';

  @override
  String get statRejectedCancelled => 'Rejected / Cancelled';

  @override
  String get statSupportedCountries => 'Supported Countries';

  @override
  String get eVisaApplicationsTitle => 'Electronic Visa Applications';

  @override
  String get filterSortButton => 'Filter & Sort';

  @override
  String get applicationReviewCenterTitle => 'Application Review Center';

  @override
  String get digitalPassportLabel => 'DIGITAL PASSPORT';

  @override
  String get eVisaDeptLabel => 'E-VISA DEPT';

  @override
  String get fullNameCaps => 'FULL NAME';

  @override
  String get passportNoCaps => 'PASSPORT NO.';

  @override
  String get authorityCaps => 'AUTHORITY';

  @override
  String get dateOfBirthCaps => 'DATE OF BIRTH';

  @override
  String get dateOfExpiryCaps => 'DATE OF EXPIRY';

  @override
  String get travelContactDetailsTitle => 'TRAVEL & CONTACT DETAILS';

  @override
  String get destinationLabel => 'Destination';

  @override
  String get travelDateLabel => 'Travel Date';

  @override
  String get stayDurationLabel => 'Stay Duration';

  @override
  String get visitPurposeLabel => 'Visit Purpose';

  @override
  String get directContactLabel => 'Direct Contact Info';

  @override
  String get applicationDocumentsTitle => 'APPLICATION DOCUMENTS';

  @override
  String fileSizeKb(int size) {
    return '$size KB';
  }

  @override
  String get reviewVerificationTitle => 'REVIEW & VERIFICATION STATUS';

  @override
  String get setApplicationStatus => 'Set Application Status';

  @override
  String get reviewerNotesLabel => 'Official Reviewer Notes';

  @override
  String get applyDecisionButton => 'Apply Decision';

  @override
  String get decisionAppliedMessage => 'Decision applied.';

  @override
  String get documentPreviewUnavailable =>
      'Document preview isn\'t available yet.';

  @override
  String get activeBusinessSetupRequests => 'Active Business Setup Requests';

  @override
  String totalRequestsCount(int count) {
    return 'Total: $count requests';
  }

  @override
  String get manageCompanyRequestTitle => 'Manage Company Request';

  @override
  String referenceLabel(String reference) {
    return 'Ref: $reference';
  }

  @override
  String get dynamicFormDataTitle => 'Dynamic Form Data';

  @override
  String get noDynamicData => 'No dynamic data recorded for this application';

  @override
  String get companySetupTitle => 'Company Setup';

  @override
  String get proposedNamesCaps => 'PROPOSED NAMES';

  @override
  String get countryLegalEntityCaps => 'COUNTRY & LEGAL ENTITY';

  @override
  String get selectedPackageCaps => 'SELECTED PACKAGE';

  @override
  String get businessActivityCaps => 'BUSINESS ACTIVITY';

  @override
  String get registeredAddressCaps => 'REGISTERED ADDRESS';

  @override
  String get notAvailableValue => '(N/A)';

  @override
  String get capitalDetailsTitle => 'Capital Details';

  @override
  String get totalCapitalCaps => 'TOTAL CAPITAL';

  @override
  String get shareValueCaps => 'SHARE VALUE';

  @override
  String get sharesCountCaps => 'SHARES COUNT';

  @override
  String get agentOfferPricingTitle => 'Agent Offer & Request Pricing';

  @override
  String get agentCodeCaps => 'AGENT / CODE';

  @override
  String get basePriceCaps => 'BASE PRICE';

  @override
  String get discountCaps => 'DISCOUNT';

  @override
  String get finalTotalCaps => 'FINAL TOTAL';

  @override
  String amountWithCurrency(String amount, String currency) {
    return '$amount $currency';
  }

  @override
  String get partnersDirectorsTitle => 'Partners & Directors';

  @override
  String get ownershipLabel => 'Ownership:';

  @override
  String get emailColonLabel => 'Email:';

  @override
  String get phoneColonLabel => 'Phone:';

  @override
  String percentValue(String value) {
    return '$value%';
  }

  @override
  String get documentsVerificationTitle => 'Documents Verification';

  @override
  String documentOwner(String name) {
    return '($name)';
  }

  @override
  String get previewButton => 'Preview';

  @override
  String get advisorDecisionTitle => 'Advisor Decision';

  @override
  String get workflowStatusLabel => 'Workflow Status (System) *';

  @override
  String get workflowStatusHint =>
      'The system enum driving overview stats and dashboard pending counters.';

  @override
  String get approvedCompleted => 'Approved / Completed';

  @override
  String get customerStatusNoteTitle => 'Customer-Facing Status Note';

  @override
  String get customerStatusNoteHint =>
      'Optional free-text note shown to customer without hiding the workflow status.';

  @override
  String get advisorNotesLabel => 'Advisor Notes (Visible to Customer)';

  @override
  String get emailAttachmentTitle => 'Email an attachment to the customer';

  @override
  String get emailAttachmentHint =>
      'The file is sent only to the email stored on this request and is not saved on the server.';

  @override
  String get attachmentLabel => 'Attachment (PDF or image, up to 5MB)';

  @override
  String get emailSubjectLabel => 'Email subject (optional)';

  @override
  String get customerMessageLabel => 'Message to customer (optional)';

  @override
  String get sendAttachmentButton => 'Send attachment to customer';

  @override
  String get saveStatusButton => 'Save Status';

  @override
  String get statusSavedMessage => 'Status saved.';

  @override
  String get attachmentSentMessage => 'Attachment sent to the customer.';

  @override
  String get attachmentRequiredError => 'Choose a file to send.';

  @override
  String get attachmentTooLargeError => 'The file must be 5MB or smaller.';

  @override
  String get attachmentTypeError => 'Only PDF or image files can be sent.';

  @override
  String get agentAccountsTitle => 'Agent Accounts';

  @override
  String get agentAccountsSubtitle => 'New, active & suspended agent accounts';

  @override
  String get hotelListingsSubtitle => 'Review & publish properties';

  @override
  String get statNewApplications => 'New Applications';

  @override
  String newCountValue(int count) {
    return '$count new';
  }

  @override
  String get statApprovedActive => 'Approved & Active';

  @override
  String get statRejectedApplications => 'Rejected Applications';

  @override
  String get statAllAccounts => 'All Accounts';

  @override
  String get pendingAgentApplicationsTitle =>
      'New Agent Applications Pending Review';

  @override
  String accountsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '($count accounts)',
      one: '(1 account)',
    );
    return '$_temp0';
  }

  @override
  String itemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '($count items)',
      one: '(1 item)',
    );
    return '$_temp0';
  }

  @override
  String get statTotalListings => 'Total Listings';

  @override
  String get statNewSubmissions => 'New Submissions';

  @override
  String get hotelStatusNew => 'New';

  @override
  String get filterInReview => 'In Review';

  @override
  String get hotelListingApplicationsTitle => 'Hotel Listing Applications';

  @override
  String get contactWhatsAppLabel => 'Contact & WhatsApp';

  @override
  String get emailVerificationLabel => 'Email Verification';

  @override
  String get unverifiedValue => 'Unverified';

  @override
  String get verifiedValue => 'Verified';

  @override
  String get registrationAuditLabel => 'Registration & Audit';

  @override
  String get viewButton => 'View';

  @override
  String get approveAction => 'Approve';

  @override
  String get rejectAction => 'Reject';

  @override
  String get emailMustBeVerifiedHint => 'Email must be verified first';

  @override
  String get agentStatusPendingEmail => 'Pending Email';

  @override
  String get agentStatusPendingReview => 'Pending Review';

  @override
  String get agentStatusActive => 'Active';

  @override
  String get agentStatusSuspended => 'Suspended';

  @override
  String get locationLabel => 'Location';

  @override
  String get ownerContactLabel => 'Owner / Contact';

  @override
  String get submittedLabel => 'Submitted';

  @override
  String pricePerNight(String price) {
    return '$price / night';
  }

  @override
  String roomsLower(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rooms',
      one: '1 room',
    );
    return '$_temp0';
  }

  @override
  String guestsLower(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count guests',
      one: '1 guest',
    );
    return '$_temp0';
  }

  @override
  String registeredOn(String date) {
    return 'Registered: $date';
  }

  @override
  String get personalAgencyInfoTitle => 'Personal & Agency Info';

  @override
  String get agentNameLabel => 'Agent Name:';

  @override
  String get companyNameColonLabel => 'Company Name:';

  @override
  String get emailVerificationColonLabel => 'Email Verification:';

  @override
  String get accountIdLabel => 'Account ID:';

  @override
  String get notVerifiedValue => 'Not verified';

  @override
  String get chatWithAgentWhatsApp => 'Chat with Agent via WhatsApp';

  @override
  String get chatViaWhatsApp => 'Chat via WhatsApp';

  @override
  String get administrativeDecisionTitle => 'Administrative Decision';

  @override
  String get decisionApproveActivate => 'Approve & Activate';

  @override
  String get decisionApproveActivateHint =>
      'Grants full access to agent portal and listing hotels';

  @override
  String get decisionSuspendAccount => 'Suspend Account';

  @override
  String get decisionSuspendAccountHint =>
      'Temporarily disables agent access and notifies them';

  @override
  String get decisionReturnUnderReview => 'Return Under Review';

  @override
  String get decisionReturnUnderReviewHint =>
      'Keep on hold for further verification';

  @override
  String get decisionRejectApplication => 'Reject Application';

  @override
  String get decisionRejectApplicationHint =>
      'Reject with explanation sent via email';

  @override
  String get adminNotesRequiredLabel =>
      'Admin Notes or Reason (Required for rejection):';

  @override
  String get rejectionReasonRequiredError => 'Add a reason before rejecting.';

  @override
  String get emailNotVerifiedError =>
      'The agent must verify their email before approval.';

  @override
  String get emailCopiedMessage => 'Email copied.';

  @override
  String get copyEmailTooltip => 'Copy email';

  @override
  String get hotelDescriptionTitle => 'Hotel Description';

  @override
  String get locationAddressTitle => 'Location & Address';

  @override
  String addressWithCountry(String address, String country) {
    return '$address ($country)';
  }

  @override
  String latitudeValue(String value) {
    return 'Lat: $value';
  }

  @override
  String longitudeValue(String value) {
    return 'Lng: $value';
  }

  @override
  String get openInGoogleMaps => 'Open in Google Maps';

  @override
  String get roomsCapacityTypesTitle => 'Hotel Rooms Capacity & Types';

  @override
  String get totalRoomsCountLabel => 'Total Rooms Count:';

  @override
  String get primaryRoomTypeLabel => 'Primary Room Type:';

  @override
  String get roomTypesPricingLabel => 'Room Types & Individual Pricing:';

  @override
  String get primaryTag => 'PRIMARY';

  @override
  String get ownerInformationTitle => 'Owner Information';

  @override
  String get fullNameColonLabel => 'Full Name:';

  @override
  String get proposedPriceLabel => 'Proposed Price:';

  @override
  String get registeredAccountLabel => 'Registered Account:';

  @override
  String accountWithEmail(String name, String email) {
    return '$name ($email)';
  }

  @override
  String get decisionApprovePublish => 'Approve & Publish';

  @override
  String get decisionApprovePublishHint =>
      'Hotel will be approved and visible for booking';

  @override
  String get decisionPutUnderReview => 'Put Under Review';

  @override
  String get decisionPutUnderReviewHint =>
      'Keep on hold for clarification or owner edits';

  @override
  String get decisionRejectListing => 'Reject Listing';

  @override
  String get decisionRejectListingHint =>
      'Reject the hotel with explanation notes';

  @override
  String get adminCommentsOptionalLabel => 'Admin Comments & Notes (Optional)';

  @override
  String photoCounter(int current, int total) {
    return '$current / $total';
  }

  @override
  String get nothingToReview => 'Nothing to review here.';

  @override
  String get emailAddressColonLabel => 'Email Address:';

  @override
  String get phoneNumberColonLabel => 'Phone Number:';

  @override
  String get facilitiesAndServicesTitle => 'Facilities & Services';

  @override
  String get carListingsOverline => 'FLEET CONTROL';

  @override
  String get carListingRequestsTitle => 'Car listing requests';

  @override
  String get carListingRequestsSubtitle =>
      'Review vehicle data and private verification documents before publishing.';

  @override
  String get carSearchHint => 'Search reference, car, or agent...';

  @override
  String get priceLabel => 'Price';

  @override
  String get dateLabel => 'Date';

  @override
  String get vehicleSectionTitle => 'Vehicle';

  @override
  String get vinLabel => 'VIN';

  @override
  String get plateLabel => 'Plate';

  @override
  String get transmissionDriveLabel => 'Transmission / Drive';

  @override
  String get seatsDoorsLabel => 'Seats / Doors';

  @override
  String get fuelLabel => 'Fuel';

  @override
  String get agentAndContactTitle => 'Agent & contact';

  @override
  String get companyLabel => 'Company';

  @override
  String get nameLabel => 'Name';

  @override
  String get pricingAndTermsTitle => 'Pricing & terms';

  @override
  String get dailyLabel => 'Daily';

  @override
  String get depositLabel => 'Deposit';

  @override
  String get mileageLabel => 'Mileage';

  @override
  String get registrationAndInsuranceTitle => 'Registration & insurance';

  @override
  String get privateDocumentsTitle => 'Private documents — administration only';

  @override
  String get administrationDecisionTitle => 'Administration decision';

  @override
  String get adminNotesOrRejectionHint =>
      'Administration notes or rejection reason...';

  @override
  String get saveDecisionButton => 'Save decision';

  @override
  String get weeklyDiscountShortLabel => 'Weekly discount';

  @override
  String get monthlyDiscountShortLabel => 'Monthly discount';

  @override
  String get registrationExpiryShortLabel => 'Registration expiry';

  @override
  String get insuranceTypeShortLabel => 'Insurance type';

  @override
  String get insuranceCompanyShortLabel => 'Insurance company';

  @override
  String get insuranceExpiryShortLabel => 'Insurance expiry';

  @override
  String get statTotalBookings => 'Total Bookings';

  @override
  String get statIssuedTickets => 'Issued Tickets';

  @override
  String get statFlightRevenue => 'Flight Revenue';

  @override
  String get statCancellations => 'Cancellations';

  @override
  String get statActiveMarkups => 'Active Markups';

  @override
  String get activeFlightBookingsLogTitle => 'Active Flight Bookings Log';

  @override
  String get exportCsvButton => 'Export CSV';

  @override
  String get filterExpired => 'Expired';

  @override
  String get flightStatusCancelled => 'CANCELLED';

  @override
  String get customerLabel => 'Customer';

  @override
  String get eTicketNumberLabel => 'E-Ticket Number';

  @override
  String get flightAndRouteLabel => 'Flight & Route';

  @override
  String get paymentStatusLabel => 'Payment Status';

  @override
  String get notIssuedValue => 'Not issued';

  @override
  String get viewJourneyDetailsButton =>
      'View Full Journey & Passenger Details';

  @override
  String get nothingToExportMessage => 'No bookings to export.';

  @override
  String pnrTicketLine(String pnr, String ticketId) {
    return 'PNR: $pnr · Ticket ID: $ticketId';
  }

  @override
  String get journeyDetailsTitle => 'JOURNEY DETAILS';

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get nonStopLabel => 'Non-stop';

  @override
  String stopsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stops',
      one: '1 stop',
    );
    return '$_temp0';
  }

  @override
  String departFromAirport(String airport) {
    return 'Depart from $airport';
  }

  @override
  String arriveAtAirport(String airport) {
    return 'Arrive at $airport';
  }

  @override
  String flightDurationLine(String duration) {
    return 'Flight duration: $duration';
  }

  @override
  String get aircraftLabel => 'Aircraft';

  @override
  String get flightNumberLabel => 'Flight No.';

  @override
  String get cabinBaggageLabel => 'Cabin Baggage';

  @override
  String get checkedBaggageLabel => 'Checked Baggage';

  @override
  String get policiesConditionsTitle => 'POLICIES & CONDITIONS';

  @override
  String get flightChangePolicyLabel => 'Flight change policy';

  @override
  String get orderChangePolicyLabel => 'Order change policy';

  @override
  String get orderRefundPolicyLabel => 'Order refund policy';

  @override
  String get passengersTitle => 'PASSENGERS';

  @override
  String passengerAdult(int index) {
    return 'Adult $index';
  }

  @override
  String passengerChild(int index) {
    return 'Child $index';
  }

  @override
  String passengerInfant(int index) {
    return 'Infant $index';
  }

  @override
  String eTicketValue(String number) {
    return 'E-Ticket: $number';
  }

  @override
  String get dateOfBirthLabel => 'Date of birth';

  @override
  String get nationalityPassportLabel => 'Nationality / Passport';

  @override
  String get eMailLabel => 'E-mail';

  @override
  String get contactNumberLabel => 'Contact number';

  @override
  String get flightInformationTitle => 'Flight information';

  @override
  String flightSummaryLine(String airline, String origin, String destination,
      String date, String time) {
    return '$airline ($origin to $destination) on $date at $time';
  }

  @override
  String get fareDescriptionHeader => 'DESCRIPTION';

  @override
  String priceCurrencyHeader(String currency) {
    return 'PRICE ($currency)';
  }

  @override
  String get baseFareLabel => 'Base Fare';

  @override
  String totalPaidLabel(String currency) {
    return 'Total Paid ($currency)';
  }

  @override
  String get closeWindowButton => 'Close Window';

  @override
  String get fareTaxesGdsFeesLabel => 'Fare taxes & GDS fees';

  @override
  String get incomingMessagesTitle => 'Incoming Messages';

  @override
  String totalMessagesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Total: $count messages',
      one: 'Total: 1 message',
    );
    return '$_temp0';
  }

  @override
  String get filterUnread => 'Unread';

  @override
  String get filterRead => 'Read';

  @override
  String get markReadButton => 'Mark Read';

  @override
  String get noMessagesText => 'No messages here.';

  @override
  String get incomingMessageDetailsTitle => 'Incoming Message Details';

  @override
  String get senderCaps => 'SENDER';

  @override
  String get emailCaps => 'EMAIL';

  @override
  String get phoneCaps => 'PHONE';

  @override
  String get sentDateCaps => 'SENT DATE';

  @override
  String get subjectCaps => 'SUBJECT';

  @override
  String get messageContentCaps => 'MESSAGE CONTENT';

  @override
  String messageDateTime(String date, String time) {
    return '$date, $time';
  }

  @override
  String get replyViaEmailButton => 'Reply via Email';

  @override
  String get touristPlacesTab => 'Tourist Places & Trips';

  @override
  String get webTourBookingsTab => 'Web Tour Bookings & Inquiries';

  @override
  String get touristPlacesSubtitle =>
      'Manage tourist spots, activities & tickets';

  @override
  String get tourInquiriesSubtitle =>
      'Review & process customer inquiries from website';

  @override
  String get statTotalPlaces => 'Total Places';

  @override
  String get statActiveCountries => 'Active Countries';

  @override
  String get statFeaturedSpots => 'Featured Spots';

  @override
  String get statFreeEntry => 'Free Entry';

  @override
  String get countryCategoriesTitle => 'Country Categories';

  @override
  String get countryCategoriesHint => 'Select a country to filter attractions';

  @override
  String allCountriesCount(int count) {
    return 'All Countries $count';
  }

  @override
  String countryWithCount(String country, int count) {
    return '$country $count';
  }

  @override
  String get allCategoriesChip => 'All Categories';

  @override
  String get categoryMainAttraction => 'Main Attraction';

  @override
  String get categoryHistorical => 'Historical & Heritage';

  @override
  String get categoryNature => 'Nature & Landscape';

  @override
  String get categoryMainAttractionTag => 'MAIN ATTRACTION';

  @override
  String get categoryHistoricalTag => 'HISTORICAL';

  @override
  String get categoryNatureTag => 'NATURE';

  @override
  String get placesDirectoryTitle => 'Tourist Places & Trips Directory';

  @override
  String placesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '($count places)',
      one: '(1 place)',
    );
    return '$_temp0';
  }

  @override
  String get featuredChip => '⭐ Featured';

  @override
  String get countryCityLabel => 'Country & City';

  @override
  String get placeCategoryLabel => 'Category';

  @override
  String get ticketPriceLabel => 'Ticket Price';

  @override
  String get visitingHoursLabel => 'Visiting Hours';

  @override
  String durationLine(String duration) {
    return '⏱ $duration';
  }

  @override
  String get freeEntryValue => 'Free';

  @override
  String get deletePlaceButton => 'Delete Place';

  @override
  String get deletePlaceTitle => 'Delete place?';

  @override
  String deletePlaceMessage(String name) {
    return '$name will be removed from the directory.';
  }

  @override
  String get statTotalRequests => 'Total Requests';

  @override
  String get statPendingReview => 'Pending Review';

  @override
  String get statCompletedTours => 'Completed Tours';

  @override
  String get statCancelledTours => 'Cancelled';

  @override
  String chipWithCount(String label, int count) {
    return '$label ($count)';
  }

  @override
  String inquirySourceLine(String source, String date) {
    return '🌐 $source · $date';
  }

  @override
  String get customerContactLabel => 'Customer & Contact';

  @override
  String get attractionLabel => 'Attraction';

  @override
  String get dateVisitorsLabel => 'Date & Visitors';

  @override
  String ticketsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tickets',
      one: '1 Ticket',
    );
    return '$_temp0';
  }

  @override
  String dateTicketsLine(String date, String tickets) {
    return '$date · $tickets';
  }

  @override
  String get selectedAddOnsLabel => 'Selected Add-ons';

  @override
  String get noAddOnsValue => 'No add-ons';

  @override
  String get totalAmountLabel => 'Total Amount';

  @override
  String addOnShort(String name, String price) {
    return '$name ($price)';
  }

  @override
  String addOnLong(String name, String price) {
    return '$name +$price';
  }

  @override
  String get deleteButton => 'Delete';

  @override
  String get deleteInquiryTitle => 'Delete inquiry?';

  @override
  String deleteInquiryMessage(String reference) {
    return 'Inquiry $reference will be removed.';
  }

  @override
  String get changeStatusTooltip => 'Change status';

  @override
  String get tourInquiryDetailsTitle => 'Tour Inquiry Details';

  @override
  String get customerInformationTitle => 'Customer Information:';

  @override
  String get nameColonLabel => 'Name:';

  @override
  String get submittedAtColonLabel => 'Submitted At:';

  @override
  String get destinationScheduleTitle => 'Destination & Schedule:';

  @override
  String get attractionColonLabel => 'Attraction:';

  @override
  String get countryCityColonLabel => 'Country & City:';

  @override
  String get departureDateColonLabel => 'Departure Date:';

  @override
  String get visitorsTicketsColonLabel => 'Visitors / Tickets:';

  @override
  String get extraServicesTitle => 'Selected Extra Services & Transport:';

  @override
  String get travellersIdentitiesTitle => 'Travellers & protected identities:';

  @override
  String travellerLine(int index, String name) {
    return '$index. $name';
  }

  @override
  String get travellerAdult => 'Adult';

  @override
  String get travellerChild => 'Child';

  @override
  String get travellerInfant => 'Infant';

  @override
  String travellerMeta(String type, String document) {
    return '$type · $document';
  }

  @override
  String get viewIdentityLink => 'View identity';

  @override
  String get identityUnavailableMessage => 'No identity document was uploaded.';

  @override
  String get totalEstimatedCostTitle => 'Total Estimated Cost:';

  @override
  String get customerNotesTitle => 'Customer Notes & Requests:';

  @override
  String get chatOnWhatsAppButton => 'Chat on WhatsApp';

  @override
  String get standardTicketPriceLabel => 'Standard Ticket Price';

  @override
  String perPersonSuffix(String currency) {
    return '$currency / person';
  }

  @override
  String get suggestedDurationLabel => 'Suggested Duration';

  @override
  String get bestTimeToVisitLabel => 'Best Time to Visit';

  @override
  String get aboutDestinationTitle => 'About this Destination';

  @override
  String get openInGoogleMapsButton => 'Open in Google Maps';

  @override
  String get amenitiesHighlightsTitle => 'Amenities & Highlights';

  @override
  String reviewsCountLabel(int count) {
    return '($count reviews)';
  }

  @override
  String get switchLanguageLabel => 'العربية';

  @override
  String get adminTeamTitle => 'Admin Team & Permissions';

  @override
  String get adminTeamSubtitle =>
      'Manage dashboard admin accounts and their privileges';

  @override
  String get roleAdmin => 'Admin';

  @override
  String get roleUser => 'User';

  @override
  String get roleSuperAdminDescription =>
      'Full access: manage admins, change roles, delete users, and access all modules.';

  @override
  String get roleAdminDescription =>
      'Dashboard access: review bookings, visas, companies, messages. Cannot manage other admins.';

  @override
  String get roleUserDescription =>
      'Regular site user. No dashboard privileges.';

  @override
  String get youBadge => 'You';

  @override
  String get roleLabel => 'Role';

  @override
  String get lastLoginLabel => 'Last Login';

  @override
  String get createdLabel => 'Created';

  @override
  String get permissionsAssignmentButton =>
      'Permissions & Job Title Assignment';

  @override
  String get permissionsAssignmentTitle => 'Permissions & Job Title Assignment';

  @override
  String get noAdminsText => 'No admin accounts yet.';

  @override
  String adminNameWithEmail(String name, String email) {
    return '$name ($email)';
  }

  @override
  String get jobTitleLabel => 'Job Title / Function *';

  @override
  String get jobTitleHint => 'e.g. Visa Specialist';

  @override
  String get moduleAccessTitle => 'Page & Module Access Permissions';

  @override
  String get allowedCountriesTitle =>
      'Allowed countries for enabled services *';

  @override
  String get allowedCountriesHint =>
      'The server enforces this for listing, updates, and document verification.';

  @override
  String selectedCountLabel(int count) {
    return '$count selected';
  }

  @override
  String get selectAllButton => 'Select all';

  @override
  String get clearAllButton => 'Clear all';

  @override
  String get accessNone => 'No Access';

  @override
  String get accessWrite => 'Write & Reply';

  @override
  String get moduleDashboardAnalytics => 'Dashboard Analytics';

  @override
  String get moduleAuditLogs => 'Audit Logs';

  @override
  String get saveChangesButton => 'Save Changes';

  @override
  String get permissionsSavedMessage => 'Permissions saved.';

  @override
  String get jobTitleRequiredError => 'Enter a job title.';

  @override
  String get countriesRequiredError => 'Select at least one country.';

  @override
  String get targetCountryTitle => 'TARGET COUNTRY';

  @override
  String get applyFiltersFullButton => 'Apply filters';
}
