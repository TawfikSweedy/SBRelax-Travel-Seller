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
