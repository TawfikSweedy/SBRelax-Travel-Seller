import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Sb Relax And Travel Seller'**
  String get appTitle;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @errorTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorTitle;

  /// No description provided for @requiredField.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get requiredField;

  /// No description provided for @searchPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Search...'**
  String get searchPlaceholder;

  /// No description provided for @loadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load data'**
  String get loadFailed;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @notAvailable.
  ///
  /// In en, this message translates to:
  /// **'Not available'**
  String get notAvailable;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @routeErrorMessage.
  ///
  /// In en, this message translates to:
  /// **'Unable to open this page.'**
  String get routeErrorMessage;

  /// No description provided for @tabHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tabHome;

  /// No description provided for @tabOrders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get tabOrders;

  /// No description provided for @tabMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get tabMore;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get languageArabic;

  /// No description provided for @signInTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signInTitle;

  /// No description provided for @signInAgentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back! Sign in to manage your hotels, cars and requests.'**
  String get signInAgentSubtitle;

  /// No description provided for @signInManagerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back! Sign in to manage your company and agents.'**
  String get signInManagerSubtitle;

  /// No description provided for @roleAgent.
  ///
  /// In en, this message translates to:
  /// **'Agent'**
  String get roleAgent;

  /// No description provided for @roleManager.
  ///
  /// In en, this message translates to:
  /// **'Manager'**
  String get roleManager;

  /// No description provided for @emailAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddressLabel;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'name@domain.com'**
  String get emailHint;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @passwordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordHint;

  /// No description provided for @forgotPasswordLink.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPasswordLink;

  /// No description provided for @signInButton.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signInButton;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don’t have an account?'**
  String get dontHaveAccount;

  /// No description provided for @registerLink.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get registerLink;

  /// No description provided for @createAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccountTitle;

  /// No description provided for @createAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Register as an SB Relax agent to list your hotels and cars.'**
  String get createAccountSubtitle;

  /// No description provided for @agentAccountBadge.
  ///
  /// In en, this message translates to:
  /// **'Agent Account'**
  String get agentAccountBadge;

  /// No description provided for @firstNameLabel.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstNameLabel;

  /// No description provided for @firstNameHint.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstNameHint;

  /// No description provided for @lastNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastNameLabel;

  /// No description provided for @lastNameHint.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastNameHint;

  /// No description provided for @companyNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Company Name'**
  String get companyNameLabel;

  /// No description provided for @companyNameHint.
  ///
  /// In en, this message translates to:
  /// **'Company Name'**
  String get companyNameHint;

  /// No description provided for @phoneNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumberLabel;

  /// No description provided for @phoneNumberHint.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumberHint;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPasswordLabel;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Re-enter Password'**
  String get confirmPasswordHint;

  /// No description provided for @createAccountButton.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccountButton;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'You have an account?'**
  String get alreadyHaveAccount;

  /// No description provided for @loginLink.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get loginLink;

  /// No description provided for @verifyEmailAppBarTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify Email'**
  String get verifyEmailAppBarTitle;

  /// No description provided for @verifyYourEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify Your Email'**
  String get verifyYourEmailTitle;

  /// No description provided for @verifyEmailSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the 4-digit verification code sent to {email}'**
  String verifyEmailSubtitle(String email);

  /// No description provided for @verifyButton.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verifyButton;

  /// No description provided for @didntReceiveCode.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive a code?'**
  String get didntReceiveCode;

  /// No description provided for @resendCodeLink.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get resendCodeLink;

  /// No description provided for @resendAvailableIn.
  ///
  /// In en, this message translates to:
  /// **'Resend available in {time}'**
  String resendAvailableIn(String time);

  /// No description provided for @invalidVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Invalid code. Please check and try again.'**
  String get invalidVerificationCode;

  /// No description provided for @otpResentSuccess.
  ///
  /// In en, this message translates to:
  /// **'Verification code resent.'**
  String get otpResentSuccess;

  /// No description provided for @forgotPasswordAppBarTitle.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPasswordAppBarTitle;

  /// No description provided for @resetYourPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset your password'**
  String get resetYourPasswordTitle;

  /// No description provided for @forgotPasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the email linked to your account and we’ll send you a 4-digit code.'**
  String get forgotPasswordSubtitle;

  /// No description provided for @sendCodeButton.
  ///
  /// In en, this message translates to:
  /// **'Send Code'**
  String get sendCodeButton;

  /// No description provided for @backToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Back to Sign In'**
  String get backToSignIn;

  /// No description provided for @verifyCodeAppBarTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify Code'**
  String get verifyCodeAppBarTitle;

  /// No description provided for @checkYourEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Check your email'**
  String get checkYourEmailTitle;

  /// No description provided for @newPasswordAppBarTitle.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPasswordAppBarTitle;

  /// No description provided for @createNewPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Create a new password'**
  String get createNewPasswordTitle;

  /// No description provided for @newPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPasswordLabel;

  /// No description provided for @newPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter new password'**
  String get newPasswordHint;

  /// No description provided for @confirmNewPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Re-enter new password'**
  String get confirmNewPasswordHint;

  /// No description provided for @updatePasswordButton.
  ///
  /// In en, this message translates to:
  /// **'Update Password'**
  String get updatePasswordButton;

  /// No description provided for @passwordUpdatedTitle.
  ///
  /// In en, this message translates to:
  /// **'Password updated'**
  String get passwordUpdatedTitle;

  /// No description provided for @passwordUpdatedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your password was changed successfully. Sign in with your new password.'**
  String get passwordUpdatedSubtitle;

  /// No description provided for @invalidEmailError.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address.'**
  String get invalidEmailError;

  /// No description provided for @passwordTooShortError.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters.'**
  String get passwordTooShortError;

  /// No description provided for @passwordsDoNotMatchError.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match.'**
  String get passwordsDoNotMatchError;

  /// No description provided for @tabHotels.
  ///
  /// In en, this message translates to:
  /// **'Hotels'**
  String get tabHotels;

  /// No description provided for @tabCars.
  ///
  /// In en, this message translates to:
  /// **'Cars'**
  String get tabCars;

  /// No description provided for @tabRequests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get tabRequests;

  /// No description provided for @signOutButton.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOutButton;

  /// No description provided for @brandNameUpper.
  ///
  /// In en, this message translates to:
  /// **'SB RELAX'**
  String get brandNameUpper;

  /// No description provided for @agentWorkspaceLabel.
  ///
  /// In en, this message translates to:
  /// **'AGENT WORKSPACE'**
  String get agentWorkspaceLabel;

  /// No description provided for @liveAgentSystem.
  ///
  /// In en, this message translates to:
  /// **'Live Agent System'**
  String get liveAgentSystem;

  /// No description provided for @verifiedPartnerAccount.
  ///
  /// In en, this message translates to:
  /// **'Verified Partner Account'**
  String get verifiedPartnerAccount;

  /// No description provided for @welcomeBackName.
  ///
  /// In en, this message translates to:
  /// **'Welcome back, {name}'**
  String welcomeBackName(String name);

  /// No description provided for @homeHeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Real-time overview of your hotels, vehicles, bookings, and approval decisions across the SB Relax network.'**
  String get homeHeroSubtitle;

  /// No description provided for @addHotelButton.
  ///
  /// In en, this message translates to:
  /// **'Add Hotel'**
  String get addHotelButton;

  /// No description provided for @addCarButton.
  ///
  /// In en, this message translates to:
  /// **'Add Car'**
  String get addCarButton;

  /// No description provided for @carRentalActivityLabel.
  ///
  /// In en, this message translates to:
  /// **'CAR RENTAL ACTIVITY'**
  String get carRentalActivityLabel;

  /// No description provided for @fleetSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Fleet & Rental Request Summary'**
  String get fleetSummaryTitle;

  /// No description provided for @fleetSummarySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Every figure is calculated from your account’s vehicles and real customer requests only.'**
  String get fleetSummarySubtitle;

  /// No description provided for @manageCarRequestsButton.
  ///
  /// In en, this message translates to:
  /// **'Manage Car Requests'**
  String get manageCarRequestsButton;

  /// No description provided for @totalVehiclesMini.
  ///
  /// In en, this message translates to:
  /// **'Total vehicles'**
  String get totalVehiclesMini;

  /// No description provided for @approvedVehiclesMini.
  ///
  /// In en, this message translates to:
  /// **'Approved vehicles'**
  String get approvedVehiclesMini;

  /// No description provided for @rentalRequestsMini.
  ///
  /// In en, this message translates to:
  /// **'Rental requests'**
  String get rentalRequestsMini;

  /// No description provided for @needReviewMini.
  ///
  /// In en, this message translates to:
  /// **'Need review'**
  String get needReviewMini;

  /// No description provided for @confirmedCompletedMini.
  ///
  /// In en, this message translates to:
  /// **'Confirmed / completed'**
  String get confirmedCompletedMini;

  /// No description provided for @confirmedValueMini.
  ///
  /// In en, this message translates to:
  /// **'Confirmed request value'**
  String get confirmedValueMini;

  /// No description provided for @statTotalVehicles.
  ///
  /// In en, this message translates to:
  /// **'Total Vehicles'**
  String get statTotalVehicles;

  /// No description provided for @statApprovedVehicles.
  ///
  /// In en, this message translates to:
  /// **'Approved Vehicles'**
  String get statApprovedVehicles;

  /// No description provided for @statTotalHotels.
  ///
  /// In en, this message translates to:
  /// **'Total Hotels'**
  String get statTotalHotels;

  /// No description provided for @statApprovedStays.
  ///
  /// In en, this message translates to:
  /// **'Approved Stays'**
  String get statApprovedStays;

  /// No description provided for @statUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Under Review'**
  String get statUnderReview;

  /// No description provided for @statCustomerViews.
  ///
  /// In en, this message translates to:
  /// **'Customer Views'**
  String get statCustomerViews;

  /// No description provided for @statGuestReviews.
  ///
  /// In en, this message translates to:
  /// **'Guest Reviews'**
  String get statGuestReviews;

  /// No description provided for @statArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get statArchived;

  /// No description provided for @agentProfileVerificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Agent Profile & Verification'**
  String get agentProfileVerificationTitle;

  /// No description provided for @statusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get statusActive;

  /// No description provided for @statusInactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get statusInactive;

  /// No description provided for @fullNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullNameLabel;

  /// No description provided for @memberSinceLabel.
  ///
  /// In en, this message translates to:
  /// **'Member Since'**
  String get memberSinceLabel;

  /// No description provided for @portfolioReadinessTitle.
  ///
  /// In en, this message translates to:
  /// **'Portfolio Readiness'**
  String get portfolioReadinessTitle;

  /// No description provided for @portfolioReadinessSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Percentage of your submitted stays currently approved and visible to customers.'**
  String get portfolioReadinessSubtitle;

  /// No description provided for @liveStaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Live Stays'**
  String get liveStaysLabel;

  /// No description provided for @pendingLabel.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pendingLabel;

  /// No description provided for @totalLabel.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get totalLabel;

  /// No description provided for @goToManageHotelsButton.
  ///
  /// In en, this message translates to:
  /// **'Go to Manage Hotels'**
  String get goToManageHotelsButton;

  /// No description provided for @recentHotelListingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent Hotel Listings'**
  String get recentHotelListingsTitle;

  /// No description provided for @recentHotelListingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Latest stays submitted or updated by your account.'**
  String get recentHotelListingsSubtitle;

  /// No description provided for @viewAllStays.
  ///
  /// In en, this message translates to:
  /// **'View All Stays'**
  String get viewAllStays;

  /// No description provided for @noRecentListings.
  ///
  /// In en, this message translates to:
  /// **'No recent hotel listings yet.'**
  String get noRecentListings;

  /// No description provided for @statusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get statusApproved;

  /// No description provided for @statusUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Under Review'**
  String get statusUnderReview;

  /// No description provided for @statusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get statusRejected;

  /// No description provided for @administrationNotePrefix.
  ///
  /// In en, this message translates to:
  /// **'Administration note:'**
  String get administrationNotePrefix;

  /// No description provided for @manageHotelsTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage Hotels'**
  String get manageHotelsTitle;

  /// No description provided for @hotelsPortfolioTab.
  ///
  /// In en, this message translates to:
  /// **'Manage Hotel Portfolio'**
  String get hotelsPortfolioTab;

  /// No description provided for @hotelsInventoryTab.
  ///
  /// In en, this message translates to:
  /// **'Live Room Inventory & Stock'**
  String get hotelsInventoryTab;

  /// No description provided for @liveSyncTag.
  ///
  /// In en, this message translates to:
  /// **'Live Sync'**
  String get liveSyncTag;

  /// No description provided for @hotelsPortfolioSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Full control of your hotel records, photos, amenities, pricing, and live approval status.'**
  String get hotelsPortfolioSubtitle;

  /// No description provided for @addNewHotelButton.
  ///
  /// In en, this message translates to:
  /// **'Add New Hotel'**
  String get addNewHotelButton;

  /// No description provided for @hotelsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by name, city or reference...'**
  String get hotelsSearchHint;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @statusSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get statusSubmitted;

  /// No description provided for @statusArchived.
  ///
  /// In en, this message translates to:
  /// **'Archived'**
  String get statusArchived;

  /// No description provided for @editButton.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get editButton;

  /// No description provided for @viewDetailsButton.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get viewDetailsButton;

  /// No description provided for @restoreButton.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restoreButton;

  /// No description provided for @priceUsd.
  ///
  /// In en, this message translates to:
  /// **'{price} USD'**
  String priceUsd(String price);

  /// No description provided for @noHotelsTitle.
  ///
  /// In en, this message translates to:
  /// **'No hotels yet'**
  String get noHotelsTitle;

  /// No description provided for @noHotelsMessage.
  ///
  /// In en, this message translates to:
  /// **'Add your first hotel and it will appear here after submission for review.'**
  String get noHotelsMessage;

  /// No description provided for @noMatchingHotelsTitle.
  ///
  /// In en, this message translates to:
  /// **'No matching hotels'**
  String get noMatchingHotelsTitle;

  /// No description provided for @noMatchingHotelsMessage.
  ///
  /// In en, this message translates to:
  /// **'Try a different search term or status filter.'**
  String get noMatchingHotelsMessage;

  /// No description provided for @roomInventoryManagerTitle.
  ///
  /// In en, this message translates to:
  /// **'Room Inventory Manager'**
  String get roomInventoryManagerTitle;

  /// No description provided for @roomInventoryManagerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Update available room counts across your hotels without triggering a re-review cycle'**
  String get roomInventoryManagerSubtitle;

  /// No description provided for @inventoryHotelsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Hotel} other{{count} Hotels}}'**
  String inventoryHotelsCount(int count);

  /// No description provided for @inventoryTotalRoomsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Total Rooms'**
  String inventoryTotalRoomsCount(int count);

  /// No description provided for @inventoryInfoNote.
  ///
  /// In en, this message translates to:
  /// **'The system checks peak committed rooms on every upcoming night and prevents reducing inventory below them. Redistributing rooms while keeping the hotel total unchanged applies immediately; changing the hotel total requires admin review.'**
  String get inventoryInfoNote;

  /// No description provided for @liveBadge.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get liveBadge;

  /// No description provided for @bookedTonight.
  ///
  /// In en, this message translates to:
  /// **'Booked tonight: {count}'**
  String bookedTonight(int count);

  /// No description provided for @roomsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Room} other{{count} Rooms}}'**
  String roomsCount(int count);

  /// No description provided for @totalRoomsLabel.
  ///
  /// In en, this message translates to:
  /// **'Total rooms'**
  String get totalRoomsLabel;

  /// No description provided for @saveInventoryButton.
  ///
  /// In en, this message translates to:
  /// **'Save Inventory'**
  String get saveInventoryButton;

  /// No description provided for @noInventoryTitle.
  ///
  /// In en, this message translates to:
  /// **'No room inventory yet'**
  String get noInventoryTitle;

  /// No description provided for @noInventoryMessage.
  ///
  /// In en, this message translates to:
  /// **'Room types from your hotels will appear here once they are added.'**
  String get noInventoryMessage;

  /// No description provided for @inventorySavedMessage.
  ///
  /// In en, this message translates to:
  /// **'Room inventory saved.'**
  String get inventorySavedMessage;

  /// No description provided for @hotelRestoredMessage.
  ///
  /// In en, this message translates to:
  /// **'Hotel restored and sent for review.'**
  String get hotelRestoredMessage;

  /// No description provided for @hotelDeletedMessage.
  ///
  /// In en, this message translates to:
  /// **'Hotel removed.'**
  String get hotelDeletedMessage;

  /// No description provided for @comingSoonMessage.
  ///
  /// In en, this message translates to:
  /// **'Coming soon.'**
  String get comingSoonMessage;

  /// No description provided for @detailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get detailsTitle;

  /// No description provided for @deleteHotelButton.
  ///
  /// In en, this message translates to:
  /// **'Delete Hotel'**
  String get deleteHotelButton;

  /// No description provided for @perNightSuffix.
  ///
  /// In en, this message translates to:
  /// **' / Night'**
  String get perNightSuffix;

  /// No description provided for @viewReviewsLink.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get viewReviewsLink;

  /// No description provided for @popularFacilitiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Most Popular Facilities'**
  String get popularFacilitiesTitle;

  /// No description provided for @locationTitle.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get locationTitle;

  /// No description provided for @descriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get descriptionTitle;

  /// No description provided for @seeMore.
  ///
  /// In en, this message translates to:
  /// **'See more'**
  String get seeMore;

  /// No description provided for @seeLess.
  ///
  /// In en, this message translates to:
  /// **'See less'**
  String get seeLess;

  /// No description provided for @editListingButton.
  ///
  /// In en, this message translates to:
  /// **'Edit Listing'**
  String get editListingButton;

  /// No description provided for @galleryMoreLabel.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get galleryMoreLabel;

  /// No description provided for @removeHotelTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove Hotel'**
  String get removeHotelTitle;

  /// No description provided for @removeHotelMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove this hotel? This action can\'t be undone.'**
  String get removeHotelMessage;

  /// No description provided for @cancelButton.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancelButton;

  /// No description provided for @confirmButton.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirmButton;

  /// No description provided for @manageVehiclesTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage Vehicles'**
  String get manageVehiclesTitle;

  /// No description provided for @fleetManagementLabel.
  ///
  /// In en, this message translates to:
  /// **'FLEET MANAGEMENT'**
  String get fleetManagementLabel;

  /// No description provided for @myVehiclesTitle.
  ///
  /// In en, this message translates to:
  /// **'My Vehicles'**
  String get myVehiclesTitle;

  /// No description provided for @myVehiclesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Every vehicle you submitted and its current approval status.'**
  String get myVehiclesSubtitle;

  /// No description provided for @addVehicleButton.
  ///
  /// In en, this message translates to:
  /// **'Add Vehicle'**
  String get addVehicleButton;

  /// No description provided for @statTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get statTotal;

  /// No description provided for @statPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get statPending;

  /// No description provided for @filterAllStatuses.
  ///
  /// In en, this message translates to:
  /// **'All statuses'**
  String get filterAllStatuses;

  /// No description provided for @carsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by model, city or reference...'**
  String get carsSearchHint;

  /// No description provided for @vehiclesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 vehicle} other{{count} vehicles}}'**
  String vehiclesCount(int count);

  /// No description provided for @noVehiclesTitle.
  ///
  /// In en, this message translates to:
  /// **'No vehicles found'**
  String get noVehiclesTitle;

  /// No description provided for @noVehiclesMessage.
  ///
  /// In en, this message translates to:
  /// **'Add your first vehicle or change the filters.'**
  String get noVehiclesMessage;

  /// No description provided for @seatsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Seat} other{{count} Seats}}'**
  String seatsCount(int count);

  /// No description provided for @transmissionAutomatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get transmissionAutomatic;

  /// No description provided for @transmissionManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get transmissionManual;

  /// No description provided for @fuelPetrol.
  ///
  /// In en, this message translates to:
  /// **'Petrol'**
  String get fuelPetrol;

  /// No description provided for @fuelDiesel.
  ///
  /// In en, this message translates to:
  /// **'Diesel'**
  String get fuelDiesel;

  /// No description provided for @fuelHybrid.
  ///
  /// In en, this message translates to:
  /// **'Hybrid'**
  String get fuelHybrid;

  /// No description provided for @fuelElectric.
  ///
  /// In en, this message translates to:
  /// **'Electric'**
  String get fuelElectric;

  /// No description provided for @perDaySuffix.
  ///
  /// In en, this message translates to:
  /// **' / Day'**
  String get perDaySuffix;

  /// No description provided for @supplierInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Supplier Info'**
  String get supplierInfoTitle;

  /// No description provided for @deleteCarButton.
  ///
  /// In en, this message translates to:
  /// **'Delete Car'**
  String get deleteCarButton;

  /// No description provided for @removeCarTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove Car'**
  String get removeCarTitle;

  /// No description provided for @removeCarMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to remove this car? This action can\'t be undone.'**
  String get removeCarMessage;

  /// No description provided for @carDeletedMessage.
  ///
  /// In en, this message translates to:
  /// **'Car removed.'**
  String get carDeletedMessage;

  /// No description provided for @carRestoredMessage.
  ///
  /// In en, this message translates to:
  /// **'Car restored and sent for review.'**
  String get carRestoredMessage;

  /// No description provided for @airConditioningFeature.
  ///
  /// In en, this message translates to:
  /// **'Air conditioning'**
  String get airConditioningFeature;

  /// No description provided for @checkedBagsFeature.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 checked bag} other{{count} checked bags}}'**
  String checkedBagsFeature(int count);

  /// No description provided for @mileagePerRentalFeature.
  ///
  /// In en, this message translates to:
  /// **'{km} km per rental'**
  String mileagePerRentalFeature(int km);

  /// No description provided for @unlimitedMileageFeature.
  ///
  /// In en, this message translates to:
  /// **'Unlimited mileage'**
  String get unlimitedMileageFeature;

  /// No description provided for @filterVehiclesTitle.
  ///
  /// In en, this message translates to:
  /// **'Filter vehicles'**
  String get filterVehiclesTitle;

  /// No description provided for @transmissionLabel.
  ///
  /// In en, this message translates to:
  /// **'Transmission'**
  String get transmissionLabel;

  /// No description provided for @fuelTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Fuel type'**
  String get fuelTypeLabel;

  /// No description provided for @filterAny.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get filterAny;

  /// No description provided for @resetFiltersButton.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get resetFiltersButton;

  /// No description provided for @applyFiltersButton.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get applyFiltersButton;

  /// No description provided for @addHotelTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Hotel'**
  String get addHotelTitle;

  /// No description provided for @editHotelTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Hotel'**
  String get editHotelTitle;

  /// No description provided for @stepBasicInfo.
  ///
  /// In en, this message translates to:
  /// **'Basic Info'**
  String get stepBasicInfo;

  /// No description provided for @stepHotelDetails.
  ///
  /// In en, this message translates to:
  /// **'Hotel Details'**
  String get stepHotelDetails;

  /// No description provided for @stepRoomDetails.
  ///
  /// In en, this message translates to:
  /// **'Room Details'**
  String get stepRoomDetails;

  /// No description provided for @stepHotelPhotos.
  ///
  /// In en, this message translates to:
  /// **'Hotel Photos'**
  String get stepHotelPhotos;

  /// No description provided for @verifiedPartnerTitle.
  ///
  /// In en, this message translates to:
  /// **'Verified Partner Account'**
  String get verifiedPartnerTitle;

  /// No description provided for @hotelNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Hotel Name'**
  String get hotelNameLabel;

  /// No description provided for @hotelNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter Hotel Name'**
  String get hotelNameHint;

  /// No description provided for @hotelDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Hotel description...'**
  String get hotelDescriptionHint;

  /// No description provided for @dailyPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily Price'**
  String get dailyPriceLabel;

  /// No description provided for @priceHint.
  ///
  /// In en, this message translates to:
  /// **'00.00'**
  String get priceHint;

  /// No description provided for @mapLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Select your location on map'**
  String get mapLocationLabel;

  /// No description provided for @setLocationHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the map to set the hotel location'**
  String get setLocationHint;

  /// No description provided for @hotelLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Hotel location'**
  String get hotelLocationTitle;

  /// No description provided for @cityLabel.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get cityLabel;

  /// No description provided for @cityHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Amman'**
  String get cityHint;

  /// No description provided for @countryLabel.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get countryLabel;

  /// No description provided for @countryHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Jordan'**
  String get countryHint;

  /// No description provided for @fullAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Full address'**
  String get fullAddressLabel;

  /// No description provided for @fullAddressHint.
  ///
  /// In en, this message translates to:
  /// **'Street, area, building...'**
  String get fullAddressHint;

  /// No description provided for @saveButton.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get saveButton;

  /// No description provided for @hotelInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter Hotel information'**
  String get hotelInfoTitle;

  /// No description provided for @poolLabel.
  ///
  /// In en, this message translates to:
  /// **'Pool'**
  String get poolLabel;

  /// No description provided for @poolPrivate.
  ///
  /// In en, this message translates to:
  /// **'Private'**
  String get poolPrivate;

  /// No description provided for @poolOutdoor.
  ///
  /// In en, this message translates to:
  /// **'Outdoor'**
  String get poolOutdoor;

  /// No description provided for @beachfrontLabel.
  ///
  /// In en, this message translates to:
  /// **'Beachfront'**
  String get beachfrontLabel;

  /// No description provided for @privateBeachLabel.
  ///
  /// In en, this message translates to:
  /// **'Private Beach Area'**
  String get privateBeachLabel;

  /// No description provided for @yesLabel.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yesLabel;

  /// No description provided for @noLabel.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get noLabel;

  /// No description provided for @facilitiesServicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Hotel facilities & services'**
  String get facilitiesServicesTitle;

  /// No description provided for @totalRoomsCapacityLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Rooms in Hotel / Capacity'**
  String get totalRoomsCapacityLabel;

  /// No description provided for @quickPresetsLabel.
  ///
  /// In en, this message translates to:
  /// **'Quick Presets:'**
  String get quickPresetsLabel;

  /// No description provided for @roomDetailsLabel.
  ///
  /// In en, this message translates to:
  /// **'Room Details'**
  String get roomDetailsLabel;

  /// No description provided for @roomsOfTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Rooms of this type'**
  String get roomsOfTypeLabel;

  /// No description provided for @maxGuestsLabel.
  ///
  /// In en, this message translates to:
  /// **'Max Guests'**
  String get maxGuestsLabel;

  /// No description provided for @guestsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Guest} other{{count} Guests}}'**
  String guestsCount(int count);

  /// No description provided for @chooseRoomTypeHint.
  ///
  /// In en, this message translates to:
  /// **'Pick the room types your hotel offers from the presets above.'**
  String get chooseRoomTypeHint;

  /// No description provided for @uploadPhotosTitle.
  ///
  /// In en, this message translates to:
  /// **'Upload Hotel photos'**
  String get uploadPhotosTitle;

  /// No description provided for @attachPhotosLabel.
  ///
  /// In en, this message translates to:
  /// **'Attach clear and high quality photos for your Hotel'**
  String get attachPhotosLabel;

  /// No description provided for @selectPhotosHint.
  ///
  /// In en, this message translates to:
  /// **'Select at least {count} photos'**
  String selectPhotosHint(int count);

  /// No description provided for @photosSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 photo selected} other{{count} photos selected}}'**
  String photosSelectedCount(int count);

  /// No description provided for @backButton.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get backButton;

  /// No description provided for @nextButton.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get nextButton;

  /// No description provided for @submitButton.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submitButton;

  /// No description provided for @hotelUnderReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Hotel Under Review'**
  String get hotelUnderReviewTitle;

  /// No description provided for @hotelUnderReviewMessage.
  ///
  /// In en, this message translates to:
  /// **'Thank you! Your hotel has been successfully submitted. Our specialist team will contact you within 24-48 hours with the next steps.'**
  String get hotelUnderReviewMessage;

  /// No description provided for @hotelChangesSentTitle.
  ///
  /// In en, this message translates to:
  /// **'Changes Sent for Review'**
  String get hotelChangesSentTitle;

  /// No description provided for @hotelChangesSentMessage.
  ///
  /// In en, this message translates to:
  /// **'Thank you! Your changes have been submitted. Our specialist team will review them within 24-48 hours.'**
  String get hotelChangesSentMessage;

  /// No description provided for @closeButton.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get closeButton;

  /// No description provided for @submitAnotherButton.
  ///
  /// In en, this message translates to:
  /// **'Submit Another'**
  String get submitAnotherButton;

  /// No description provided for @priceInvalidError.
  ///
  /// In en, this message translates to:
  /// **'Enter a price greater than 0'**
  String get priceInvalidError;

  /// No description provided for @locationRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Set the hotel location'**
  String get locationRequiredError;

  /// No description provided for @roomTypeRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one room type'**
  String get roomTypeRequiredError;

  /// No description provided for @roomsExceedCapacityError.
  ///
  /// In en, this message translates to:
  /// **'Rooms of all types ({count}) are more than the hotel capacity'**
  String roomsExceedCapacityError(int count);

  /// No description provided for @minPhotosError.
  ///
  /// In en, this message translates to:
  /// **'Add at least {count} photos'**
  String minPhotosError(int count);

  /// No description provided for @roomTypeBookedError.
  ///
  /// In en, this message translates to:
  /// **'This room type has bookings tonight, so it can\'t be removed.'**
  String get roomTypeBookedError;

  /// No description provided for @pickPhotosError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open your photos. Please try again.'**
  String get pickPhotosError;

  /// No description provided for @addCarTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Car'**
  String get addCarTitle;

  /// No description provided for @editCarTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Car'**
  String get editCarTitle;

  /// No description provided for @stepPartnerInfo.
  ///
  /// In en, this message translates to:
  /// **'Partner Info'**
  String get stepPartnerInfo;

  /// No description provided for @stepSpecsPricing.
  ///
  /// In en, this message translates to:
  /// **'Specs & Pricing'**
  String get stepSpecsPricing;

  /// No description provided for @stepOfficialDocs.
  ///
  /// In en, this message translates to:
  /// **'Official Docs'**
  String get stepOfficialDocs;

  /// No description provided for @stepCarPhotos.
  ///
  /// In en, this message translates to:
  /// **'Car Photos'**
  String get stepCarPhotos;

  /// No description provided for @partnerDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your accurate personal details'**
  String get partnerDetailsTitle;

  /// No description provided for @fleetPartnershipTitle.
  ///
  /// In en, this message translates to:
  /// **'Verified Fleet Partnership'**
  String get fleetPartnershipTitle;

  /// No description provided for @fleetPartnershipMessage.
  ///
  /// In en, this message translates to:
  /// **'All registered fleet vehicles undergo a quick quality review before listing.'**
  String get fleetPartnershipMessage;

  /// No description provided for @carSpecsTitle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Specs, Pricing & Rental Terms'**
  String get carSpecsTitle;

  /// No description provided for @carIdentitySection.
  ///
  /// In en, this message translates to:
  /// **'Car Brand, Model & Year'**
  String get carIdentitySection;

  /// No description provided for @carBrandLabel.
  ///
  /// In en, this message translates to:
  /// **'Brand / Make'**
  String get carBrandLabel;

  /// No description provided for @carModelLabel.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get carModelLabel;

  /// No description provided for @carYearLabel.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get carYearLabel;

  /// No description provided for @selectHint.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get selectHint;

  /// No description provided for @chooseBrandFirstHint.
  ///
  /// In en, this message translates to:
  /// **'Choose the brand first'**
  String get chooseBrandFirstHint;

  /// No description provided for @carDisplayTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Full Car Display Title:'**
  String get carDisplayTitleLabel;

  /// No description provided for @vehicleCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Category'**
  String get vehicleCategoryLabel;

  /// No description provided for @carDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Car description...'**
  String get carDescriptionHint;

  /// No description provided for @technicalSpecsSection.
  ///
  /// In en, this message translates to:
  /// **'Technical Specs, Drivetrain & Capacities'**
  String get technicalSpecsSection;

  /// No description provided for @doorsLabel.
  ///
  /// In en, this message translates to:
  /// **'Number of Doors'**
  String get doorsLabel;

  /// No description provided for @seatsLabel.
  ///
  /// In en, this message translates to:
  /// **'Number of Seats'**
  String get seatsLabel;

  /// No description provided for @driveSystemLabel.
  ///
  /// In en, this message translates to:
  /// **'Drive System'**
  String get driveSystemLabel;

  /// No description provided for @driveAwd.
  ///
  /// In en, this message translates to:
  /// **'AWD (4MATIC)'**
  String get driveAwd;

  /// No description provided for @driveFwd.
  ///
  /// In en, this message translates to:
  /// **'FWD'**
  String get driveFwd;

  /// No description provided for @driveRwd.
  ///
  /// In en, this message translates to:
  /// **'RWD'**
  String get driveRwd;

  /// No description provided for @luggageCapacityLabel.
  ///
  /// In en, this message translates to:
  /// **'Luggage Capacity'**
  String get luggageCapacityLabel;

  /// No description provided for @largeSuitcasesLabel.
  ///
  /// In en, this message translates to:
  /// **'Large Suitcases'**
  String get largeSuitcasesLabel;

  /// No description provided for @smallBagsLabel.
  ///
  /// In en, this message translates to:
  /// **'Small / Cabin Bags'**
  String get smallBagsLabel;

  /// No description provided for @fuelPowerTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Fuel / Power Type'**
  String get fuelPowerTypeLabel;

  /// No description provided for @featuresSection.
  ///
  /// In en, this message translates to:
  /// **'Features & Luxury Equipment'**
  String get featuresSection;

  /// No description provided for @pricingSection.
  ///
  /// In en, this message translates to:
  /// **'Pricing & Financial Terms'**
  String get pricingSection;

  /// No description provided for @dailyRentalPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily Rental Price'**
  String get dailyRentalPriceLabel;

  /// No description provided for @longTermDiscountsLabel.
  ///
  /// In en, this message translates to:
  /// **'Long-Term Rental Discounts (Optional)'**
  String get longTermDiscountsLabel;

  /// No description provided for @weeklyDiscountLabel.
  ///
  /// In en, this message translates to:
  /// **'Weekly Discount (7+ Days)'**
  String get weeklyDiscountLabel;

  /// No description provided for @monthlyDiscountLabel.
  ///
  /// In en, this message translates to:
  /// **'Monthly Discount (30+ Days)'**
  String get monthlyDiscountLabel;

  /// No description provided for @percentHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. 10'**
  String get percentHint;

  /// No description provided for @percentInvalidError.
  ///
  /// In en, this message translates to:
  /// **'Enter a percentage from 0 to 99'**
  String get percentInvalidError;

  /// No description provided for @securityDepositLabel.
  ///
  /// In en, this message translates to:
  /// **'Refundable Security Deposit'**
  String get securityDepositLabel;

  /// No description provided for @depositRequiredOption.
  ///
  /// In en, this message translates to:
  /// **'Security Deposit Required'**
  String get depositRequiredOption;

  /// No description provided for @noDepositOption.
  ///
  /// In en, this message translates to:
  /// **'No Deposit Required'**
  String get noDepositOption;

  /// No description provided for @depositAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Deposit Amount (USD)'**
  String get depositAmountLabel;

  /// No description provided for @refundMethodLabel.
  ///
  /// In en, this message translates to:
  /// **'Refund Method'**
  String get refundMethodLabel;

  /// No description provided for @refundTimelineLabel.
  ///
  /// In en, this message translates to:
  /// **'Refund Timeline'**
  String get refundTimelineLabel;

  /// No description provided for @mileageLimitLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily Mileage Limit'**
  String get mileageLimitLabel;

  /// No description provided for @unlimitedKmOption.
  ///
  /// In en, this message translates to:
  /// **'Unlimited KM'**
  String get unlimitedKmOption;

  /// No description provided for @limitedKmOption.
  ///
  /// In en, this message translates to:
  /// **'Limited Daily KM'**
  String get limitedKmOption;

  /// No description provided for @kmPerDayHint.
  ///
  /// In en, this message translates to:
  /// **'KM per day'**
  String get kmPerDayHint;

  /// No description provided for @amountInvalidError.
  ///
  /// In en, this message translates to:
  /// **'Enter a number above 0'**
  String get amountInvalidError;

  /// No description provided for @chauffeurSection.
  ///
  /// In en, this message translates to:
  /// **'Chauffeur & Driver Options'**
  String get chauffeurSection;

  /// No description provided for @selfDriveOption.
  ///
  /// In en, this message translates to:
  /// **'Self-Driver Only'**
  String get selfDriveOption;

  /// No description provided for @chauffeurOption.
  ///
  /// In en, this message translates to:
  /// **'Chauffeur & Driver Available'**
  String get chauffeurOption;

  /// No description provided for @handoverSection.
  ///
  /// In en, this message translates to:
  /// **'Pick-up & Handover Points'**
  String get handoverSection;

  /// No description provided for @deliveryFeeTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Delivery Fee Type'**
  String get deliveryFeeTypeLabel;

  /// No description provided for @carLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Select your location on map'**
  String get carLocationLabel;

  /// No description provided for @carLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Car pick-up location'**
  String get carLocationTitle;

  /// No description provided for @chooseOneError.
  ///
  /// In en, this message translates to:
  /// **'Choose one option'**
  String get chooseOneError;

  /// No description provided for @pickupRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one pick-up point'**
  String get pickupRequiredError;

  /// No description provided for @officialDocsTitle.
  ///
  /// In en, this message translates to:
  /// **'Official documents'**
  String get officialDocsTitle;

  /// No description provided for @confidentialDocsTitle.
  ///
  /// In en, this message translates to:
  /// **'Confidential Administration Documents'**
  String get confidentialDocsTitle;

  /// No description provided for @confidentialDocsMessage.
  ///
  /// In en, this message translates to:
  /// **'Used solely by the SB Relax quality compliance team for vehicle verification.'**
  String get confidentialDocsMessage;

  /// No description provided for @registrationVinSection.
  ///
  /// In en, this message translates to:
  /// **'Registration & VIN Identity'**
  String get registrationVinSection;

  /// No description provided for @plateNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Plate Number'**
  String get plateNumberLabel;

  /// No description provided for @plateNumberHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. ABC 1234'**
  String get plateNumberHint;

  /// No description provided for @chassisNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Chassis Number'**
  String get chassisNumberLabel;

  /// No description provided for @chassisNumberHint.
  ///
  /// In en, this message translates to:
  /// **'17 Digit Number'**
  String get chassisNumberHint;

  /// No description provided for @chassisInvalidError.
  ///
  /// In en, this message translates to:
  /// **'Enter the 17-character VIN (letters and digits)'**
  String get chassisInvalidError;

  /// No description provided for @registrationCardSection.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Registration Card'**
  String get registrationCardSection;

  /// No description provided for @registrationExpiryLabel.
  ///
  /// In en, this message translates to:
  /// **'Registration Expiry Date'**
  String get registrationExpiryLabel;

  /// No description provided for @dateHint.
  ///
  /// In en, this message translates to:
  /// **'mm/dd/yy'**
  String get dateHint;

  /// No description provided for @registrationFrontLabel.
  ///
  /// In en, this message translates to:
  /// **'Registration Front Side'**
  String get registrationFrontLabel;

  /// No description provided for @uploadFrontHint.
  ///
  /// In en, this message translates to:
  /// **'Upload front'**
  String get uploadFrontHint;

  /// No description provided for @registrationBackLabel.
  ///
  /// In en, this message translates to:
  /// **'Registration Back Side'**
  String get registrationBackLabel;

  /// No description provided for @uploadBackHint.
  ///
  /// In en, this message translates to:
  /// **'Upload back'**
  String get uploadBackHint;

  /// No description provided for @insuranceSection.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Official Insurance Policy'**
  String get insuranceSection;

  /// No description provided for @insuranceTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Insurance Type'**
  String get insuranceTypeLabel;

  /// No description provided for @insuranceCompanyLabel.
  ///
  /// In en, this message translates to:
  /// **'Insurance Company'**
  String get insuranceCompanyLabel;

  /// No description provided for @insuranceCompanyHint.
  ///
  /// In en, this message translates to:
  /// **'Company name'**
  String get insuranceCompanyHint;

  /// No description provided for @insuranceExpiryLabel.
  ///
  /// In en, this message translates to:
  /// **'Insurance Expiry Date'**
  String get insuranceExpiryLabel;

  /// No description provided for @insurancePolicyLabel.
  ///
  /// In en, this message translates to:
  /// **'Insurance Policy Document'**
  String get insurancePolicyLabel;

  /// No description provided for @uploadPolicyHint.
  ///
  /// In en, this message translates to:
  /// **'Upload Insurance Policy'**
  String get uploadPolicyHint;

  /// No description provided for @documentRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Upload this document'**
  String get documentRequiredError;

  /// No description provided for @pickDocumentError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the file. Please try again.'**
  String get pickDocumentError;

  /// No description provided for @uploadCarPhotosTitle.
  ///
  /// In en, this message translates to:
  /// **'Upload car photos'**
  String get uploadCarPhotosTitle;

  /// No description provided for @attachCarPhotosLabel.
  ///
  /// In en, this message translates to:
  /// **'Attach clear and high quality photos for your car'**
  String get attachCarPhotosLabel;

  /// No description provided for @carUnderReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Car Under Review'**
  String get carUnderReviewTitle;

  /// No description provided for @carUnderReviewMessage.
  ///
  /// In en, this message translates to:
  /// **'Thank you! Your car has been successfully submitted. Our specialist team will contact you within 24-48 hours with the next steps.'**
  String get carUnderReviewMessage;

  /// No description provided for @hotelBookingsTab.
  ///
  /// In en, this message translates to:
  /// **'Hotel Bookings & Inquiries'**
  String get hotelBookingsTab;

  /// No description provided for @carRequestsTab.
  ///
  /// In en, this message translates to:
  /// **'Car Rental Requests'**
  String get carRequestsTab;

  /// No description provided for @statTotalInquiries.
  ///
  /// In en, this message translates to:
  /// **'Total Inquiries'**
  String get statTotalInquiries;

  /// No description provided for @statNewInquiries.
  ///
  /// In en, this message translates to:
  /// **'New Inquiries'**
  String get statNewInquiries;

  /// No description provided for @statConfirmedStays.
  ///
  /// In en, this message translates to:
  /// **'Confirmed Stays'**
  String get statConfirmedStays;

  /// No description provided for @statFollowedUp.
  ///
  /// In en, this message translates to:
  /// **'Followed Up'**
  String get statFollowedUp;

  /// No description provided for @statNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get statNew;

  /// No description provided for @statConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get statConfirmed;

  /// No description provided for @statValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get statValue;

  /// No description provided for @carRequestsLabel.
  ///
  /// In en, this message translates to:
  /// **'CAR RENTAL MANAGEMENT'**
  String get carRequestsLabel;

  /// No description provided for @carRequestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Car Rental Requests'**
  String get carRequestsTitle;

  /// No description provided for @carRequestsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Real requests for vehicles owned by your account, with secure status and private-document management.'**
  String get carRequestsSubtitle;

  /// No description provided for @hotelRequestsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by guest, hotel or booking ID...'**
  String get hotelRequestsSearchHint;

  /// No description provided for @carRequestsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by customer, car or request ID...'**
  String get carRequestsSearchHint;

  /// No description provided for @filterAllRequests.
  ///
  /// In en, this message translates to:
  /// **'All Requests'**
  String get filterAllRequests;

  /// No description provided for @hotelFilterPending.
  ///
  /// In en, this message translates to:
  /// **'New Request (Pending)'**
  String get hotelFilterPending;

  /// No description provided for @hotelFilterContacted.
  ///
  /// In en, this message translates to:
  /// **'Customer Contacted'**
  String get hotelFilterContacted;

  /// No description provided for @hotelFilterConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed & Approved'**
  String get hotelFilterConfirmed;

  /// No description provided for @hotelFilterCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled by Guest'**
  String get hotelFilterCancelled;

  /// No description provided for @hotelFilterCompleted.
  ///
  /// In en, this message translates to:
  /// **'Closed / Completed'**
  String get hotelFilterCompleted;

  /// No description provided for @carFilterPending.
  ///
  /// In en, this message translates to:
  /// **'New request'**
  String get carFilterPending;

  /// No description provided for @requestStatusNew.
  ///
  /// In en, this message translates to:
  /// **'New Request'**
  String get requestStatusNew;

  /// No description provided for @requestStatusContacted.
  ///
  /// In en, this message translates to:
  /// **'Contacted'**
  String get requestStatusContacted;

  /// No description provided for @requestStatusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get requestStatusConfirmed;

  /// No description provided for @requestStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get requestStatusCancelled;

  /// No description provided for @requestStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get requestStatusCompleted;

  /// No description provided for @timeJustNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get timeJustNow;

  /// No description provided for @timeYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get timeYesterday;

  /// No description provided for @handoverAirport.
  ///
  /// In en, this message translates to:
  /// **'Airport pick-up'**
  String get handoverAirport;

  /// No description provided for @handoverBranch.
  ///
  /// In en, this message translates to:
  /// **'Office pick-up'**
  String get handoverBranch;

  /// No description provided for @handoverDelivery.
  ///
  /// In en, this message translates to:
  /// **'Hotel delivery'**
  String get handoverDelivery;

  /// No description provided for @noRequestsTitle.
  ///
  /// In en, this message translates to:
  /// **'No requests here'**
  String get noRequestsTitle;

  /// No description provided for @noRequestsMessage.
  ///
  /// In en, this message translates to:
  /// **'New booking requests and their updates will show up here.'**
  String get noRequestsMessage;

  /// No description provided for @sortRequestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sort requests'**
  String get sortRequestsTitle;

  /// No description provided for @sortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get sortNewest;

  /// No description provided for @sortOldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest first'**
  String get sortOldest;

  /// No description provided for @sortHighestTotal.
  ///
  /// In en, this message translates to:
  /// **'Highest total'**
  String get sortHighestTotal;

  /// No description provided for @rejectButton.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get rejectButton;

  /// No description provided for @acceptButton.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get acceptButton;

  /// No description provided for @acceptRequestButton.
  ///
  /// In en, this message translates to:
  /// **'Accept Request'**
  String get acceptRequestButton;

  /// No description provided for @bookingDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Booking Details'**
  String get bookingDetailsTitle;

  /// No description provided for @requestDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Request Details'**
  String get requestDetailsTitle;

  /// No description provided for @callButton.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get callButton;

  /// No description provided for @whatsappButton.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get whatsappButton;

  /// No description provided for @emailButton.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailButton;

  /// No description provided for @stayDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Stay Details'**
  String get stayDetailsTitle;

  /// No description provided for @checkInLabel.
  ///
  /// In en, this message translates to:
  /// **'Check-in'**
  String get checkInLabel;

  /// No description provided for @checkOutLabel.
  ///
  /// In en, this message translates to:
  /// **'Check-out'**
  String get checkOutLabel;

  /// No description provided for @durationLabel.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get durationLabel;

  /// No description provided for @guestsLabel.
  ///
  /// In en, this message translates to:
  /// **'Guests'**
  String get guestsLabel;

  /// No description provided for @roomsLabel.
  ///
  /// In en, this message translates to:
  /// **'Rooms'**
  String get roomsLabel;

  /// No description provided for @guestInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Guest Information'**
  String get guestInfoTitle;

  /// No description provided for @customerInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Customer Information'**
  String get customerInfoTitle;

  /// No description provided for @fullNameRowLabel.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get fullNameRowLabel;

  /// No description provided for @phoneRowLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phoneRowLabel;

  /// No description provided for @emailRowLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailRowLabel;

  /// No description provided for @nationalityLabel.
  ///
  /// In en, this message translates to:
  /// **'Nationality:'**
  String get nationalityLabel;

  /// No description provided for @ageLabel.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get ageLabel;

  /// No description provided for @specialRequestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Special Requests'**
  String get specialRequestsTitle;

  /// No description provided for @priceSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Price Summary'**
  String get priceSummaryTitle;

  /// No description provided for @taxesFeesLabel.
  ///
  /// In en, this message translates to:
  /// **'Taxes & fees'**
  String get taxesFeesLabel;

  /// No description provided for @includedLabel.
  ///
  /// In en, this message translates to:
  /// **'Included'**
  String get includedLabel;

  /// No description provided for @notIncludedLabel.
  ///
  /// In en, this message translates to:
  /// **'Not included'**
  String get notIncludedLabel;

  /// No description provided for @securityDepositRowLabel.
  ///
  /// In en, this message translates to:
  /// **'Security deposit'**
  String get securityDepositRowLabel;

  /// No description provided for @statusTimelineTitle.
  ///
  /// In en, this message translates to:
  /// **'Status Timeline'**
  String get statusTimelineTitle;

  /// No description provided for @timelineReceived.
  ///
  /// In en, this message translates to:
  /// **'Request received'**
  String get timelineReceived;

  /// No description provided for @timelineContacted.
  ///
  /// In en, this message translates to:
  /// **'Customer contacted'**
  String get timelineContacted;

  /// No description provided for @timelineConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed & approved'**
  String get timelineConfirmed;

  /// No description provided for @timelineCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get timelineCompleted;

  /// No description provided for @timelineRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get timelineRejected;

  /// No description provided for @timelineCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled by guest'**
  String get timelineCancelled;

  /// No description provided for @timelinePending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get timelinePending;

  /// No description provided for @rentalDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Rental Details'**
  String get rentalDetailsTitle;

  /// No description provided for @pickupLabel.
  ///
  /// In en, this message translates to:
  /// **'Pick-up'**
  String get pickupLabel;

  /// No description provided for @dropoffLabel.
  ///
  /// In en, this message translates to:
  /// **'Drop-off'**
  String get dropoffLabel;

  /// No description provided for @pickupLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Pick-up location'**
  String get pickupLocationLabel;

  /// No description provided for @withDriverLabel.
  ///
  /// In en, this message translates to:
  /// **'With driver'**
  String get withDriverLabel;

  /// No description provided for @customerDocumentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Customer Documents'**
  String get customerDocumentsTitle;

  /// No description provided for @documentVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get documentVerified;

  /// No description provided for @documentNotVerified.
  ///
  /// In en, this message translates to:
  /// **'Not verified yet'**
  String get documentNotVerified;

  /// No description provided for @acceptBookingTitle.
  ///
  /// In en, this message translates to:
  /// **'Accept this booking?'**
  String get acceptBookingTitle;

  /// No description provided for @acceptRentalTitle.
  ///
  /// In en, this message translates to:
  /// **'Accept this request?'**
  String get acceptRentalTitle;

  /// No description provided for @noteToGuestLabel.
  ///
  /// In en, this message translates to:
  /// **'Note to guest (optional)'**
  String get noteToGuestLabel;

  /// No description provided for @noteToGuestHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Looking forward to hosting you!'**
  String get noteToGuestHint;

  /// No description provided for @noteToCustomerLabel.
  ///
  /// In en, this message translates to:
  /// **'Note to customer (optional)'**
  String get noteToCustomerLabel;

  /// No description provided for @noteToCustomerHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Pick-up details, contact person...'**
  String get noteToCustomerHint;

  /// No description provided for @rejectBookingTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject this booking?'**
  String get rejectBookingTitle;

  /// No description provided for @rejectRentalTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject this request?'**
  String get rejectRentalTitle;

  /// No description provided for @rejectReasonMessage.
  ///
  /// In en, this message translates to:
  /// **'Choose a reason. The customer will be notified.'**
  String get rejectReasonMessage;

  /// No description provided for @rejectMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Add a message (optional)'**
  String get rejectMessageHint;

  /// No description provided for @requestAcceptedMessage.
  ///
  /// In en, this message translates to:
  /// **'Request accepted. The customer has been notified.'**
  String get requestAcceptedMessage;

  /// No description provided for @requestRejectedMessage.
  ///
  /// In en, this message translates to:
  /// **'Request rejected. The customer has been notified.'**
  String get requestRejectedMessage;

  /// No description provided for @openLinkError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open this. Please try again.'**
  String get openLinkError;

  /// No description provided for @requestsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 request} other{{count} requests}}'**
  String requestsCount(int count);

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 min ago} other{{count} min ago}}'**
  String minutesAgo(int count);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 h ago} other{{count} h ago}}'**
  String hoursAgo(int count);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day ago} other{{count} days ago}}'**
  String daysAgo(int count);

  /// No description provided for @nightsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 night} other{{count} nights}}'**
  String nightsCount(int count);

  /// No description provided for @daysCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String daysCount(int count);

  /// No description provided for @adultsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Adult} other{{count} Adults}}'**
  String adultsCount(int count);

  /// No description provided for @childrenCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Child} other{{count} Children}}'**
  String childrenCount(int count);

  /// No description provided for @ageYears.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 year} other{{count} years}}'**
  String ageYears(int count);

  /// No description provided for @receivedAgo.
  ///
  /// In en, this message translates to:
  /// **'Received {time}'**
  String receivedAgo(String time);

  /// No description provided for @refundableAmount.
  ///
  /// In en, this message translates to:
  /// **'{amount} (refundable)'**
  String refundableAmount(String amount);

  /// No description provided for @acceptBookingMessage.
  ///
  /// In en, this message translates to:
  /// **'{name} will be notified that the stay at {hotel} ({dates}) is confirmed.'**
  String acceptBookingMessage(String name, String hotel, String dates);

  /// No description provided for @acceptRentalMessage.
  ///
  /// In en, this message translates to:
  /// **'{name} will be notified that the {car} is reserved for {dates}.'**
  String acceptRentalMessage(String name, String car, String dates);

  /// No description provided for @moreTitle.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreTitle;

  /// No description provided for @verifiedPartnerLabel.
  ///
  /// In en, this message translates to:
  /// **'Verified Partner'**
  String get verifiedPartnerLabel;

  /// No description provided for @yourAccountSection.
  ///
  /// In en, this message translates to:
  /// **'Your Account'**
  String get yourAccountSection;

  /// No description provided for @businessSection.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get businessSection;

  /// No description provided for @moreInfoSection.
  ///
  /// In en, this message translates to:
  /// **'More Info'**
  String get moreInfoSection;

  /// No description provided for @yourProfileItem.
  ///
  /// In en, this message translates to:
  /// **'Your Profile'**
  String get yourProfileItem;

  /// No description provided for @changePasswordItem.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePasswordItem;

  /// No description provided for @notificationsItem.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsItem;

  /// No description provided for @languageItem.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageItem;

  /// No description provided for @addCarForRentItem.
  ///
  /// In en, this message translates to:
  /// **'Add Car For Rent'**
  String get addCarForRentItem;

  /// No description provided for @earningsWalletItem.
  ///
  /// In en, this message translates to:
  /// **'Earnings & Wallet'**
  String get earningsWalletItem;

  /// No description provided for @supportDeskItem.
  ///
  /// In en, this message translates to:
  /// **'Support Desk'**
  String get supportDeskItem;

  /// No description provided for @soonBadge.
  ///
  /// In en, this message translates to:
  /// **'Soon'**
  String get soonBadge;

  /// No description provided for @aboutUsItem.
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get aboutUsItem;

  /// No description provided for @contactUsItem.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUsItem;

  /// No description provided for @supportItem.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get supportItem;

  /// No description provided for @shareAppItem.
  ///
  /// In en, this message translates to:
  /// **'Share App'**
  String get shareAppItem;

  /// No description provided for @termsPrivacyItem.
  ///
  /// In en, this message translates to:
  /// **'Terms & Privacy'**
  String get termsPrivacyItem;

  /// No description provided for @logOutButton.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logOutButton;

  /// No description provided for @logOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get logOutTitle;

  /// No description provided for @logOutMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out of your agent account?'**
  String get logOutMessage;

  /// No description provided for @appVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String appVersion(String version);

  /// No description provided for @shareAppMessage.
  ///
  /// In en, this message translates to:
  /// **'Manage your hotels and rental cars with SB Relax & Travel Seller: {url}'**
  String shareAppMessage(String url);

  /// No description provided for @chooseLanguageTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose Language'**
  String get chooseLanguageTitle;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @accountInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Account Information'**
  String get accountInfoTitle;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @phoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phoneLabel;

  /// No description provided for @phoneInvalidError.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid phone number.'**
  String get phoneInvalidError;

  /// No description provided for @profileSavedMessage.
  ///
  /// In en, this message translates to:
  /// **'Your profile has been updated.'**
  String get profileSavedMessage;

  /// No description provided for @profileUnchangedMessage.
  ///
  /// In en, this message translates to:
  /// **'Nothing to save. Your details are unchanged.'**
  String get profileUnchangedMessage;

  /// No description provided for @emailVerifiedMessage.
  ///
  /// In en, this message translates to:
  /// **'Your email has been verified and updated.'**
  String get emailVerifiedMessage;

  /// No description provided for @codeResentMessage.
  ///
  /// In en, this message translates to:
  /// **'A new code has been sent to your email.'**
  String get codeResentMessage;

  /// No description provided for @verifyNewEmailSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the 4-digit verification code sent to {email}.'**
  String verifyNewEmailSubtitle(String email);

  /// No description provided for @profileLoadError.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load your profile.'**
  String get profileLoadError;

  /// No description provided for @changePasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePasswordTitle;

  /// No description provided for @changePasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use at least 6 characters. Avoid reusing a password from another site.'**
  String get changePasswordSubtitle;

  /// No description provided for @currentPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get currentPasswordLabel;

  /// No description provided for @currentPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Enter current password'**
  String get currentPasswordHint;

  /// No description provided for @samePasswordError.
  ///
  /// In en, this message translates to:
  /// **'The new password must be different from the current one.'**
  String get samePasswordError;

  /// No description provided for @passwordChangedMessage.
  ///
  /// In en, this message translates to:
  /// **'Your password has been changed.'**
  String get passwordChangedMessage;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose which updates you want to receive on this device.'**
  String get notificationsSubtitle;

  /// No description provided for @notifyBookingRequests.
  ///
  /// In en, this message translates to:
  /// **'Hotel booking requests'**
  String get notifyBookingRequests;

  /// No description provided for @notifyBookingRequestsHint.
  ///
  /// In en, this message translates to:
  /// **'New bookings and guest inquiries'**
  String get notifyBookingRequestsHint;

  /// No description provided for @notifyRentalRequests.
  ///
  /// In en, this message translates to:
  /// **'Car rental requests'**
  String get notifyRentalRequests;

  /// No description provided for @notifyRentalRequestsHint.
  ///
  /// In en, this message translates to:
  /// **'New rental requests and customer documents'**
  String get notifyRentalRequestsHint;

  /// No description provided for @notifyListingReviews.
  ///
  /// In en, this message translates to:
  /// **'Listing review updates'**
  String get notifyListingReviews;

  /// No description provided for @notifyListingReviewsHint.
  ///
  /// In en, this message translates to:
  /// **'When a hotel or car is approved or needs changes'**
  String get notifyListingReviewsHint;

  /// No description provided for @notifyNews.
  ///
  /// In en, this message translates to:
  /// **'News & offers'**
  String get notifyNews;

  /// No description provided for @notifyNewsHint.
  ///
  /// In en, this message translates to:
  /// **'Tips and updates from SB Relax Travel'**
  String get notifyNewsHint;

  /// No description provided for @aboutUsTitle.
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get aboutUsTitle;

  /// No description provided for @aboutIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Trusted Partner in the Journey to Global Excellence'**
  String get aboutIntroTitle;

  /// No description provided for @aboutIntroBody.
  ///
  /// In en, this message translates to:
  /// **'At SB Relax Travel, we combine deep expertise with exceptional service to provide comprehensive solutions in travel, company formation, and visa processing, with an unwavering commitment to quality and reliability.'**
  String get aboutIntroBody;

  /// No description provided for @aboutMissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Our Mission'**
  String get aboutMissionTitle;

  /// No description provided for @aboutMissionBody.
  ///
  /// In en, this message translates to:
  /// **'To deliver exceptional travel and company formation services that exceed our clients\' expectations by simplifying complex procedures and providing continuous professional support ensuring their success and peace of mind at every step.'**
  String get aboutMissionBody;

  /// No description provided for @aboutVisionTitle.
  ///
  /// In en, this message translates to:
  /// **'Our Vision'**
  String get aboutVisionTitle;

  /// No description provided for @aboutVisionBody.
  ///
  /// In en, this message translates to:
  /// **'To be the premier, globally trusted destination for individuals and businesses seeking reliable travel and investment solutions, and to set new standards of excellence in delivering tourism and commercial services.'**
  String get aboutVisionBody;

  /// No description provided for @aboutWhyTitle.
  ///
  /// In en, this message translates to:
  /// **'Why Choose Us?'**
  String get aboutWhyTitle;

  /// No description provided for @aboutWhyBody.
  ///
  /// In en, this message translates to:
  /// **'We stand out by providing comprehensive services built on strong pillars that guarantee an unparalleled experience.'**
  String get aboutWhyBody;

  /// No description provided for @aboutTrustTitle.
  ///
  /// In en, this message translates to:
  /// **'Trust & Reliability'**
  String get aboutTrustTitle;

  /// No description provided for @aboutTrustBody.
  ///
  /// In en, this message translates to:
  /// **'We adhere to the highest standards of transparency and integrity in all our dealings to ensure your rights and data security.'**
  String get aboutTrustBody;

  /// No description provided for @aboutExperienceTitle.
  ///
  /// In en, this message translates to:
  /// **'Extensive Experience'**
  String get aboutExperienceTitle;

  /// No description provided for @aboutExperienceBody.
  ///
  /// In en, this message translates to:
  /// **'A team of seasoned experts in processing tourism transactions and company formation to ensure swift execution.'**
  String get aboutExperienceBody;

  /// No description provided for @aboutExcellenceTitle.
  ///
  /// In en, this message translates to:
  /// **'Excellence in Service'**
  String get aboutExcellenceTitle;

  /// No description provided for @aboutExcellenceBody.
  ///
  /// In en, this message translates to:
  /// **'We are dedicated to delivering supreme quality and attention to the finest details to fulfill your needs with utmost professionalism.'**
  String get aboutExcellenceBody;

  /// No description provided for @aboutNetworkTitle.
  ///
  /// In en, this message translates to:
  /// **'Global Network'**
  String get aboutNetworkTitle;

  /// No description provided for @aboutNetworkBody.
  ///
  /// In en, this message translates to:
  /// **'Strong relationships and strategic partnerships in top global destinations to provide you with premium investment and tourism options.'**
  String get aboutNetworkBody;

  /// No description provided for @supportTitle.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get supportTitle;

  /// No description provided for @getInTouchTitle.
  ///
  /// In en, this message translates to:
  /// **'Get in Touch'**
  String get getInTouchTitle;

  /// No description provided for @getInTouchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'re Here to Help You 24/7'**
  String get getInTouchSubtitle;

  /// No description provided for @callUsLabel.
  ///
  /// In en, this message translates to:
  /// **'Call Us'**
  String get callUsLabel;

  /// No description provided for @emailUsLabel.
  ///
  /// In en, this message translates to:
  /// **'Email Us'**
  String get emailUsLabel;

  /// No description provided for @websiteLabel.
  ///
  /// In en, this message translates to:
  /// **'Website'**
  String get websiteLabel;

  /// No description provided for @workingHoursLabel.
  ///
  /// In en, this message translates to:
  /// **'Working Hours'**
  String get workingHoursLabel;

  /// No description provided for @workingHoursWeekdays.
  ///
  /// In en, this message translates to:
  /// **'Monday - Saturday: 08:00 AM - 08:00 PM'**
  String get workingHoursWeekdays;

  /// No description provided for @workingHoursSunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday: 09:00 AM - 05:00 PM'**
  String get workingHoursSunday;

  /// No description provided for @ourOfficesTitle.
  ///
  /// In en, this message translates to:
  /// **'Our Offices'**
  String get ourOfficesTitle;

  /// No description provided for @countryOman.
  ///
  /// In en, this message translates to:
  /// **'Oman'**
  String get countryOman;

  /// No description provided for @countryRwanda.
  ///
  /// In en, this message translates to:
  /// **'Rwanda'**
  String get countryRwanda;

  /// No description provided for @countryBurundi.
  ///
  /// In en, this message translates to:
  /// **'Burundi'**
  String get countryBurundi;

  /// No description provided for @omanOffice.
  ///
  /// In en, this message translates to:
  /// **'Oman Office'**
  String get omanOffice;

  /// No description provided for @rwandaOffice.
  ///
  /// In en, this message translates to:
  /// **'Rwanda Office'**
  String get rwandaOffice;

  /// No description provided for @burundiOffice.
  ///
  /// In en, this message translates to:
  /// **'Burundi Office'**
  String get burundiOffice;

  /// No description provided for @omanOfficeAddress.
  ///
  /// In en, this message translates to:
  /// **'Muscat, Sultanate of Oman'**
  String get omanOfficeAddress;

  /// No description provided for @rwandaOfficeAddress.
  ///
  /// In en, this message translates to:
  /// **'Kigali, Rwanda'**
  String get rwandaOfficeAddress;

  /// No description provided for @burundiOfficeAddress.
  ///
  /// In en, this message translates to:
  /// **'Bujumbura, Burundi'**
  String get burundiOfficeAddress;

  /// No description provided for @contactUsTitle.
  ///
  /// In en, this message translates to:
  /// **'Contact Us'**
  String get contactUsTitle;

  /// No description provided for @contactUsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick how you\'d like to reach our team.'**
  String get contactUsSubtitle;

  /// No description provided for @callAction.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get callAction;

  /// No description provided for @whatsAppAction.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get whatsAppAction;

  /// No description provided for @termsTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms & Privacy'**
  String get termsTitle;

  /// No description provided for @termsUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated: {date}'**
  String termsUpdated(String date);

  /// No description provided for @termsUseTitle.
  ///
  /// In en, this message translates to:
  /// **'Using the seller app'**
  String get termsUseTitle;

  /// No description provided for @termsUseBody.
  ///
  /// In en, this message translates to:
  /// **'The app is for registered partners who list hotels and rental cars with SB Relax Travel. You are responsible for keeping your listings, prices and availability accurate, and for answering booking and rental requests on time.'**
  String get termsUseBody;

  /// No description provided for @termsListingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Listings and reviews'**
  String get termsListingsTitle;

  /// No description provided for @termsListingsBody.
  ///
  /// In en, this message translates to:
  /// **'Every new listing or change is reviewed by our team before it goes live. We may ask for more documents, or decline a listing that does not meet our standards.'**
  String get termsListingsBody;

  /// No description provided for @termsDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Your data'**
  String get termsDataTitle;

  /// No description provided for @termsDataBody.
  ///
  /// In en, this message translates to:
  /// **'We use your account details and documents only to verify your business, process bookings and contact you. Customer details shared with you must be used only for the related booking.'**
  String get termsDataBody;

  /// No description provided for @termsContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Questions'**
  String get termsContactTitle;

  /// No description provided for @termsContactBody.
  ///
  /// In en, this message translates to:
  /// **'For any question about these terms or your data, contact us at {email}.'**
  String termsContactBody(String email);

  /// No description provided for @sendMessageTitle.
  ///
  /// In en, this message translates to:
  /// **'Send Us a Message'**
  String get sendMessageTitle;

  /// No description provided for @contactSupportTitle.
  ///
  /// In en, this message translates to:
  /// **'24/7 Support'**
  String get contactSupportTitle;

  /// No description provided for @contactSupportBody.
  ///
  /// In en, this message translates to:
  /// **'We\'re always here for you'**
  String get contactSupportBody;

  /// No description provided for @contactQuickTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Response'**
  String get contactQuickTitle;

  /// No description provided for @contactQuickBody.
  ///
  /// In en, this message translates to:
  /// **'We reply as soon as possible'**
  String get contactQuickBody;

  /// No description provided for @contactTrustTitle.
  ///
  /// In en, this message translates to:
  /// **'Trusted & Secure'**
  String get contactTrustTitle;

  /// No description provided for @contactTrustBody.
  ///
  /// In en, this message translates to:
  /// **'Your satisfaction is our priority'**
  String get contactTrustBody;

  /// No description provided for @yourNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Your Name'**
  String get yourNameLabel;

  /// No description provided for @yourNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get yourNameHint;

  /// No description provided for @yourEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Your Email'**
  String get yourEmailLabel;

  /// No description provided for @yourEmailHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get yourEmailHint;

  /// No description provided for @yourPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Your Phone Number'**
  String get yourPhoneLabel;

  /// No description provided for @yourPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number'**
  String get yourPhoneHint;

  /// No description provided for @subjectLabel.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get subjectLabel;

  /// No description provided for @subjectHint.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get subjectHint;

  /// No description provided for @yourMessageLabel.
  ///
  /// In en, this message translates to:
  /// **'Your Message'**
  String get yourMessageLabel;

  /// No description provided for @yourMessageHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your message'**
  String get yourMessageHint;

  /// No description provided for @sendButton.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get sendButton;

  /// No description provided for @messageSentMessage.
  ///
  /// In en, this message translates to:
  /// **'Your message has been sent. We\'ll get back to you soon.'**
  String get messageSentMessage;

  /// No description provided for @tabApprovals.
  ///
  /// In en, this message translates to:
  /// **'Approvals'**
  String get tabApprovals;

  /// No description provided for @tabModules.
  ///
  /// In en, this message translates to:
  /// **'Modules'**
  String get tabModules;

  /// No description provided for @tabMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get tabMessages;

  /// No description provided for @adminPortalLabel.
  ///
  /// In en, this message translates to:
  /// **'Admin Portal'**
  String get adminPortalLabel;

  /// No description provided for @superAdminRole.
  ///
  /// In en, this message translates to:
  /// **'Super Admin'**
  String get superAdminRole;

  /// No description provided for @allCountries.
  ///
  /// In en, this message translates to:
  /// **'All countries'**
  String get allCountries;

  /// No description provided for @adminControlPortalTitle.
  ///
  /// In en, this message translates to:
  /// **'Admin Control Portal'**
  String get adminControlPortalTitle;

  /// No description provided for @adminPortalSubtitle.
  ///
  /// In en, this message translates to:
  /// **'SB Relax Travel & Tourism Management System'**
  String get adminPortalSubtitle;

  /// No description provided for @pendingTasksTitle.
  ///
  /// In en, this message translates to:
  /// **'Action Required (Pending Tasks)'**
  String get pendingTasksTitle;

  /// No description provided for @pendingTasksMessage.
  ///
  /// In en, this message translates to:
  /// **'You have applications paid by clients awaiting your official document review.'**
  String get pendingTasksMessage;

  /// No description provided for @eVisasAwaitingReview.
  ///
  /// In en, this message translates to:
  /// **'E-Visas Awaiting Review'**
  String get eVisasAwaitingReview;

  /// No description provided for @companySetupsPending.
  ///
  /// In en, this message translates to:
  /// **'Company Setups Pending'**
  String get companySetupsPending;

  /// No description provided for @totalPendingLabel.
  ///
  /// In en, this message translates to:
  /// **'TOTAL PENDING'**
  String get totalPendingLabel;

  /// No description provided for @todaysProfitLabel.
  ///
  /// In en, this message translates to:
  /// **'TODAY\'S PROFIT'**
  String get todaysProfitLabel;

  /// No description provided for @monthProfitLabel.
  ///
  /// In en, this message translates to:
  /// **'THIS MONTH\'S PROFIT'**
  String get monthProfitLabel;

  /// No description provided for @totalSalesLabel.
  ///
  /// In en, this message translates to:
  /// **'TOTAL SALES'**
  String get totalSalesLabel;

  /// No description provided for @usdAmount.
  ///
  /// In en, this message translates to:
  /// **'USD {amount}'**
  String usdAmount(String amount);

  /// No description provided for @recentFlightBookingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Recent Flight Bookings (API Status)'**
  String get recentFlightBookingsTitle;

  /// No description provided for @flightApiActive.
  ///
  /// In en, this message translates to:
  /// **'{provider} Active'**
  String flightApiActive(String provider);

  /// No description provided for @flightApiInactive.
  ///
  /// In en, this message translates to:
  /// **'{provider} Offline'**
  String flightApiInactive(String provider);

  /// No description provided for @flightStatusConfirmed.
  ///
  /// In en, this message translates to:
  /// **'CONFIRMED'**
  String get flightStatusConfirmed;

  /// No description provided for @flightStatusPending.
  ///
  /// In en, this message translates to:
  /// **'PENDING'**
  String get flightStatusPending;

  /// No description provided for @flightStatusExpired.
  ///
  /// In en, this message translates to:
  /// **'EXPIRED'**
  String get flightStatusExpired;

  /// No description provided for @managerSectionComingSoon.
  ///
  /// In en, this message translates to:
  /// **'This section is coming soon.'**
  String get managerSectionComingSoon;

  /// No description provided for @moduleFlightBookings.
  ///
  /// In en, this message translates to:
  /// **'Flight Bookings'**
  String get moduleFlightBookings;

  /// No description provided for @moduleEVisas.
  ///
  /// In en, this message translates to:
  /// **'E-Visas'**
  String get moduleEVisas;

  /// No description provided for @moduleBusinessSetup.
  ///
  /// In en, this message translates to:
  /// **'Business Setup'**
  String get moduleBusinessSetup;

  /// No description provided for @moduleHotelListings.
  ///
  /// In en, this message translates to:
  /// **'Hotel Listings'**
  String get moduleHotelListings;

  /// No description provided for @moduleCarListings.
  ///
  /// In en, this message translates to:
  /// **'Car Listings'**
  String get moduleCarListings;

  /// No description provided for @moduleTouristTrips.
  ///
  /// In en, this message translates to:
  /// **'Tourist Trips'**
  String get moduleTouristTrips;

  /// No description provided for @moduleMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get moduleMessages;

  /// No description provided for @moduleNewsletter.
  ///
  /// In en, this message translates to:
  /// **'Newsletter'**
  String get moduleNewsletter;

  /// No description provided for @moduleRolesPermissions.
  ///
  /// In en, this message translates to:
  /// **'Roles & Permissions'**
  String get moduleRolesPermissions;

  /// No description provided for @accessWriteReply.
  ///
  /// In en, this message translates to:
  /// **'Write & Reply'**
  String get accessWriteReply;

  /// No description provided for @accessRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get accessRead;

  /// No description provided for @targetCountryLabel.
  ///
  /// In en, this message translates to:
  /// **'Target Country'**
  String get targetCountryLabel;

  /// No description provided for @passportLabel.
  ///
  /// In en, this message translates to:
  /// **'Passport'**
  String get passportLabel;

  /// No description provided for @submittedOnLabel.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get submittedOnLabel;

  /// No description provided for @proposedNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Proposed Name'**
  String get proposedNameLabel;

  /// No description provided for @altNamesLabel.
  ///
  /// In en, this message translates to:
  /// **'Alt'**
  String get altNamesLabel;

  /// No description provided for @packageLabel.
  ///
  /// In en, this message translates to:
  /// **'Package'**
  String get packageLabel;

  /// No description provided for @agentLabel.
  ///
  /// In en, this message translates to:
  /// **'Agent'**
  String get agentLabel;

  /// No description provided for @approvalSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get approvalSubmitted;

  /// No description provided for @approvalUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Under Review'**
  String get approvalUnderReview;

  /// No description provided for @reviewButton.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get reviewButton;

  /// No description provided for @viewManageButton.
  ///
  /// In en, this message translates to:
  /// **'View & Manage'**
  String get viewManageButton;

  /// No description provided for @submittedWithAge.
  ///
  /// In en, this message translates to:
  /// **'{date} · {days}d'**
  String submittedWithAge(String date, int days);

  /// No description provided for @approvalApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get approvalApproved;

  /// No description provided for @approvalRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get approvalRejected;

  /// No description provided for @approvalCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get approvalCancelled;

  /// No description provided for @statTotalApplications.
  ///
  /// In en, this message translates to:
  /// **'Total Applications'**
  String get statTotalApplications;

  /// No description provided for @statApprovedVisas.
  ///
  /// In en, this message translates to:
  /// **'Approved Visas'**
  String get statApprovedVisas;

  /// No description provided for @statRejectedCancelled.
  ///
  /// In en, this message translates to:
  /// **'Rejected / Cancelled'**
  String get statRejectedCancelled;

  /// No description provided for @statSupportedCountries.
  ///
  /// In en, this message translates to:
  /// **'Supported Countries'**
  String get statSupportedCountries;

  /// No description provided for @eVisaApplicationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Electronic Visa Applications'**
  String get eVisaApplicationsTitle;

  /// No description provided for @filterSortButton.
  ///
  /// In en, this message translates to:
  /// **'Filter & Sort'**
  String get filterSortButton;

  /// No description provided for @applicationReviewCenterTitle.
  ///
  /// In en, this message translates to:
  /// **'Application Review Center'**
  String get applicationReviewCenterTitle;

  /// No description provided for @digitalPassportLabel.
  ///
  /// In en, this message translates to:
  /// **'DIGITAL PASSPORT'**
  String get digitalPassportLabel;

  /// No description provided for @eVisaDeptLabel.
  ///
  /// In en, this message translates to:
  /// **'E-VISA DEPT'**
  String get eVisaDeptLabel;

  /// No description provided for @fullNameCaps.
  ///
  /// In en, this message translates to:
  /// **'FULL NAME'**
  String get fullNameCaps;

  /// No description provided for @passportNoCaps.
  ///
  /// In en, this message translates to:
  /// **'PASSPORT NO.'**
  String get passportNoCaps;

  /// No description provided for @authorityCaps.
  ///
  /// In en, this message translates to:
  /// **'AUTHORITY'**
  String get authorityCaps;

  /// No description provided for @dateOfBirthCaps.
  ///
  /// In en, this message translates to:
  /// **'DATE OF BIRTH'**
  String get dateOfBirthCaps;

  /// No description provided for @dateOfExpiryCaps.
  ///
  /// In en, this message translates to:
  /// **'DATE OF EXPIRY'**
  String get dateOfExpiryCaps;

  /// No description provided for @travelContactDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'TRAVEL & CONTACT DETAILS'**
  String get travelContactDetailsTitle;

  /// No description provided for @destinationLabel.
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get destinationLabel;

  /// No description provided for @travelDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Travel Date'**
  String get travelDateLabel;

  /// No description provided for @stayDurationLabel.
  ///
  /// In en, this message translates to:
  /// **'Stay Duration'**
  String get stayDurationLabel;

  /// No description provided for @visitPurposeLabel.
  ///
  /// In en, this message translates to:
  /// **'Visit Purpose'**
  String get visitPurposeLabel;

  /// No description provided for @directContactLabel.
  ///
  /// In en, this message translates to:
  /// **'Direct Contact Info'**
  String get directContactLabel;

  /// No description provided for @applicationDocumentsTitle.
  ///
  /// In en, this message translates to:
  /// **'APPLICATION DOCUMENTS'**
  String get applicationDocumentsTitle;

  /// No description provided for @fileSizeKb.
  ///
  /// In en, this message translates to:
  /// **'{size} KB'**
  String fileSizeKb(int size);

  /// No description provided for @reviewVerificationTitle.
  ///
  /// In en, this message translates to:
  /// **'REVIEW & VERIFICATION STATUS'**
  String get reviewVerificationTitle;

  /// No description provided for @setApplicationStatus.
  ///
  /// In en, this message translates to:
  /// **'Set Application Status'**
  String get setApplicationStatus;

  /// No description provided for @reviewerNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Official Reviewer Notes'**
  String get reviewerNotesLabel;

  /// No description provided for @applyDecisionButton.
  ///
  /// In en, this message translates to:
  /// **'Apply Decision'**
  String get applyDecisionButton;

  /// No description provided for @decisionAppliedMessage.
  ///
  /// In en, this message translates to:
  /// **'Decision applied.'**
  String get decisionAppliedMessage;

  /// No description provided for @documentPreviewUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Document preview isn\'t available yet.'**
  String get documentPreviewUnavailable;

  /// No description provided for @activeBusinessSetupRequests.
  ///
  /// In en, this message translates to:
  /// **'Active Business Setup Requests'**
  String get activeBusinessSetupRequests;

  /// No description provided for @totalRequestsCount.
  ///
  /// In en, this message translates to:
  /// **'Total: {count} requests'**
  String totalRequestsCount(int count);

  /// No description provided for @manageCompanyRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'Manage Company Request'**
  String get manageCompanyRequestTitle;

  /// No description provided for @referenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Ref: {reference}'**
  String referenceLabel(String reference);

  /// No description provided for @dynamicFormDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Dynamic Form Data'**
  String get dynamicFormDataTitle;

  /// No description provided for @noDynamicData.
  ///
  /// In en, this message translates to:
  /// **'No dynamic data recorded for this application'**
  String get noDynamicData;

  /// No description provided for @companySetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Company Setup'**
  String get companySetupTitle;

  /// No description provided for @proposedNamesCaps.
  ///
  /// In en, this message translates to:
  /// **'PROPOSED NAMES'**
  String get proposedNamesCaps;

  /// No description provided for @countryLegalEntityCaps.
  ///
  /// In en, this message translates to:
  /// **'COUNTRY & LEGAL ENTITY'**
  String get countryLegalEntityCaps;

  /// No description provided for @selectedPackageCaps.
  ///
  /// In en, this message translates to:
  /// **'SELECTED PACKAGE'**
  String get selectedPackageCaps;

  /// No description provided for @businessActivityCaps.
  ///
  /// In en, this message translates to:
  /// **'BUSINESS ACTIVITY'**
  String get businessActivityCaps;

  /// No description provided for @registeredAddressCaps.
  ///
  /// In en, this message translates to:
  /// **'REGISTERED ADDRESS'**
  String get registeredAddressCaps;

  /// No description provided for @notAvailableValue.
  ///
  /// In en, this message translates to:
  /// **'(N/A)'**
  String get notAvailableValue;

  /// No description provided for @capitalDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Capital Details'**
  String get capitalDetailsTitle;

  /// No description provided for @totalCapitalCaps.
  ///
  /// In en, this message translates to:
  /// **'TOTAL CAPITAL'**
  String get totalCapitalCaps;

  /// No description provided for @shareValueCaps.
  ///
  /// In en, this message translates to:
  /// **'SHARE VALUE'**
  String get shareValueCaps;

  /// No description provided for @sharesCountCaps.
  ///
  /// In en, this message translates to:
  /// **'SHARES COUNT'**
  String get sharesCountCaps;

  /// No description provided for @agentOfferPricingTitle.
  ///
  /// In en, this message translates to:
  /// **'Agent Offer & Request Pricing'**
  String get agentOfferPricingTitle;

  /// No description provided for @agentCodeCaps.
  ///
  /// In en, this message translates to:
  /// **'AGENT / CODE'**
  String get agentCodeCaps;

  /// No description provided for @basePriceCaps.
  ///
  /// In en, this message translates to:
  /// **'BASE PRICE'**
  String get basePriceCaps;

  /// No description provided for @discountCaps.
  ///
  /// In en, this message translates to:
  /// **'DISCOUNT'**
  String get discountCaps;

  /// No description provided for @finalTotalCaps.
  ///
  /// In en, this message translates to:
  /// **'FINAL TOTAL'**
  String get finalTotalCaps;

  /// No description provided for @amountWithCurrency.
  ///
  /// In en, this message translates to:
  /// **'{amount} {currency}'**
  String amountWithCurrency(String amount, String currency);

  /// No description provided for @partnersDirectorsTitle.
  ///
  /// In en, this message translates to:
  /// **'Partners & Directors'**
  String get partnersDirectorsTitle;

  /// No description provided for @ownershipLabel.
  ///
  /// In en, this message translates to:
  /// **'Ownership:'**
  String get ownershipLabel;

  /// No description provided for @emailColonLabel.
  ///
  /// In en, this message translates to:
  /// **'Email:'**
  String get emailColonLabel;

  /// No description provided for @phoneColonLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone:'**
  String get phoneColonLabel;

  /// No description provided for @percentValue.
  ///
  /// In en, this message translates to:
  /// **'{value}%'**
  String percentValue(String value);

  /// No description provided for @documentsVerificationTitle.
  ///
  /// In en, this message translates to:
  /// **'Documents Verification'**
  String get documentsVerificationTitle;

  /// No description provided for @documentOwner.
  ///
  /// In en, this message translates to:
  /// **'({name})'**
  String documentOwner(String name);

  /// No description provided for @previewButton.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get previewButton;

  /// No description provided for @advisorDecisionTitle.
  ///
  /// In en, this message translates to:
  /// **'Advisor Decision'**
  String get advisorDecisionTitle;

  /// No description provided for @workflowStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Workflow Status (System) *'**
  String get workflowStatusLabel;

  /// No description provided for @workflowStatusHint.
  ///
  /// In en, this message translates to:
  /// **'The system enum driving overview stats and dashboard pending counters.'**
  String get workflowStatusHint;

  /// No description provided for @approvedCompleted.
  ///
  /// In en, this message translates to:
  /// **'Approved / Completed'**
  String get approvedCompleted;

  /// No description provided for @customerStatusNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Customer-Facing Status Note'**
  String get customerStatusNoteTitle;

  /// No description provided for @customerStatusNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Optional free-text note shown to customer without hiding the workflow status.'**
  String get customerStatusNoteHint;

  /// No description provided for @advisorNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Advisor Notes (Visible to Customer)'**
  String get advisorNotesLabel;

  /// No description provided for @emailAttachmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Email an attachment to the customer'**
  String get emailAttachmentTitle;

  /// No description provided for @emailAttachmentHint.
  ///
  /// In en, this message translates to:
  /// **'The file is sent only to the email stored on this request and is not saved on the server.'**
  String get emailAttachmentHint;

  /// No description provided for @attachmentLabel.
  ///
  /// In en, this message translates to:
  /// **'Attachment (PDF or image, up to 5MB)'**
  String get attachmentLabel;

  /// No description provided for @emailSubjectLabel.
  ///
  /// In en, this message translates to:
  /// **'Email subject (optional)'**
  String get emailSubjectLabel;

  /// No description provided for @customerMessageLabel.
  ///
  /// In en, this message translates to:
  /// **'Message to customer (optional)'**
  String get customerMessageLabel;

  /// No description provided for @sendAttachmentButton.
  ///
  /// In en, this message translates to:
  /// **'Send attachment to customer'**
  String get sendAttachmentButton;

  /// No description provided for @saveStatusButton.
  ///
  /// In en, this message translates to:
  /// **'Save Status'**
  String get saveStatusButton;

  /// No description provided for @statusSavedMessage.
  ///
  /// In en, this message translates to:
  /// **'Status saved.'**
  String get statusSavedMessage;

  /// No description provided for @attachmentSentMessage.
  ///
  /// In en, this message translates to:
  /// **'Attachment sent to the customer.'**
  String get attachmentSentMessage;

  /// No description provided for @attachmentRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Choose a file to send.'**
  String get attachmentRequiredError;

  /// No description provided for @attachmentTooLargeError.
  ///
  /// In en, this message translates to:
  /// **'The file must be 5MB or smaller.'**
  String get attachmentTooLargeError;

  /// No description provided for @attachmentTypeError.
  ///
  /// In en, this message translates to:
  /// **'Only PDF or image files can be sent.'**
  String get attachmentTypeError;

  /// No description provided for @agentAccountsTitle.
  ///
  /// In en, this message translates to:
  /// **'Agent Accounts'**
  String get agentAccountsTitle;

  /// No description provided for @agentAccountsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'New, active & suspended agent accounts'**
  String get agentAccountsSubtitle;

  /// No description provided for @hotelListingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review & publish properties'**
  String get hotelListingsSubtitle;

  /// No description provided for @statNewApplications.
  ///
  /// In en, this message translates to:
  /// **'New Applications'**
  String get statNewApplications;

  /// No description provided for @newCountValue.
  ///
  /// In en, this message translates to:
  /// **'{count} new'**
  String newCountValue(int count);

  /// No description provided for @statApprovedActive.
  ///
  /// In en, this message translates to:
  /// **'Approved & Active'**
  String get statApprovedActive;

  /// No description provided for @statRejectedApplications.
  ///
  /// In en, this message translates to:
  /// **'Rejected Applications'**
  String get statRejectedApplications;

  /// No description provided for @statAllAccounts.
  ///
  /// In en, this message translates to:
  /// **'All Accounts'**
  String get statAllAccounts;

  /// No description provided for @pendingAgentApplicationsTitle.
  ///
  /// In en, this message translates to:
  /// **'New Agent Applications Pending Review'**
  String get pendingAgentApplicationsTitle;

  /// No description provided for @accountsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{(1 account)} other{({count} accounts)}}'**
  String accountsCount(int count);

  /// No description provided for @itemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{(1 item)} other{({count} items)}}'**
  String itemsCount(int count);

  /// No description provided for @statTotalListings.
  ///
  /// In en, this message translates to:
  /// **'Total Listings'**
  String get statTotalListings;

  /// No description provided for @statNewSubmissions.
  ///
  /// In en, this message translates to:
  /// **'New Submissions'**
  String get statNewSubmissions;

  /// No description provided for @hotelStatusNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get hotelStatusNew;

  /// No description provided for @filterInReview.
  ///
  /// In en, this message translates to:
  /// **'In Review'**
  String get filterInReview;

  /// No description provided for @hotelListingApplicationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Hotel Listing Applications'**
  String get hotelListingApplicationsTitle;

  /// No description provided for @contactWhatsAppLabel.
  ///
  /// In en, this message translates to:
  /// **'Contact & WhatsApp'**
  String get contactWhatsAppLabel;

  /// No description provided for @emailVerificationLabel.
  ///
  /// In en, this message translates to:
  /// **'Email Verification'**
  String get emailVerificationLabel;

  /// No description provided for @unverifiedValue.
  ///
  /// In en, this message translates to:
  /// **'Unverified'**
  String get unverifiedValue;

  /// No description provided for @verifiedValue.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get verifiedValue;

  /// No description provided for @registrationAuditLabel.
  ///
  /// In en, this message translates to:
  /// **'Registration & Audit'**
  String get registrationAuditLabel;

  /// No description provided for @viewButton.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get viewButton;

  /// No description provided for @approveAction.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get approveAction;

  /// No description provided for @rejectAction.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get rejectAction;

  /// No description provided for @emailMustBeVerifiedHint.
  ///
  /// In en, this message translates to:
  /// **'Email must be verified first'**
  String get emailMustBeVerifiedHint;

  /// No description provided for @agentStatusPendingEmail.
  ///
  /// In en, this message translates to:
  /// **'Pending Email'**
  String get agentStatusPendingEmail;

  /// No description provided for @agentStatusPendingReview.
  ///
  /// In en, this message translates to:
  /// **'Pending Review'**
  String get agentStatusPendingReview;

  /// No description provided for @agentStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get agentStatusActive;

  /// No description provided for @agentStatusSuspended.
  ///
  /// In en, this message translates to:
  /// **'Suspended'**
  String get agentStatusSuspended;

  /// No description provided for @locationLabel.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get locationLabel;

  /// No description provided for @ownerContactLabel.
  ///
  /// In en, this message translates to:
  /// **'Owner / Contact'**
  String get ownerContactLabel;

  /// No description provided for @submittedLabel.
  ///
  /// In en, this message translates to:
  /// **'Submitted'**
  String get submittedLabel;

  /// No description provided for @pricePerNight.
  ///
  /// In en, this message translates to:
  /// **'{price} / night'**
  String pricePerNight(String price);

  /// No description provided for @roomsLower.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 room} other{{count} rooms}}'**
  String roomsLower(int count);

  /// No description provided for @guestsLower.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 guest} other{{count} guests}}'**
  String guestsLower(int count);

  /// No description provided for @registeredOn.
  ///
  /// In en, this message translates to:
  /// **'Registered: {date}'**
  String registeredOn(String date);

  /// No description provided for @personalAgencyInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Personal & Agency Info'**
  String get personalAgencyInfoTitle;

  /// No description provided for @agentNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Agent Name:'**
  String get agentNameLabel;

  /// No description provided for @companyNameColonLabel.
  ///
  /// In en, this message translates to:
  /// **'Company Name:'**
  String get companyNameColonLabel;

  /// No description provided for @emailVerificationColonLabel.
  ///
  /// In en, this message translates to:
  /// **'Email Verification:'**
  String get emailVerificationColonLabel;

  /// No description provided for @accountIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Account ID:'**
  String get accountIdLabel;

  /// No description provided for @notVerifiedValue.
  ///
  /// In en, this message translates to:
  /// **'Not verified'**
  String get notVerifiedValue;

  /// No description provided for @chatWithAgentWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Chat with Agent via WhatsApp'**
  String get chatWithAgentWhatsApp;

  /// No description provided for @chatViaWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Chat via WhatsApp'**
  String get chatViaWhatsApp;

  /// No description provided for @administrativeDecisionTitle.
  ///
  /// In en, this message translates to:
  /// **'Administrative Decision'**
  String get administrativeDecisionTitle;

  /// No description provided for @decisionApproveActivate.
  ///
  /// In en, this message translates to:
  /// **'Approve & Activate'**
  String get decisionApproveActivate;

  /// No description provided for @decisionApproveActivateHint.
  ///
  /// In en, this message translates to:
  /// **'Grants full access to agent portal and listing hotels'**
  String get decisionApproveActivateHint;

  /// No description provided for @decisionSuspendAccount.
  ///
  /// In en, this message translates to:
  /// **'Suspend Account'**
  String get decisionSuspendAccount;

  /// No description provided for @decisionSuspendAccountHint.
  ///
  /// In en, this message translates to:
  /// **'Temporarily disables agent access and notifies them'**
  String get decisionSuspendAccountHint;

  /// No description provided for @decisionReturnUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Return Under Review'**
  String get decisionReturnUnderReview;

  /// No description provided for @decisionReturnUnderReviewHint.
  ///
  /// In en, this message translates to:
  /// **'Keep on hold for further verification'**
  String get decisionReturnUnderReviewHint;

  /// No description provided for @decisionRejectApplication.
  ///
  /// In en, this message translates to:
  /// **'Reject Application'**
  String get decisionRejectApplication;

  /// No description provided for @decisionRejectApplicationHint.
  ///
  /// In en, this message translates to:
  /// **'Reject with explanation sent via email'**
  String get decisionRejectApplicationHint;

  /// No description provided for @adminNotesRequiredLabel.
  ///
  /// In en, this message translates to:
  /// **'Admin Notes or Reason (Required for rejection):'**
  String get adminNotesRequiredLabel;

  /// No description provided for @rejectionReasonRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Add a reason before rejecting.'**
  String get rejectionReasonRequiredError;

  /// No description provided for @emailNotVerifiedError.
  ///
  /// In en, this message translates to:
  /// **'The agent must verify their email before approval.'**
  String get emailNotVerifiedError;

  /// No description provided for @emailCopiedMessage.
  ///
  /// In en, this message translates to:
  /// **'Email copied.'**
  String get emailCopiedMessage;

  /// No description provided for @copyEmailTooltip.
  ///
  /// In en, this message translates to:
  /// **'Copy email'**
  String get copyEmailTooltip;

  /// No description provided for @hotelDescriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Hotel Description'**
  String get hotelDescriptionTitle;

  /// No description provided for @locationAddressTitle.
  ///
  /// In en, this message translates to:
  /// **'Location & Address'**
  String get locationAddressTitle;

  /// No description provided for @addressWithCountry.
  ///
  /// In en, this message translates to:
  /// **'{address} ({country})'**
  String addressWithCountry(String address, String country);

  /// No description provided for @latitudeValue.
  ///
  /// In en, this message translates to:
  /// **'Lat: {value}'**
  String latitudeValue(String value);

  /// No description provided for @longitudeValue.
  ///
  /// In en, this message translates to:
  /// **'Lng: {value}'**
  String longitudeValue(String value);

  /// No description provided for @openInGoogleMaps.
  ///
  /// In en, this message translates to:
  /// **'Open in Google Maps'**
  String get openInGoogleMaps;

  /// No description provided for @roomsCapacityTypesTitle.
  ///
  /// In en, this message translates to:
  /// **'Hotel Rooms Capacity & Types'**
  String get roomsCapacityTypesTitle;

  /// No description provided for @totalRoomsCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Rooms Count:'**
  String get totalRoomsCountLabel;

  /// No description provided for @primaryRoomTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Primary Room Type:'**
  String get primaryRoomTypeLabel;

  /// No description provided for @roomTypesPricingLabel.
  ///
  /// In en, this message translates to:
  /// **'Room Types & Individual Pricing:'**
  String get roomTypesPricingLabel;

  /// No description provided for @primaryTag.
  ///
  /// In en, this message translates to:
  /// **'PRIMARY'**
  String get primaryTag;

  /// No description provided for @ownerInformationTitle.
  ///
  /// In en, this message translates to:
  /// **'Owner Information'**
  String get ownerInformationTitle;

  /// No description provided for @fullNameColonLabel.
  ///
  /// In en, this message translates to:
  /// **'Full Name:'**
  String get fullNameColonLabel;

  /// No description provided for @proposedPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Proposed Price:'**
  String get proposedPriceLabel;

  /// No description provided for @registeredAccountLabel.
  ///
  /// In en, this message translates to:
  /// **'Registered Account:'**
  String get registeredAccountLabel;

  /// No description provided for @accountWithEmail.
  ///
  /// In en, this message translates to:
  /// **'{name} ({email})'**
  String accountWithEmail(String name, String email);

  /// No description provided for @decisionApprovePublish.
  ///
  /// In en, this message translates to:
  /// **'Approve & Publish'**
  String get decisionApprovePublish;

  /// No description provided for @decisionApprovePublishHint.
  ///
  /// In en, this message translates to:
  /// **'Hotel will be approved and visible for booking'**
  String get decisionApprovePublishHint;

  /// No description provided for @decisionPutUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Put Under Review'**
  String get decisionPutUnderReview;

  /// No description provided for @decisionPutUnderReviewHint.
  ///
  /// In en, this message translates to:
  /// **'Keep on hold for clarification or owner edits'**
  String get decisionPutUnderReviewHint;

  /// No description provided for @decisionRejectListing.
  ///
  /// In en, this message translates to:
  /// **'Reject Listing'**
  String get decisionRejectListing;

  /// No description provided for @decisionRejectListingHint.
  ///
  /// In en, this message translates to:
  /// **'Reject the hotel with explanation notes'**
  String get decisionRejectListingHint;

  /// No description provided for @adminCommentsOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Admin Comments & Notes (Optional)'**
  String get adminCommentsOptionalLabel;

  /// No description provided for @photoCounter.
  ///
  /// In en, this message translates to:
  /// **'{current} / {total}'**
  String photoCounter(int current, int total);

  /// No description provided for @nothingToReview.
  ///
  /// In en, this message translates to:
  /// **'Nothing to review here.'**
  String get nothingToReview;

  /// No description provided for @emailAddressColonLabel.
  ///
  /// In en, this message translates to:
  /// **'Email Address:'**
  String get emailAddressColonLabel;

  /// No description provided for @phoneNumberColonLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone Number:'**
  String get phoneNumberColonLabel;

  /// No description provided for @facilitiesAndServicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Facilities & Services'**
  String get facilitiesAndServicesTitle;

  /// No description provided for @carListingsOverline.
  ///
  /// In en, this message translates to:
  /// **'FLEET CONTROL'**
  String get carListingsOverline;

  /// No description provided for @carListingRequestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Car listing requests'**
  String get carListingRequestsTitle;

  /// No description provided for @carListingRequestsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review vehicle data and private verification documents before publishing.'**
  String get carListingRequestsSubtitle;

  /// No description provided for @carSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search reference, car, or agent...'**
  String get carSearchHint;

  /// No description provided for @priceLabel.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get priceLabel;

  /// No description provided for @dateLabel.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get dateLabel;

  /// No description provided for @vehicleSectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get vehicleSectionTitle;

  /// No description provided for @vinLabel.
  ///
  /// In en, this message translates to:
  /// **'VIN'**
  String get vinLabel;

  /// No description provided for @plateLabel.
  ///
  /// In en, this message translates to:
  /// **'Plate'**
  String get plateLabel;

  /// No description provided for @transmissionDriveLabel.
  ///
  /// In en, this message translates to:
  /// **'Transmission / Drive'**
  String get transmissionDriveLabel;

  /// No description provided for @seatsDoorsLabel.
  ///
  /// In en, this message translates to:
  /// **'Seats / Doors'**
  String get seatsDoorsLabel;

  /// No description provided for @fuelLabel.
  ///
  /// In en, this message translates to:
  /// **'Fuel'**
  String get fuelLabel;

  /// No description provided for @agentAndContactTitle.
  ///
  /// In en, this message translates to:
  /// **'Agent & contact'**
  String get agentAndContactTitle;

  /// No description provided for @companyLabel.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get companyLabel;

  /// No description provided for @nameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nameLabel;

  /// No description provided for @pricingAndTermsTitle.
  ///
  /// In en, this message translates to:
  /// **'Pricing & terms'**
  String get pricingAndTermsTitle;

  /// No description provided for @dailyLabel.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get dailyLabel;

  /// No description provided for @depositLabel.
  ///
  /// In en, this message translates to:
  /// **'Deposit'**
  String get depositLabel;

  /// No description provided for @mileageLabel.
  ///
  /// In en, this message translates to:
  /// **'Mileage'**
  String get mileageLabel;

  /// No description provided for @registrationAndInsuranceTitle.
  ///
  /// In en, this message translates to:
  /// **'Registration & insurance'**
  String get registrationAndInsuranceTitle;

  /// No description provided for @privateDocumentsTitle.
  ///
  /// In en, this message translates to:
  /// **'Private documents — administration only'**
  String get privateDocumentsTitle;

  /// No description provided for @administrationDecisionTitle.
  ///
  /// In en, this message translates to:
  /// **'Administration decision'**
  String get administrationDecisionTitle;

  /// No description provided for @adminNotesOrRejectionHint.
  ///
  /// In en, this message translates to:
  /// **'Administration notes or rejection reason...'**
  String get adminNotesOrRejectionHint;

  /// No description provided for @saveDecisionButton.
  ///
  /// In en, this message translates to:
  /// **'Save decision'**
  String get saveDecisionButton;

  /// No description provided for @weeklyDiscountShortLabel.
  ///
  /// In en, this message translates to:
  /// **'Weekly discount'**
  String get weeklyDiscountShortLabel;

  /// No description provided for @monthlyDiscountShortLabel.
  ///
  /// In en, this message translates to:
  /// **'Monthly discount'**
  String get monthlyDiscountShortLabel;

  /// No description provided for @registrationExpiryShortLabel.
  ///
  /// In en, this message translates to:
  /// **'Registration expiry'**
  String get registrationExpiryShortLabel;

  /// No description provided for @insuranceTypeShortLabel.
  ///
  /// In en, this message translates to:
  /// **'Insurance type'**
  String get insuranceTypeShortLabel;

  /// No description provided for @insuranceCompanyShortLabel.
  ///
  /// In en, this message translates to:
  /// **'Insurance company'**
  String get insuranceCompanyShortLabel;

  /// No description provided for @insuranceExpiryShortLabel.
  ///
  /// In en, this message translates to:
  /// **'Insurance expiry'**
  String get insuranceExpiryShortLabel;

  /// No description provided for @statTotalBookings.
  ///
  /// In en, this message translates to:
  /// **'Total Bookings'**
  String get statTotalBookings;

  /// No description provided for @statIssuedTickets.
  ///
  /// In en, this message translates to:
  /// **'Issued Tickets'**
  String get statIssuedTickets;

  /// No description provided for @statFlightRevenue.
  ///
  /// In en, this message translates to:
  /// **'Flight Revenue'**
  String get statFlightRevenue;

  /// No description provided for @statCancellations.
  ///
  /// In en, this message translates to:
  /// **'Cancellations'**
  String get statCancellations;

  /// No description provided for @statActiveMarkups.
  ///
  /// In en, this message translates to:
  /// **'Active Markups'**
  String get statActiveMarkups;

  /// No description provided for @activeFlightBookingsLogTitle.
  ///
  /// In en, this message translates to:
  /// **'Active Flight Bookings Log'**
  String get activeFlightBookingsLogTitle;

  /// No description provided for @exportCsvButton.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get exportCsvButton;

  /// No description provided for @filterExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get filterExpired;

  /// No description provided for @flightStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'CANCELLED'**
  String get flightStatusCancelled;

  /// No description provided for @customerLabel.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get customerLabel;

  /// No description provided for @eTicketNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'E-Ticket Number'**
  String get eTicketNumberLabel;

  /// No description provided for @flightAndRouteLabel.
  ///
  /// In en, this message translates to:
  /// **'Flight & Route'**
  String get flightAndRouteLabel;

  /// No description provided for @paymentStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment Status'**
  String get paymentStatusLabel;

  /// No description provided for @notIssuedValue.
  ///
  /// In en, this message translates to:
  /// **'Not issued'**
  String get notIssuedValue;

  /// No description provided for @viewJourneyDetailsButton.
  ///
  /// In en, this message translates to:
  /// **'View Full Journey & Passenger Details'**
  String get viewJourneyDetailsButton;

  /// No description provided for @nothingToExportMessage.
  ///
  /// In en, this message translates to:
  /// **'No bookings to export.'**
  String get nothingToExportMessage;

  /// No description provided for @pnrTicketLine.
  ///
  /// In en, this message translates to:
  /// **'PNR: {pnr} · Ticket ID: {ticketId}'**
  String pnrTicketLine(String pnr, String ticketId);

  /// No description provided for @journeyDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'JOURNEY DETAILS'**
  String get journeyDetailsTitle;

  /// No description provided for @durationHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String durationHoursMinutes(int hours, int minutes);

  /// No description provided for @nonStopLabel.
  ///
  /// In en, this message translates to:
  /// **'Non-stop'**
  String get nonStopLabel;

  /// No description provided for @stopsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 stop} other{{count} stops}}'**
  String stopsCount(int count);

  /// No description provided for @departFromAirport.
  ///
  /// In en, this message translates to:
  /// **'Depart from {airport}'**
  String departFromAirport(String airport);

  /// No description provided for @arriveAtAirport.
  ///
  /// In en, this message translates to:
  /// **'Arrive at {airport}'**
  String arriveAtAirport(String airport);

  /// No description provided for @flightDurationLine.
  ///
  /// In en, this message translates to:
  /// **'Flight duration: {duration}'**
  String flightDurationLine(String duration);

  /// No description provided for @aircraftLabel.
  ///
  /// In en, this message translates to:
  /// **'Aircraft'**
  String get aircraftLabel;

  /// No description provided for @flightNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Flight No.'**
  String get flightNumberLabel;

  /// No description provided for @cabinBaggageLabel.
  ///
  /// In en, this message translates to:
  /// **'Cabin Baggage'**
  String get cabinBaggageLabel;

  /// No description provided for @checkedBaggageLabel.
  ///
  /// In en, this message translates to:
  /// **'Checked Baggage'**
  String get checkedBaggageLabel;

  /// No description provided for @policiesConditionsTitle.
  ///
  /// In en, this message translates to:
  /// **'POLICIES & CONDITIONS'**
  String get policiesConditionsTitle;

  /// No description provided for @flightChangePolicyLabel.
  ///
  /// In en, this message translates to:
  /// **'Flight change policy'**
  String get flightChangePolicyLabel;

  /// No description provided for @orderChangePolicyLabel.
  ///
  /// In en, this message translates to:
  /// **'Order change policy'**
  String get orderChangePolicyLabel;

  /// No description provided for @orderRefundPolicyLabel.
  ///
  /// In en, this message translates to:
  /// **'Order refund policy'**
  String get orderRefundPolicyLabel;

  /// No description provided for @passengersTitle.
  ///
  /// In en, this message translates to:
  /// **'PASSENGERS'**
  String get passengersTitle;

  /// No description provided for @passengerAdult.
  ///
  /// In en, this message translates to:
  /// **'Adult {index}'**
  String passengerAdult(int index);

  /// No description provided for @passengerChild.
  ///
  /// In en, this message translates to:
  /// **'Child {index}'**
  String passengerChild(int index);

  /// No description provided for @passengerInfant.
  ///
  /// In en, this message translates to:
  /// **'Infant {index}'**
  String passengerInfant(int index);

  /// No description provided for @eTicketValue.
  ///
  /// In en, this message translates to:
  /// **'E-Ticket: {number}'**
  String eTicketValue(String number);

  /// No description provided for @dateOfBirthLabel.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get dateOfBirthLabel;

  /// No description provided for @nationalityPassportLabel.
  ///
  /// In en, this message translates to:
  /// **'Nationality / Passport'**
  String get nationalityPassportLabel;

  /// No description provided for @eMailLabel.
  ///
  /// In en, this message translates to:
  /// **'E-mail'**
  String get eMailLabel;

  /// No description provided for @contactNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Contact number'**
  String get contactNumberLabel;

  /// No description provided for @flightInformationTitle.
  ///
  /// In en, this message translates to:
  /// **'Flight information'**
  String get flightInformationTitle;

  /// No description provided for @flightSummaryLine.
  ///
  /// In en, this message translates to:
  /// **'{airline} ({origin} to {destination}) on {date} at {time}'**
  String flightSummaryLine(String airline, String origin, String destination,
      String date, String time);

  /// No description provided for @fareDescriptionHeader.
  ///
  /// In en, this message translates to:
  /// **'DESCRIPTION'**
  String get fareDescriptionHeader;

  /// No description provided for @priceCurrencyHeader.
  ///
  /// In en, this message translates to:
  /// **'PRICE ({currency})'**
  String priceCurrencyHeader(String currency);

  /// No description provided for @baseFareLabel.
  ///
  /// In en, this message translates to:
  /// **'Base Fare'**
  String get baseFareLabel;

  /// No description provided for @totalPaidLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Paid ({currency})'**
  String totalPaidLabel(String currency);

  /// No description provided for @closeWindowButton.
  ///
  /// In en, this message translates to:
  /// **'Close Window'**
  String get closeWindowButton;

  /// No description provided for @fareTaxesGdsFeesLabel.
  ///
  /// In en, this message translates to:
  /// **'Fare taxes & GDS fees'**
  String get fareTaxesGdsFeesLabel;

  /// No description provided for @incomingMessagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Incoming Messages'**
  String get incomingMessagesTitle;

  /// No description provided for @totalMessagesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Total: 1 message} other{Total: {count} messages}}'**
  String totalMessagesCount(int count);

  /// No description provided for @filterUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get filterUnread;

  /// No description provided for @filterRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get filterRead;

  /// No description provided for @markReadButton.
  ///
  /// In en, this message translates to:
  /// **'Mark Read'**
  String get markReadButton;

  /// No description provided for @noMessagesText.
  ///
  /// In en, this message translates to:
  /// **'No messages here.'**
  String get noMessagesText;

  /// No description provided for @incomingMessageDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Incoming Message Details'**
  String get incomingMessageDetailsTitle;

  /// No description provided for @senderCaps.
  ///
  /// In en, this message translates to:
  /// **'SENDER'**
  String get senderCaps;

  /// No description provided for @emailCaps.
  ///
  /// In en, this message translates to:
  /// **'EMAIL'**
  String get emailCaps;

  /// No description provided for @phoneCaps.
  ///
  /// In en, this message translates to:
  /// **'PHONE'**
  String get phoneCaps;

  /// No description provided for @sentDateCaps.
  ///
  /// In en, this message translates to:
  /// **'SENT DATE'**
  String get sentDateCaps;

  /// No description provided for @subjectCaps.
  ///
  /// In en, this message translates to:
  /// **'SUBJECT'**
  String get subjectCaps;

  /// No description provided for @messageContentCaps.
  ///
  /// In en, this message translates to:
  /// **'MESSAGE CONTENT'**
  String get messageContentCaps;

  /// No description provided for @messageDateTime.
  ///
  /// In en, this message translates to:
  /// **'{date}, {time}'**
  String messageDateTime(String date, String time);

  /// No description provided for @replyViaEmailButton.
  ///
  /// In en, this message translates to:
  /// **'Reply via Email'**
  String get replyViaEmailButton;

  /// No description provided for @touristPlacesTab.
  ///
  /// In en, this message translates to:
  /// **'Tourist Places & Trips'**
  String get touristPlacesTab;

  /// No description provided for @webTourBookingsTab.
  ///
  /// In en, this message translates to:
  /// **'Web Tour Bookings & Inquiries'**
  String get webTourBookingsTab;

  /// No description provided for @touristPlacesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage tourist spots, activities & tickets'**
  String get touristPlacesSubtitle;

  /// No description provided for @tourInquiriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review & process customer inquiries from website'**
  String get tourInquiriesSubtitle;

  /// No description provided for @statTotalPlaces.
  ///
  /// In en, this message translates to:
  /// **'Total Places'**
  String get statTotalPlaces;

  /// No description provided for @statActiveCountries.
  ///
  /// In en, this message translates to:
  /// **'Active Countries'**
  String get statActiveCountries;

  /// No description provided for @statFeaturedSpots.
  ///
  /// In en, this message translates to:
  /// **'Featured Spots'**
  String get statFeaturedSpots;

  /// No description provided for @statFreeEntry.
  ///
  /// In en, this message translates to:
  /// **'Free Entry'**
  String get statFreeEntry;

  /// No description provided for @countryCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Country Categories'**
  String get countryCategoriesTitle;

  /// No description provided for @countryCategoriesHint.
  ///
  /// In en, this message translates to:
  /// **'Select a country to filter attractions'**
  String get countryCategoriesHint;

  /// No description provided for @allCountriesCount.
  ///
  /// In en, this message translates to:
  /// **'All Countries {count}'**
  String allCountriesCount(int count);

  /// No description provided for @countryWithCount.
  ///
  /// In en, this message translates to:
  /// **'{country} {count}'**
  String countryWithCount(String country, int count);

  /// No description provided for @allCategoriesChip.
  ///
  /// In en, this message translates to:
  /// **'All Categories'**
  String get allCategoriesChip;

  /// No description provided for @categoryMainAttraction.
  ///
  /// In en, this message translates to:
  /// **'Main Attraction'**
  String get categoryMainAttraction;

  /// No description provided for @categoryHistorical.
  ///
  /// In en, this message translates to:
  /// **'Historical & Heritage'**
  String get categoryHistorical;

  /// No description provided for @categoryNature.
  ///
  /// In en, this message translates to:
  /// **'Nature & Landscape'**
  String get categoryNature;

  /// No description provided for @categoryMainAttractionTag.
  ///
  /// In en, this message translates to:
  /// **'MAIN ATTRACTION'**
  String get categoryMainAttractionTag;

  /// No description provided for @categoryHistoricalTag.
  ///
  /// In en, this message translates to:
  /// **'HISTORICAL'**
  String get categoryHistoricalTag;

  /// No description provided for @categoryNatureTag.
  ///
  /// In en, this message translates to:
  /// **'NATURE'**
  String get categoryNatureTag;

  /// No description provided for @placesDirectoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Tourist Places & Trips Directory'**
  String get placesDirectoryTitle;

  /// No description provided for @placesCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{(1 place)} other{({count} places)}}'**
  String placesCount(int count);

  /// No description provided for @featuredChip.
  ///
  /// In en, this message translates to:
  /// **'⭐ Featured'**
  String get featuredChip;

  /// No description provided for @countryCityLabel.
  ///
  /// In en, this message translates to:
  /// **'Country & City'**
  String get countryCityLabel;

  /// No description provided for @placeCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get placeCategoryLabel;

  /// No description provided for @ticketPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Ticket Price'**
  String get ticketPriceLabel;

  /// No description provided for @visitingHoursLabel.
  ///
  /// In en, this message translates to:
  /// **'Visiting Hours'**
  String get visitingHoursLabel;

  /// No description provided for @durationLine.
  ///
  /// In en, this message translates to:
  /// **'⏱ {duration}'**
  String durationLine(String duration);

  /// No description provided for @freeEntryValue.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get freeEntryValue;

  /// No description provided for @deletePlaceButton.
  ///
  /// In en, this message translates to:
  /// **'Delete Place'**
  String get deletePlaceButton;

  /// No description provided for @deletePlaceTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete place?'**
  String get deletePlaceTitle;

  /// No description provided for @deletePlaceMessage.
  ///
  /// In en, this message translates to:
  /// **'{name} will be removed from the directory.'**
  String deletePlaceMessage(String name);

  /// No description provided for @statTotalRequests.
  ///
  /// In en, this message translates to:
  /// **'Total Requests'**
  String get statTotalRequests;

  /// No description provided for @statPendingReview.
  ///
  /// In en, this message translates to:
  /// **'Pending Review'**
  String get statPendingReview;

  /// No description provided for @statCompletedTours.
  ///
  /// In en, this message translates to:
  /// **'Completed Tours'**
  String get statCompletedTours;

  /// No description provided for @statCancelledTours.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statCancelledTours;

  /// No description provided for @chipWithCount.
  ///
  /// In en, this message translates to:
  /// **'{label} ({count})'**
  String chipWithCount(String label, int count);

  /// No description provided for @inquirySourceLine.
  ///
  /// In en, this message translates to:
  /// **'🌐 {source} · {date}'**
  String inquirySourceLine(String source, String date);

  /// No description provided for @customerContactLabel.
  ///
  /// In en, this message translates to:
  /// **'Customer & Contact'**
  String get customerContactLabel;

  /// No description provided for @attractionLabel.
  ///
  /// In en, this message translates to:
  /// **'Attraction'**
  String get attractionLabel;

  /// No description provided for @dateVisitorsLabel.
  ///
  /// In en, this message translates to:
  /// **'Date & Visitors'**
  String get dateVisitorsLabel;

  /// No description provided for @ticketsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 Ticket} other{{count} Tickets}}'**
  String ticketsCount(int count);

  /// No description provided for @dateTicketsLine.
  ///
  /// In en, this message translates to:
  /// **'{date} · {tickets}'**
  String dateTicketsLine(String date, String tickets);

  /// No description provided for @selectedAddOnsLabel.
  ///
  /// In en, this message translates to:
  /// **'Selected Add-ons'**
  String get selectedAddOnsLabel;

  /// No description provided for @noAddOnsValue.
  ///
  /// In en, this message translates to:
  /// **'No add-ons'**
  String get noAddOnsValue;

  /// No description provided for @totalAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Total Amount'**
  String get totalAmountLabel;

  /// No description provided for @addOnShort.
  ///
  /// In en, this message translates to:
  /// **'{name} ({price})'**
  String addOnShort(String name, String price);

  /// No description provided for @addOnLong.
  ///
  /// In en, this message translates to:
  /// **'{name} +{price}'**
  String addOnLong(String name, String price);

  /// No description provided for @deleteButton.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteButton;

  /// No description provided for @deleteInquiryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete inquiry?'**
  String get deleteInquiryTitle;

  /// No description provided for @deleteInquiryMessage.
  ///
  /// In en, this message translates to:
  /// **'Inquiry {reference} will be removed.'**
  String deleteInquiryMessage(String reference);

  /// No description provided for @changeStatusTooltip.
  ///
  /// In en, this message translates to:
  /// **'Change status'**
  String get changeStatusTooltip;

  /// No description provided for @tourInquiryDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tour Inquiry Details'**
  String get tourInquiryDetailsTitle;

  /// No description provided for @customerInformationTitle.
  ///
  /// In en, this message translates to:
  /// **'Customer Information:'**
  String get customerInformationTitle;

  /// No description provided for @nameColonLabel.
  ///
  /// In en, this message translates to:
  /// **'Name:'**
  String get nameColonLabel;

  /// No description provided for @submittedAtColonLabel.
  ///
  /// In en, this message translates to:
  /// **'Submitted At:'**
  String get submittedAtColonLabel;

  /// No description provided for @destinationScheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Destination & Schedule:'**
  String get destinationScheduleTitle;

  /// No description provided for @attractionColonLabel.
  ///
  /// In en, this message translates to:
  /// **'Attraction:'**
  String get attractionColonLabel;

  /// No description provided for @countryCityColonLabel.
  ///
  /// In en, this message translates to:
  /// **'Country & City:'**
  String get countryCityColonLabel;

  /// No description provided for @departureDateColonLabel.
  ///
  /// In en, this message translates to:
  /// **'Departure Date:'**
  String get departureDateColonLabel;

  /// No description provided for @visitorsTicketsColonLabel.
  ///
  /// In en, this message translates to:
  /// **'Visitors / Tickets:'**
  String get visitorsTicketsColonLabel;

  /// No description provided for @extraServicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Selected Extra Services & Transport:'**
  String get extraServicesTitle;

  /// No description provided for @travellersIdentitiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Travellers & protected identities:'**
  String get travellersIdentitiesTitle;

  /// No description provided for @travellerLine.
  ///
  /// In en, this message translates to:
  /// **'{index}. {name}'**
  String travellerLine(int index, String name);

  /// No description provided for @travellerAdult.
  ///
  /// In en, this message translates to:
  /// **'Adult'**
  String get travellerAdult;

  /// No description provided for @travellerChild.
  ///
  /// In en, this message translates to:
  /// **'Child'**
  String get travellerChild;

  /// No description provided for @travellerInfant.
  ///
  /// In en, this message translates to:
  /// **'Infant'**
  String get travellerInfant;

  /// No description provided for @travellerMeta.
  ///
  /// In en, this message translates to:
  /// **'{type} · {document}'**
  String travellerMeta(String type, String document);

  /// No description provided for @viewIdentityLink.
  ///
  /// In en, this message translates to:
  /// **'View identity'**
  String get viewIdentityLink;

  /// No description provided for @identityUnavailableMessage.
  ///
  /// In en, this message translates to:
  /// **'No identity document was uploaded.'**
  String get identityUnavailableMessage;

  /// No description provided for @totalEstimatedCostTitle.
  ///
  /// In en, this message translates to:
  /// **'Total Estimated Cost:'**
  String get totalEstimatedCostTitle;

  /// No description provided for @customerNotesTitle.
  ///
  /// In en, this message translates to:
  /// **'Customer Notes & Requests:'**
  String get customerNotesTitle;

  /// No description provided for @chatOnWhatsAppButton.
  ///
  /// In en, this message translates to:
  /// **'Chat on WhatsApp'**
  String get chatOnWhatsAppButton;

  /// No description provided for @standardTicketPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Standard Ticket Price'**
  String get standardTicketPriceLabel;

  /// No description provided for @perPersonSuffix.
  ///
  /// In en, this message translates to:
  /// **'{currency} / person'**
  String perPersonSuffix(String currency);

  /// No description provided for @suggestedDurationLabel.
  ///
  /// In en, this message translates to:
  /// **'Suggested Duration'**
  String get suggestedDurationLabel;

  /// No description provided for @bestTimeToVisitLabel.
  ///
  /// In en, this message translates to:
  /// **'Best Time to Visit'**
  String get bestTimeToVisitLabel;

  /// No description provided for @aboutDestinationTitle.
  ///
  /// In en, this message translates to:
  /// **'About this Destination'**
  String get aboutDestinationTitle;

  /// No description provided for @openInGoogleMapsButton.
  ///
  /// In en, this message translates to:
  /// **'Open in Google Maps'**
  String get openInGoogleMapsButton;

  /// No description provided for @amenitiesHighlightsTitle.
  ///
  /// In en, this message translates to:
  /// **'Amenities & Highlights'**
  String get amenitiesHighlightsTitle;

  /// No description provided for @reviewsCountLabel.
  ///
  /// In en, this message translates to:
  /// **'({count} reviews)'**
  String reviewsCountLabel(int count);

  /// No description provided for @switchLanguageLabel.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get switchLanguageLabel;

  /// No description provided for @adminTeamTitle.
  ///
  /// In en, this message translates to:
  /// **'Admin Team & Permissions'**
  String get adminTeamTitle;

  /// No description provided for @adminTeamSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage dashboard admin accounts and their privileges'**
  String get adminTeamSubtitle;

  /// No description provided for @roleAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get roleAdmin;

  /// No description provided for @roleUser.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get roleUser;

  /// No description provided for @roleSuperAdminDescription.
  ///
  /// In en, this message translates to:
  /// **'Full access: manage admins, change roles, delete users, and access all modules.'**
  String get roleSuperAdminDescription;

  /// No description provided for @roleAdminDescription.
  ///
  /// In en, this message translates to:
  /// **'Dashboard access: review bookings, visas, companies, messages. Cannot manage other admins.'**
  String get roleAdminDescription;

  /// No description provided for @roleUserDescription.
  ///
  /// In en, this message translates to:
  /// **'Regular site user. No dashboard privileges.'**
  String get roleUserDescription;

  /// No description provided for @youBadge.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get youBadge;

  /// No description provided for @roleLabel.
  ///
  /// In en, this message translates to:
  /// **'Role'**
  String get roleLabel;

  /// No description provided for @lastLoginLabel.
  ///
  /// In en, this message translates to:
  /// **'Last Login'**
  String get lastLoginLabel;

  /// No description provided for @createdLabel.
  ///
  /// In en, this message translates to:
  /// **'Created'**
  String get createdLabel;

  /// No description provided for @permissionsAssignmentButton.
  ///
  /// In en, this message translates to:
  /// **'Permissions & Job Title Assignment'**
  String get permissionsAssignmentButton;

  /// No description provided for @permissionsAssignmentTitle.
  ///
  /// In en, this message translates to:
  /// **'Permissions & Job Title Assignment'**
  String get permissionsAssignmentTitle;

  /// No description provided for @noAdminsText.
  ///
  /// In en, this message translates to:
  /// **'No admin accounts yet.'**
  String get noAdminsText;

  /// No description provided for @adminNameWithEmail.
  ///
  /// In en, this message translates to:
  /// **'{name} ({email})'**
  String adminNameWithEmail(String name, String email);

  /// No description provided for @jobTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Job Title / Function *'**
  String get jobTitleLabel;

  /// No description provided for @jobTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Visa Specialist'**
  String get jobTitleHint;

  /// No description provided for @moduleAccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Page & Module Access Permissions'**
  String get moduleAccessTitle;

  /// No description provided for @allowedCountriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Allowed countries for enabled services *'**
  String get allowedCountriesTitle;

  /// No description provided for @allowedCountriesHint.
  ///
  /// In en, this message translates to:
  /// **'The server enforces this for listing, updates, and document verification.'**
  String get allowedCountriesHint;

  /// No description provided for @selectedCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String selectedCountLabel(int count);

  /// No description provided for @selectAllButton.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get selectAllButton;

  /// No description provided for @clearAllButton.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get clearAllButton;

  /// No description provided for @accessNone.
  ///
  /// In en, this message translates to:
  /// **'No Access'**
  String get accessNone;

  /// No description provided for @accessWrite.
  ///
  /// In en, this message translates to:
  /// **'Write & Reply'**
  String get accessWrite;

  /// No description provided for @moduleDashboardAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Dashboard Analytics'**
  String get moduleDashboardAnalytics;

  /// No description provided for @moduleAuditLogs.
  ///
  /// In en, this message translates to:
  /// **'Audit Logs'**
  String get moduleAuditLogs;

  /// No description provided for @saveChangesButton.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get saveChangesButton;

  /// No description provided for @permissionsSavedMessage.
  ///
  /// In en, this message translates to:
  /// **'Permissions saved.'**
  String get permissionsSavedMessage;

  /// No description provided for @jobTitleRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Enter a job title.'**
  String get jobTitleRequiredError;

  /// No description provided for @countriesRequiredError.
  ///
  /// In en, this message translates to:
  /// **'Select at least one country.'**
  String get countriesRequiredError;

  /// No description provided for @targetCountryTitle.
  ///
  /// In en, this message translates to:
  /// **'TARGET COUNTRY'**
  String get targetCountryTitle;

  /// No description provided for @applyFiltersFullButton.
  ///
  /// In en, this message translates to:
  /// **'Apply filters'**
  String get applyFiltersFullButton;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
