import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/core/di/injection_container.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/core/observability/talker_service.dart';
import 'package:sb_relax_and_travel_seller/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/auth/presentation/screens/create_account_screen.dart';
import 'package:sb_relax_and_travel_seller/features/auth/presentation/screens/forgot_password_screen.dart';
import 'package:sb_relax_and_travel_seller/features/auth/presentation/screens/forgot_password_verify_screen.dart';
import 'package:sb_relax_and_travel_seller/features/auth/presentation/screens/password_updated_screen.dart';
import 'package:sb_relax_and_travel_seller/features/auth/presentation/screens/reset_password_screen.dart';
import 'package:sb_relax_and_travel_seller/features/auth/presentation/screens/sign_in_screen.dart';
import 'package:sb_relax_and_travel_seller/features/auth/presentation/screens/verify_email_screen.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/add_car_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/cars_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/cars_event.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/screens/add_car_screen.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/screens/car_details_screen.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/bloc/home_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/bloc/home_event.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_entity.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/add_hotel_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/hotels_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/hotels_event.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/screens/add_hotel_screen.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/screens/hotel_details_screen.dart';
import 'package:sb_relax_and_travel_seller/features/main_tab_bar/presentation/screens/main_tab_bar_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/bloc/manager_approvals_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/bloc/manager_approvals_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/screens/manager_approvals_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/business_setups_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/business_setups_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/company_request_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/company_request_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/screens/business_setups_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/screens/company_request_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/bloc/car_listing_review_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/bloc/car_listing_review_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/bloc/car_listings_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/bloc/car_listings_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/screens/car_listing_review_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/screens/car_listings_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/bloc/e_visa_review_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/bloc/e_visa_review_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/bloc/e_visas_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/bloc/e_visas_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/screens/e_visa_review_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/screens/e_visas_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/bloc/flight_booking_details_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/bloc/flight_booking_details_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/bloc/flight_bookings_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/bloc/flight_bookings_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/screens/flight_booking_details_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/screens/flight_bookings_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/presentation/bloc/manager_home_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/presentation/bloc/manager_home_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/presentation/screens/manager_home_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/agent_account_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/hotel_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/agent_account_review_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/agent_account_review_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listing_review_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listing_review_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listings_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listings_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/screens/agent_account_review_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/screens/hotel_listing_review_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/screens/hotel_listings_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_main_tab_bar/presentation/screens/manager_main_tab_bar_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/manager_messages_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/manager_messages_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/message_details_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/message_details_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/screens/manager_messages_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/screens/message_details_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/presentation/bloc/manager_modules_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/presentation/bloc/manager_modules_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/presentation/screens/manager_modules_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_more/presentation/screens/manager_more_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/bloc/admin_permissions_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/bloc/admin_permissions_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/bloc/admin_team_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/bloc/admin_team_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/screens/admin_permissions_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/screens/admin_team_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/presentation/bloc/target_country_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/presentation/bloc/target_country_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/presentation/widgets/target_country_pill.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tour_inquiry_details_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tour_inquiry_details_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_place_details_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_place_details_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_trips_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_trips_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/screens/tour_inquiry_details_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/screens/tourist_place_details_screen.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/screens/tourist_trips_screen.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/notification_settings_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_event.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/screens/about_us_screen.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/screens/change_password_screen.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/screens/contact_us_screen.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/screens/notification_settings_screen.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/screens/profile_screen.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/screens/support_screen.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/screens/terms_screen.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/seller_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/bloc/requests_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/bloc/requests_event.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/screens/request_details_screen.dart';
import 'package:sb_relax_and_travel_seller/features/splash/presentation/screens/splash_screen.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/app_back_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/partner_card.dart';
import 'package:talker_flutter/talker_flutter.dart';

class VerifyEmailPassArgs {
  const VerifyEmailPassArgs({required this.email});

  final String email;
}

class ResetPasswordPassArgs {
  const ResetPasswordPassArgs({
    required this.email,
    required this.code,
  });

  final String email;
  final String code;
}

class HotelDetailsPassArgs {
  const HotelDetailsPassArgs({
    required this.hotelId,
    required this.hotelsBloc,
    this.partner,
  });

  /// Shown again if the hotel is edited from the details page.
  final PartnerInfo? partner;

  final String hotelId;

  /// The tab's bloc, so deletions on the details page update the list.
  final HotelsBloc hotelsBloc;
}

class AddHotelPassArgs {
  const AddHotelPassArgs({
    required this.hotelsBloc,
    this.hotel,
    this.partner,
  });

  /// Refreshed after a successful submit.
  final HotelsBloc hotelsBloc;

  /// The hotel to edit; null to add a new one.
  final HotelEntity? hotel;
  final PartnerInfo? partner;
}

class CarDetailsPassArgs {
  const CarDetailsPassArgs({
    required this.carId,
    required this.carsBloc,
    this.partner,
  });

  /// Shown again if the car is edited from the details page.
  final PartnerInfo? partner;

  final String carId;

  /// The tab's bloc, so deletions on the details page update the list.
  final CarsBloc carsBloc;
}

class AddCarPassArgs {
  const AddCarPassArgs({
    required this.carsBloc,
    this.car,
    this.partner,
  });

  /// Refreshed after a successful submit.
  final CarsBloc carsBloc;

  /// The car to edit; null to add a new one.
  final CarEntity? car;
  final PartnerInfo? partner;
}

class RequestDetailsPassArgs {
  const RequestDetailsPassArgs({
    required this.kind,
    required this.requestId,
    required this.requestsBloc,
  });

  final RequestKind kind;
  final String requestId;

  /// The tab's bloc, so accepting here updates the list.
  final RequestsBloc requestsBloc;
}

class ProfilePassArgs {
  const ProfilePassArgs({required this.profileBloc});

  /// The More tab's bloc, so edits show there too.
  final ProfileBloc profileBloc;
}

class EVisaReviewPassArgs {
  const EVisaReviewPassArgs({required this.applicationId});

  final String applicationId;
}

class AgentAccountPassArgs {
  const AgentAccountPassArgs({required this.agentId, this.initialDecision});

  final String agentId;

  /// Preselected option, e.g. from a card's quick approve/reject button.
  final AgentDecision? initialDecision;
}

class HotelReviewPassArgs {
  const HotelReviewPassArgs({required this.hotelId, this.initialDecision});

  final String hotelId;

  /// Preselected option, e.g. from a card's quick approve/reject button.
  final HotelDecision? initialDecision;
}

class TouristPlacePassArgs {
  const TouristPlacePassArgs({required this.placeId});

  final String placeId;
}

class TourInquiryPassArgs {
  const TourInquiryPassArgs({required this.inquiryId});

  final String inquiryId;
}

class AdminPermissionsPassArgs {
  const AdminPermissionsPassArgs({required this.adminId});

  final String adminId;
}

class MessagePassArgs {
  const MessagePassArgs({required this.messageId});

  final String messageId;
}

class FlightBookingPassArgs {
  const FlightBookingPassArgs({required this.bookingId});

  final String bookingId;
}

class CarReviewPassArgs {
  const CarReviewPassArgs({required this.carId});

  final String carId;
}

class CompanyRequestPassArgs {
  const CompanyRequestPassArgs({required this.requestId});

  final String requestId;
}

class AppRouter {
  const AppRouter._();

  static const String splashRouteName = 'splash';
  static const String signInRouteName = 'sign_in';
  static const String createAccountRouteName = 'create_account';
  static const String verifyEmailRouteName = 'verify_email';
  static const String forgotPasswordRouteName = 'forgot_password';
  static const String forgotPasswordVerifyRouteName = 'forgot_password_verify';
  static const String resetPasswordRouteName = 'reset_password';
  static const String passwordUpdatedRouteName = 'password_updated';
  static const String mainTabBarRouteName = 'main_tab_bar';
  static const String managerMainTabBarRouteName = 'manager_main_tab_bar';
  static const String managerApprovalsRouteName = 'manager_approvals';
  static const String managerModulesRouteName = 'manager_modules';
  static const String managerMessagesRouteName = 'manager_messages';
  static const String managerMoreRouteName = 'manager_more';
  static const String managerAdminTeamRouteName = 'manager_admin_team';
  static const String managerAdminPermissionsRouteName =
      'manager_admin_permissions';
  static const String managerMessageRouteName = 'manager_message';
  static const String managerTouristTripsRouteName = 'manager_tourist_trips';
  static const String managerTouristPlaceRouteName = 'manager_tourist_place';
  static const String managerTourInquiryRouteName = 'manager_tour_inquiry';
  static const String managerEVisasRouteName = 'manager_e_visas';
  static const String managerEVisaReviewRouteName = 'manager_e_visa_review';
  static const String managerBusinessSetupsRouteName =
      'manager_business_setups';
  static const String managerCompanyRequestRouteName =
      'manager_company_request';
  static const String managerHotelListingsRouteName = 'manager_hotel_listings';
  static const String managerAgentAccountRouteName = 'manager_agent_account';
  static const String managerHotelReviewRouteName = 'manager_hotel_review';
  static const String managerCarListingsRouteName = 'manager_car_listings';
  static const String managerFlightBookingsRouteName =
      'manager_flight_bookings';
  static const String managerFlightBookingRouteName = 'manager_flight_booking';
  static const String managerCarReviewRouteName = 'manager_car_review';

  /// Home route for a signed-in user's role.
  static String homeRouteNameFor(String? role) =>
      role == 'manager' ? managerMainTabBarRouteName : mainTabBarRouteName;
  static const String hotelDetailsRouteName = 'hotel_details';
  static const String carDetailsRouteName = 'car_details';
  static const String addHotelRouteName = 'add_hotel';
  static const String addCarRouteName = 'add_car';
  static const String requestDetailsRouteName = 'request_details';
  static const String profileRouteName = 'profile';
  static const String changePasswordRouteName = 'change_password';
  static const String notificationSettingsRouteName = 'notification_settings';
  static const String aboutUsRouteName = 'about_us';
  static const String supportRouteName = 'support';
  static const String contactUsRouteName = 'contact_us';
  static const String termsRouteName = 'terms';

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    observers: <NavigatorObserver>[
      TalkerRouteObserver(TalkerService.instance),
    ],
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        name: splashRouteName,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/sign-in',
        name: signInRouteName,
        builder: (context, state) => BlocProvider<AuthBloc>(
          create: (_) => sl<AuthBloc>(),
          child: const SignInScreen(),
        ),
      ),
      GoRoute(
        path: '/create-account',
        name: createAccountRouteName,
        builder: (context, state) => BlocProvider<AuthBloc>(
          create: (_) => sl<AuthBloc>(),
          child: const CreateAccountScreen(),
        ),
      ),
      GoRoute(
        path: '/verify-email',
        name: verifyEmailRouteName,
        builder: (context, state) {
          final args = state.extra;
          if (args is! VerifyEmailPassArgs) {
            return const _RouteErrorScreen();
          }
          return BlocProvider<AuthBloc>(
            create: (_) => sl<AuthBloc>(),
            child: VerifyEmailScreen(email: args.email),
          );
        },
      ),
      GoRoute(
        path: '/forgot-password',
        name: forgotPasswordRouteName,
        builder: (context, state) => BlocProvider<AuthBloc>(
          create: (_) => sl<AuthBloc>(),
          child: const ForgotPasswordScreen(),
        ),
      ),
      GoRoute(
        path: '/forgot-password-verify',
        name: forgotPasswordVerifyRouteName,
        builder: (context, state) {
          final args = state.extra;
          if (args is! VerifyEmailPassArgs) {
            return const _RouteErrorScreen();
          }
          return BlocProvider<AuthBloc>(
            create: (_) => sl<AuthBloc>(),
            child: ForgotPasswordVerifyScreen(email: args.email),
          );
        },
      ),
      GoRoute(
        path: '/reset-password',
        name: resetPasswordRouteName,
        builder: (context, state) {
          final args = state.extra;
          if (args is! ResetPasswordPassArgs) {
            return const _RouteErrorScreen();
          }
          return BlocProvider<AuthBloc>(
            create: (_) => sl<AuthBloc>(),
            child: ResetPasswordScreen(email: args.email, code: args.code),
          );
        },
      ),
      GoRoute(
        path: '/password-updated',
        name: passwordUpdatedRouteName,
        builder: (context, state) => const PasswordUpdatedScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => MultiBlocProvider(
          providers: <BlocProvider<dynamic>>[
            BlocProvider<ManagerHomeBloc>(
              create: (_) =>
                  sl<ManagerHomeBloc>()..add(const LoadManagerHome()),
            ),
            BlocProvider<ManagerApprovalsBloc>(
              create: (_) =>
                  sl<ManagerApprovalsBloc>()..add(const LoadManagerApprovals()),
            ),
            BlocProvider<ManagerModulesBloc>(
              create: (_) =>
                  sl<ManagerModulesBloc>()..add(const LoadManagerModules()),
            ),
            BlocProvider<ProfileBloc>(create: (_) => sl<ProfileBloc>()),
            BlocProvider<TargetCountryBloc>(
              create: (_) =>
                  sl<TargetCountryBloc>()..add(const LoadTargetCountries()),
            ),
          ],
          child: ManagerMainTabBarScreen(navigationShell: navigationShell),
        ),
        branches: <StatefulShellBranch>[
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/manager-main-tab-bar',
                name: managerMainTabBarRouteName,
                builder: (context, state) => TargetCountryListener(
                  onChanged: (c) =>
                      c.read<ManagerHomeBloc>().add(const RefreshManagerHome()),
                  child: ManagerHomeScreen(
                    onOpenApprovals: () =>
                        context.goNamed(managerApprovalsRouteName),
                  ),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/manager/approvals',
                name: managerApprovalsRouteName,
                builder: (context, state) => TargetCountryListener(
                  onChanged: (c) => c
                      .read<ManagerApprovalsBloc>()
                      .add(const RefreshManagerApprovals()),
                  child: const ManagerApprovalsScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/manager/modules',
                name: managerModulesRouteName,
                builder: (context, state) => TargetCountryListener(
                  onChanged: (c) => c
                      .read<ManagerModulesBloc>()
                      .add(const RefreshManagerModules()),
                  child: const ManagerModulesScreen(),
                ),
                routes: <RouteBase>[
                  GoRoute(
                    path: 'business-setup',
                    name: managerBusinessSetupsRouteName,
                    builder: (context, state) =>
                        BlocProvider<BusinessSetupsBloc>(
                      create: (_) => sl<BusinessSetupsBloc>()
                        ..add(const LoadBusinessSetups()),
                      child: TargetCountryListener(
                        onChanged: (c) => c
                            .read<BusinessSetupsBloc>()
                            .add(const RefreshBusinessSetups()),
                        child: const BusinessSetupsScreen(),
                      ),
                    ),
                  ),
                  GoRoute(
                    path: 'hotel-listings',
                    name: managerHotelListingsRouteName,
                    builder: (context, state) =>
                        BlocProvider<HotelListingsBloc>(
                      create: (_) => sl<HotelListingsBloc>()
                        ..add(const LoadHotelListings()),
                      child: TargetCountryListener(
                        onChanged: (c) => c
                            .read<HotelListingsBloc>()
                            .add(const RefreshHotelListings()),
                        child: const HotelListingsScreen(),
                      ),
                    ),
                  ),
                  GoRoute(
                    path: 'flight-bookings',
                    name: managerFlightBookingsRouteName,
                    builder: (context, state) =>
                        BlocProvider<FlightBookingsBloc>(
                      create: (_) => sl<FlightBookingsBloc>()
                        ..add(const LoadFlightBookings()),
                      child: TargetCountryListener(
                        onChanged: (c) => c
                            .read<FlightBookingsBloc>()
                            .add(const RefreshFlightBookings()),
                        child: const FlightBookingsScreen(),
                      ),
                    ),
                  ),
                  GoRoute(
                    path: 'tourist-trips',
                    name: managerTouristTripsRouteName,
                    builder: (context, state) => BlocProvider<TouristTripsBloc>(
                      create: (_) =>
                          sl<TouristTripsBloc>()..add(const LoadTouristTrips()),
                      child: TargetCountryListener(
                        onChanged: (c) => c
                            .read<TouristTripsBloc>()
                            .add(const RefreshTouristTrips()),
                        child: const TouristTripsScreen(),
                      ),
                    ),
                  ),
                  GoRoute(
                    path: 'car-listings',
                    name: managerCarListingsRouteName,
                    builder: (context, state) => BlocProvider<CarListingsBloc>(
                      create: (_) =>
                          sl<CarListingsBloc>()..add(const LoadCarListings()),
                      child: TargetCountryListener(
                        onChanged: (c) => c
                            .read<CarListingsBloc>()
                            .add(const RefreshCarListings()),
                        child: const CarListingsScreen(),
                      ),
                    ),
                  ),
                  GoRoute(
                    path: 'e-visas',
                    name: managerEVisasRouteName,
                    builder: (context, state) => BlocProvider<EVisasBloc>(
                      create: (_) => sl<EVisasBloc>()..add(const LoadEVisas()),
                      child: TargetCountryListener(
                        onChanged: (c) =>
                            c.read<EVisasBloc>().add(const RefreshEVisas()),
                        child: const EVisasScreen(),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/manager/messages',
                name: managerMessagesRouteName,
                builder: (context, state) => BlocProvider<ManagerMessagesBloc>(
                  create: (_) => sl<ManagerMessagesBloc>()
                    ..add(const LoadManagerMessages()),
                  child: const ManagerMessagesScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: <RouteBase>[
              GoRoute(
                path: '/manager/more',
                name: managerMoreRouteName,
                builder: (context, state) => const ManagerMoreScreen(),
                routes: <RouteBase>[
                  GoRoute(
                    path: 'roles-permissions',
                    name: managerAdminTeamRouteName,
                    builder: (context, state) => BlocProvider<AdminTeamBloc>(
                      create: (_) =>
                          sl<AdminTeamBloc>()..add(const LoadAdminTeam()),
                      child: const AdminTeamScreen(),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/manager/company-request',
        name: managerCompanyRequestRouteName,
        builder: (context, state) {
          final args = state.extra;
          if (args is! CompanyRequestPassArgs) {
            return const _RouteErrorScreen();
          }
          return BlocProvider<CompanyRequestBloc>(
            create: (_) => sl<CompanyRequestBloc>()
              ..add(LoadCompanyRequest(args.requestId)),
            child: CompanyRequestScreen(requestId: args.requestId),
          );
        },
      ),
      GoRoute(
        path: '/manager/agent-account',
        name: managerAgentAccountRouteName,
        builder: (context, state) {
          final args = state.extra;
          if (args is! AgentAccountPassArgs) {
            return const _RouteErrorScreen();
          }
          return BlocProvider<AgentAccountReviewBloc>(
            create: (_) => sl<AgentAccountReviewBloc>()
              ..add(
                LoadAgentAccountReview(
                  args.agentId,
                  initialDecision: args.initialDecision,
                ),
              ),
            child: AgentAccountReviewScreen(
              agentId: args.agentId,
              initialDecision: args.initialDecision,
            ),
          );
        },
      ),
      GoRoute(
        path: '/manager/hotel-review',
        name: managerHotelReviewRouteName,
        builder: (context, state) {
          final args = state.extra;
          if (args is! HotelReviewPassArgs) {
            return const _RouteErrorScreen();
          }
          return BlocProvider<HotelListingReviewBloc>(
            create: (_) => sl<HotelListingReviewBloc>()
              ..add(
                LoadHotelListingReview(
                  args.hotelId,
                  initialDecision: args.initialDecision,
                ),
              ),
            child: HotelListingReviewScreen(
              hotelId: args.hotelId,
              initialDecision: args.initialDecision,
            ),
          );
        },
      ),
      GoRoute(
        path: '/manager/tourist-place',
        name: managerTouristPlaceRouteName,
        builder: (context, state) {
          final args = state.extra;
          if (args is! TouristPlacePassArgs) {
            return const _RouteErrorScreen();
          }
          return BlocProvider<TouristPlaceDetailsBloc>(
            create: (_) => sl<TouristPlaceDetailsBloc>()
              ..add(LoadTouristPlaceDetails(args.placeId)),
            child: TouristPlaceDetailsScreen(placeId: args.placeId),
          );
        },
      ),
      GoRoute(
        path: '/manager/tour-inquiry',
        name: managerTourInquiryRouteName,
        builder: (context, state) {
          final args = state.extra;
          if (args is! TourInquiryPassArgs) {
            return const _RouteErrorScreen();
          }
          return BlocProvider<TourInquiryDetailsBloc>(
            create: (_) => sl<TourInquiryDetailsBloc>()
              ..add(LoadTourInquiryDetails(args.inquiryId)),
            child: TourInquiryDetailsScreen(inquiryId: args.inquiryId),
          );
        },
      ),
      GoRoute(
        path: '/manager/admin-permissions',
        name: managerAdminPermissionsRouteName,
        builder: (context, state) {
          final args = state.extra;
          if (args is! AdminPermissionsPassArgs) {
            return const _RouteErrorScreen();
          }
          return BlocProvider<AdminPermissionsBloc>(
            create: (_) => sl<AdminPermissionsBloc>()
              ..add(LoadAdminPermissions(args.adminId)),
            child: AdminPermissionsScreen(adminId: args.adminId),
          );
        },
      ),
      GoRoute(
        path: '/manager/message',
        name: managerMessageRouteName,
        builder: (context, state) {
          final args = state.extra;
          if (args is! MessagePassArgs) {
            return const _RouteErrorScreen();
          }
          return BlocProvider<MessageDetailsBloc>(
            create: (_) => sl<MessageDetailsBloc>()
              ..add(LoadMessageDetails(args.messageId)),
            child: MessageDetailsScreen(messageId: args.messageId),
          );
        },
      ),
      GoRoute(
        path: '/manager/flight-booking',
        name: managerFlightBookingRouteName,
        builder: (context, state) {
          final args = state.extra;
          if (args is! FlightBookingPassArgs) {
            return const _RouteErrorScreen();
          }
          return BlocProvider<FlightBookingDetailsBloc>(
            create: (_) => sl<FlightBookingDetailsBloc>()
              ..add(LoadFlightBookingDetails(args.bookingId)),
            child: FlightBookingDetailsScreen(bookingId: args.bookingId),
          );
        },
      ),
      GoRoute(
        path: '/manager/car-review',
        name: managerCarReviewRouteName,
        builder: (context, state) {
          final args = state.extra;
          if (args is! CarReviewPassArgs) {
            return const _RouteErrorScreen();
          }
          return BlocProvider<CarListingReviewBloc>(
            create: (_) => sl<CarListingReviewBloc>()
              ..add(LoadCarListingReview(args.carId)),
            child: CarListingReviewScreen(carId: args.carId),
          );
        },
      ),
      GoRoute(
        path: '/manager/e-visa-review',
        name: managerEVisaReviewRouteName,
        builder: (context, state) {
          final args = state.extra;
          if (args is! EVisaReviewPassArgs) {
            return const _RouteErrorScreen();
          }
          return BlocProvider<EVisaReviewBloc>(
            create: (_) =>
                sl<EVisaReviewBloc>()..add(LoadEVisaReview(args.applicationId)),
            child: EVisaReviewScreen(applicationId: args.applicationId),
          );
        },
      ),
      GoRoute(
        path: '/main-tab-bar',
        name: mainTabBarRouteName,
        builder: (context, state) => MultiBlocProvider(
          providers: <BlocProvider<dynamic>>[
            BlocProvider<HomeBloc>(
              create: (_) => sl<HomeBloc>()..add(const LoadHomeOverview()),
            ),
            BlocProvider<HotelsBloc>(
              create: (_) => sl<HotelsBloc>()..add(const LoadHotels()),
            ),
            BlocProvider<CarsBloc>(
              create: (_) => sl<CarsBloc>()..add(const LoadCars()),
            ),
            BlocProvider<RequestsBloc>(
              create: (_) => sl<RequestsBloc>()..add(const LoadRequests()),
            ),
            BlocProvider<ProfileBloc>(
              create: (_) => sl<ProfileBloc>()..add(const LoadProfile()),
            ),
          ],
          child: const MainTabBarScreen(),
        ),
      ),
      GoRoute(
        path: '/hotel-details',
        name: hotelDetailsRouteName,
        builder: (context, state) {
          final args = state.extra;
          if (args is! HotelDetailsPassArgs) {
            return const _RouteErrorScreen();
          }
          return BlocProvider<HotelsBloc>.value(
            value: args.hotelsBloc,
            child: HotelDetailsScreen(
              hotelId: args.hotelId,
              partner: args.partner,
            ),
          );
        },
      ),
      GoRoute(
        path: '/add-hotel',
        name: addHotelRouteName,
        builder: (context, state) {
          final args = state.extra;
          if (args is! AddHotelPassArgs) {
            return const _RouteErrorScreen();
          }
          return BlocProvider<AddHotelBloc>(
            create: (_) => AddHotelBloc(
              submitHotelUseCase: sl(),
              hotel: args.hotel,
            ),
            child: AddHotelScreen(
              partner: args.partner,
              onSubmitted: () => args.hotelsBloc.add(const RefreshHotels()),
            ),
          );
        },
      ),
      GoRoute(
        path: '/profile',
        name: profileRouteName,
        builder: (context, state) => _withProfile(
          state,
          const ProfileScreen(),
        ),
      ),
      GoRoute(
        path: '/change-password',
        name: changePasswordRouteName,
        builder: (context, state) => _withProfile(
          state,
          const ChangePasswordScreen(),
        ),
      ),
      GoRoute(
        path: '/notification-settings',
        name: notificationSettingsRouteName,
        builder: (context, state) => BlocProvider<NotificationSettingsBloc>(
          create: (_) => sl<NotificationSettingsBloc>(),
          child: const NotificationSettingsScreen(),
        ),
      ),
      GoRoute(
        path: '/about-us',
        name: aboutUsRouteName,
        builder: (context, state) => const AboutUsScreen(),
      ),
      GoRoute(
        path: '/support',
        name: supportRouteName,
        builder: (context, state) => const SupportScreen(),
      ),
      GoRoute(
        path: '/contact-us',
        name: contactUsRouteName,
        builder: (context, state) => _withProfile(
          state,
          const ContactUsScreen(),
        ),
      ),
      GoRoute(
        path: '/terms',
        name: termsRouteName,
        builder: (context, state) => const TermsScreen(),
      ),
      GoRoute(
        path: '/request-details',
        name: requestDetailsRouteName,
        builder: (context, state) {
          final args = state.extra;
          if (args is! RequestDetailsPassArgs) {
            return const _RouteErrorScreen();
          }
          return BlocProvider<RequestsBloc>.value(
            value: args.requestsBloc,
            child: RequestDetailsScreen(
              kind: args.kind,
              requestId: args.requestId,
            ),
          );
        },
      ),
      GoRoute(
        path: '/add-car',
        name: addCarRouteName,
        builder: (context, state) {
          final args = state.extra;
          if (args is! AddCarPassArgs) {
            return const _RouteErrorScreen();
          }
          return BlocProvider<AddCarBloc>(
            create: (_) => AddCarBloc(
              submitCarUseCase: sl(),
              car: args.car,
            ),
            child: AddCarScreen(
              partner: args.partner,
              onSubmitted: () => args.carsBloc.add(const RefreshCars()),
            ),
          );
        },
      ),
      GoRoute(
        path: '/car-details',
        name: carDetailsRouteName,
        builder: (context, state) {
          final args = state.extra;
          if (args is! CarDetailsPassArgs) {
            return const _RouteErrorScreen();
          }
          return BlocProvider<CarsBloc>.value(
            value: args.carsBloc,
            child: CarDetailsScreen(
              carId: args.carId,
              partner: args.partner,
            ),
          );
        },
      ),
    ],
    errorBuilder: (context, state) => const _RouteErrorScreen(),
  );

  /// Shares the More tab's [ProfileBloc] with a pushed page.
  static Widget _withProfile(GoRouterState state, Widget child) {
    final args = state.extra;
    if (args is! ProfilePassArgs) return const _RouteErrorScreen();
    return BlocProvider<ProfileBloc>.value(
      value: args.profileBloc,
      child: child,
    );
  }
}

class _RouteErrorScreen extends StatelessWidget {
  const _RouteErrorScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const AppBackButton(),
        title: Text(context.l10n.errorTitle),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsetsDirectional.all(24),
          child: Text(
            context.l10n.routeErrorMessage,
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
