import 'package:get_it/get_it.dart';
import 'package:sb_relax_and_travel_seller/app/bloc/locale_cubit.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
import 'package:sb_relax_and_travel_seller/core/network/target_country_scope.dart';
import 'package:sb_relax_and_travel_seller/core/storage/local_storage_service.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/repositories/auth_repository.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/usecases/forgot_password_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/usecases/resend_otp_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/usecases/sign_up_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/usecases/verify_reset_code_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/cars/data/datasources/cars_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/cars/data/repositories/cars_repository_impl.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/repositories/cars_repository.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/usecases/delete_car_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/usecases/get_cars_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/usecases/restore_car_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/usecases/submit_car_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/cars_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/home/data/datasources/home_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/home/data/repositories/home_repository_impl.dart';
import 'package:sb_relax_and_travel_seller/features/home/domain/repositories/home_repository.dart';
import 'package:sb_relax_and_travel_seller/features/home/domain/usecases/get_home_overview_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/bloc/home_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/data/datasources/hotels_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/data/repositories/hotels_repository_impl.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/repositories/hotels_repository.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/usecases/delete_hotel_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/usecases/get_hotels_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/usecases/restore_hotel_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/usecases/save_room_inventory_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/usecases/submit_hotel_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/hotels_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/data/datasources/manager_approvals_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/data/repositories/manager_approvals_repository_impl.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/repositories/manager_approvals_repository.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/usecases/get_pending_approvals_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/presentation/bloc/manager_approvals_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/data/datasources/business_setup_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/data/repositories/business_setup_repository_impl.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/domain/repositories/business_setup_repository.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/domain/usecases/business_setup_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/business_setups_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/company_request_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/data/datasources/car_listings_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/data/repositories/car_listings_repository_impl.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/repositories/car_listings_repository.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/domain/usecases/car_listings_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/bloc/car_listing_review_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/bloc/car_listings_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/data/datasources/e_visas_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/data/repositories/e_visas_repository_impl.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/domain/repositories/e_visas_repository.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/domain/usecases/e_visa_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/bloc/e_visa_review_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/presentation/bloc/e_visas_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/data/datasources/flight_bookings_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/data/repositories/flight_bookings_repository_impl.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/repositories/flight_bookings_repository.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/usecases/flight_bookings_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/bloc/flight_booking_details_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/bloc/flight_bookings_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/data/datasources/manager_home_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/data/repositories/manager_home_repository_impl.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/domain/repositories/manager_home_repository.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/domain/usecases/get_manager_home_overview_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/presentation/bloc/manager_home_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/data/datasources/hotel_listings_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/data/repositories/hotel_listings_repository_impl.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/repositories/hotel_listings_repository.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/usecases/hotel_listings_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/agent_account_review_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listing_review_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listings_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/data/datasources/manager_messages_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/data/repositories/manager_messages_repository_impl.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/domain/repositories/manager_messages_repository.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/domain/usecases/manager_messages_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/manager_messages_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/message_details_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/data/datasources/manager_modules_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/data/repositories/manager_modules_repository_impl.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/domain/repositories/manager_modules_repository.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/domain/usecases/get_manager_modules_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/presentation/bloc/manager_modules_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/data/datasources/roles_permissions_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/data/repositories/roles_permissions_repository_impl.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/repositories/roles_permissions_repository.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/usecases/roles_permissions_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/bloc/admin_permissions_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/presentation/bloc/admin_team_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/data/datasources/target_country_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/data/repositories/target_country_repository_impl.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/domain/repositories/target_country_repository.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/domain/usecases/get_target_countries_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/presentation/bloc/target_country_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/data/datasources/tourist_trips_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/data/repositories/tourist_trips_repository_impl.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/repositories/tourist_trips_repository.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/usecases/tourist_trips_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tour_inquiry_details_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_place_details_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_trips_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/repositories/profile_repository.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/usecases/profile_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/notification_settings_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/requests/data/datasources/requests_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/requests/data/repositories/requests_repository_impl.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/repositories/requests_repository.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/usecases/get_requests_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/usecases/respond_to_request_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/bloc/requests_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

final GetIt sl = GetIt.instance;

Future<void> initDependencies({
  String apiBaseUrl = ApiEndpoints.defaultBaseUrl,
}) async {
  final prefs = await SharedPreferences.getInstance();

  sl
    ..registerLazySingleton<ILocalStorageService>(
      () => LocalStorageServiceImpl(prefs),
    )
    ..registerLazySingleton<ISecureStorageService>(
      SecureStorageServiceImpl.new,
    )
    ..registerLazySingleton<TargetCountryScope>(TargetCountryScope.new)
    ..registerLazySingleton<DioClient>(
      () => DioClient(
        baseUrl: apiBaseUrl,
        secureStorageService: sl(),
        localStorageService: sl(),
        targetCountryScope: sl(),
      ),
    )
    ..registerFactory<LocaleCubit>(
      () => LocaleCubit(localStorageService: sl()),
    )
    // -------------------------------------------------------------------------
    // Feature: Auth
    // -------------------------------------------------------------------------
    ..registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(dioClient: sl()),
    )
    ..registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(
        remoteDataSource: sl(),
        secureStorageService: sl(),
        localStorageService: sl(),
      ),
    )
    ..registerLazySingleton<SignInUseCase>(() => SignInUseCase(sl()))
    ..registerLazySingleton<SignUpUseCase>(() => SignUpUseCase(sl()))
    ..registerLazySingleton<VerifyOtpUseCase>(() => VerifyOtpUseCase(sl()))
    ..registerLazySingleton<ResendOtpUseCase>(() => ResendOtpUseCase(sl()))
    ..registerLazySingleton<ForgotPasswordUseCase>(
      () => ForgotPasswordUseCase(sl()),
    )
    ..registerLazySingleton<VerifyResetCodeUseCase>(
      () => VerifyResetCodeUseCase(sl()),
    )
    ..registerLazySingleton<ResetPasswordUseCase>(
      () => ResetPasswordUseCase(sl()),
    )
    ..registerFactory<AuthBloc>(
      () => AuthBloc(
        signInUseCase: sl(),
        signUpUseCase: sl(),
        verifyOtpUseCase: sl(),
        resendOtpUseCase: sl(),
        forgotPasswordUseCase: sl(),
        verifyResetCodeUseCase: sl(),
        resetPasswordUseCase: sl(),
      ),
    )
    // -------------------------------------------------------------------------
    // Feature: Home
    // -------------------------------------------------------------------------
    ..registerLazySingleton<HomeRemoteDataSource>(
      () => HomeRemoteDataSourceImpl(
        dioClient: sl(),
        secureStorageService: sl(),
      ),
    )
    ..registerLazySingleton<HomeRepository>(
      () => HomeRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton<GetHomeOverviewUseCase>(
      () => GetHomeOverviewUseCase(sl()),
    )
    ..registerFactory<HomeBloc>(
      () => HomeBloc(getHomeOverviewUseCase: sl()),
    )
    // -------------------------------------------------------------------------
    // Feature: Manager Home
    // -------------------------------------------------------------------------
    ..registerLazySingleton<ManagerHomeRemoteDataSource>(
      () => ManagerHomeRemoteDataSourceImpl(
        dioClient: sl(),
        secureStorageService: sl(),
      ),
    )
    ..registerLazySingleton<ManagerHomeRepository>(
      () => ManagerHomeRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton<GetManagerHomeOverviewUseCase>(
      () => GetManagerHomeOverviewUseCase(sl()),
    )
    ..registerFactory<ManagerHomeBloc>(
      () => ManagerHomeBloc(getOverview: sl()),
    )
    // -------------------------------------------------------------------------
    // Feature: Manager Approvals
    // -------------------------------------------------------------------------
    ..registerLazySingleton<ManagerApprovalsRemoteDataSource>(
      () => ManagerApprovalsRemoteDataSourceImpl(
        dioClient: sl(),
        secureStorageService: sl(),
      ),
    )
    ..registerLazySingleton<ManagerApprovalsRepository>(
      () => ManagerApprovalsRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton<GetPendingApprovalsUseCase>(
      () => GetPendingApprovalsUseCase(sl()),
    )
    ..registerFactory<ManagerApprovalsBloc>(
      () => ManagerApprovalsBloc(getApprovals: sl()),
    )
    // -------------------------------------------------------------------------
    // Feature: Manager Modules
    // -------------------------------------------------------------------------
    ..registerLazySingleton<ManagerModulesRemoteDataSource>(
      () => ManagerModulesRemoteDataSourceImpl(
        dioClient: sl(),
        secureStorageService: sl(),
      ),
    )
    ..registerLazySingleton<ManagerModulesRepository>(
      () => ManagerModulesRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton<GetManagerModulesUseCase>(
      () => GetManagerModulesUseCase(sl()),
    )
    ..registerFactory<ManagerModulesBloc>(
      () => ManagerModulesBloc(getModules: sl()),
    )
    // -------------------------------------------------------------------------
    // Feature: Manager Business Setup
    // -------------------------------------------------------------------------
    ..registerLazySingleton<BusinessSetupRemoteDataSource>(
      () => BusinessSetupRemoteDataSourceImpl(
        dioClient: sl(),
        secureStorageService: sl(),
      ),
    )
    ..registerLazySingleton<BusinessSetupRepository>(
      () => BusinessSetupRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton<GetBusinessSetupRequestsUseCase>(
      () => GetBusinessSetupRequestsUseCase(sl()),
    )
    ..registerLazySingleton<GetCompanyRequestUseCase>(
      () => GetCompanyRequestUseCase(sl()),
    )
    ..registerLazySingleton<SaveCompanyRequestStatusUseCase>(
      () => SaveCompanyRequestStatusUseCase(sl()),
    )
    ..registerLazySingleton<SendCompanyRequestAttachmentUseCase>(
      () => SendCompanyRequestAttachmentUseCase(sl()),
    )
    ..registerFactory<BusinessSetupsBloc>(
      () => BusinessSetupsBloc(getRequests: sl()),
    )
    ..registerFactory<CompanyRequestBloc>(
      () => CompanyRequestBloc(
        getRequest: sl(),
        saveStatus: sl(),
        sendAttachment: sl(),
      ),
    )
    // -------------------------------------------------------------------------
    // Feature: Manager Target Country
    // -------------------------------------------------------------------------
    ..registerLazySingleton<TargetCountryRemoteDataSource>(
      () => TargetCountryRemoteDataSourceImpl(
        dioClient: sl(),
        secureStorageService: sl(),
      ),
    )
    ..registerLazySingleton<TargetCountryRepository>(
      () => TargetCountryRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton<GetTargetCountriesUseCase>(
      () => GetTargetCountriesUseCase(sl()),
    )
    ..registerFactory<TargetCountryBloc>(
      () => TargetCountryBloc(getCountries: sl(), scope: sl()),
    )
    // -------------------------------------------------------------------------
    // Feature: Manager Roles & Permissions
    // -------------------------------------------------------------------------
    ..registerLazySingleton<RolesPermissionsRemoteDataSource>(
      () => RolesPermissionsRemoteDataSourceImpl(
        dioClient: sl(),
        secureStorageService: sl(),
      ),
    )
    ..registerLazySingleton<RolesPermissionsRepository>(
      () => RolesPermissionsRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton<GetAdminTeamUseCase>(
      () => GetAdminTeamUseCase(sl()),
    )
    ..registerLazySingleton<GetAdminPermissionsUseCase>(
      () => GetAdminPermissionsUseCase(sl()),
    )
    ..registerLazySingleton<UpdateAdminPermissionsUseCase>(
      () => UpdateAdminPermissionsUseCase(sl()),
    )
    ..registerFactory<AdminTeamBloc>(
      () => AdminTeamBloc(getTeam: sl()),
    )
    ..registerFactory<AdminPermissionsBloc>(
      () => AdminPermissionsBloc(
        getPermissions: sl(),
        updatePermissions: sl(),
      ),
    )
    // -------------------------------------------------------------------------
    // Feature: Manager Tourist Trips
    // -------------------------------------------------------------------------
    ..registerLazySingleton<TouristTripsRemoteDataSource>(
      () => TouristTripsRemoteDataSourceImpl(
        dioClient: sl(),
        secureStorageService: sl(),
      ),
    )
    ..registerLazySingleton<TouristTripsRepository>(
      () => TouristTripsRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton<GetTouristPlacesUseCase>(
      () => GetTouristPlacesUseCase(sl()),
    )
    ..registerLazySingleton<GetTouristPlaceUseCase>(
      () => GetTouristPlaceUseCase(sl()),
    )
    ..registerLazySingleton<SetPlaceActiveUseCase>(
      () => SetPlaceActiveUseCase(sl()),
    )
    ..registerLazySingleton<DeletePlaceUseCase>(
      () => DeletePlaceUseCase(sl()),
    )
    ..registerLazySingleton<GetTourInquiriesUseCase>(
      () => GetTourInquiriesUseCase(sl()),
    )
    ..registerLazySingleton<GetTourInquiryUseCase>(
      () => GetTourInquiryUseCase(sl()),
    )
    ..registerLazySingleton<UpdateInquiryStatusUseCase>(
      () => UpdateInquiryStatusUseCase(sl()),
    )
    ..registerLazySingleton<DeleteInquiryUseCase>(
      () => DeleteInquiryUseCase(sl()),
    )
    ..registerFactory<TouristTripsBloc>(
      () => TouristTripsBloc(
        getPlaces: sl(),
        getInquiries: sl(),
        setPlaceActive: sl(),
        deletePlace: sl(),
        updateInquiryStatus: sl(),
        deleteInquiry: sl(),
      ),
    )
    ..registerFactory<TouristPlaceDetailsBloc>(
      () => TouristPlaceDetailsBloc(getDetails: sl()),
    )
    ..registerFactory<TourInquiryDetailsBloc>(
      () => TourInquiryDetailsBloc(getDetails: sl()),
    )
    // -------------------------------------------------------------------------
    // Feature: Manager Messages
    // -------------------------------------------------------------------------
    ..registerLazySingleton<ManagerMessagesRemoteDataSource>(
      () => ManagerMessagesRemoteDataSourceImpl(
        dioClient: sl(),
        secureStorageService: sl(),
      ),
    )
    ..registerLazySingleton<ManagerMessagesRepository>(
      () => ManagerMessagesRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton<GetManagerMessagesUseCase>(
      () => GetManagerMessagesUseCase(sl()),
    )
    ..registerLazySingleton<GetManagerMessageUseCase>(
      () => GetManagerMessageUseCase(sl()),
    )
    ..registerLazySingleton<MarkMessageReadUseCase>(
      () => MarkMessageReadUseCase(sl()),
    )
    ..registerFactory<ManagerMessagesBloc>(
      () => ManagerMessagesBloc(getMessages: sl(), markRead: sl()),
    )
    ..registerFactory<MessageDetailsBloc>(
      () => MessageDetailsBloc(getMessage: sl(), markRead: sl()),
    )
    // -------------------------------------------------------------------------
    // Feature: Manager Flight Bookings
    // -------------------------------------------------------------------------
    ..registerLazySingleton<FlightBookingsRemoteDataSource>(
      () => FlightBookingsRemoteDataSourceImpl(
        dioClient: sl(),
        secureStorageService: sl(),
      ),
    )
    ..registerLazySingleton<FlightBookingsRepository>(
      () => FlightBookingsRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton<GetFlightBookingsUseCase>(
      () => GetFlightBookingsUseCase(sl()),
    )
    ..registerLazySingleton<GetFlightBookingUseCase>(
      () => GetFlightBookingUseCase(sl()),
    )
    ..registerFactory<FlightBookingsBloc>(
      () => FlightBookingsBloc(getBookings: sl()),
    )
    ..registerFactory<FlightBookingDetailsBloc>(
      () => FlightBookingDetailsBloc(getBooking: sl()),
    )
    // -------------------------------------------------------------------------
    // Feature: Manager Car Listings
    // -------------------------------------------------------------------------
    ..registerLazySingleton<CarListingsRemoteDataSource>(
      () => CarListingsRemoteDataSourceImpl(
        dioClient: sl(),
        secureStorageService: sl(),
      ),
    )
    ..registerLazySingleton<CarListingsRepository>(
      () => CarListingsRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton<GetCarListingsUseCase>(
      () => GetCarListingsUseCase(sl()),
    )
    ..registerLazySingleton<GetCarListingUseCase>(
      () => GetCarListingUseCase(sl()),
    )
    ..registerLazySingleton<SaveCarDecisionUseCase>(
      () => SaveCarDecisionUseCase(sl()),
    )
    ..registerFactory<CarListingsBloc>(
      () => CarListingsBloc(getListings: sl()),
    )
    ..registerFactory<CarListingReviewBloc>(
      () => CarListingReviewBloc(getListing: sl(), saveDecision: sl()),
    )
    // -------------------------------------------------------------------------
    // Feature: Manager Hotel Listings
    // -------------------------------------------------------------------------
    ..registerLazySingleton<HotelListingsRemoteDataSource>(
      () => HotelListingsRemoteDataSourceImpl(
        dioClient: sl(),
        secureStorageService: sl(),
      ),
    )
    ..registerLazySingleton<HotelListingsRepository>(
      () => HotelListingsRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton<GetAgentAccountsUseCase>(
      () => GetAgentAccountsUseCase(sl()),
    )
    ..registerLazySingleton<GetAgentAccountUseCase>(
      () => GetAgentAccountUseCase(sl()),
    )
    ..registerLazySingleton<ApplyAgentDecisionUseCase>(
      () => ApplyAgentDecisionUseCase(sl()),
    )
    ..registerLazySingleton<GetHotelListingsUseCase>(
      () => GetHotelListingsUseCase(sl()),
    )
    ..registerLazySingleton<GetHotelListingUseCase>(
      () => GetHotelListingUseCase(sl()),
    )
    ..registerLazySingleton<ApplyHotelDecisionUseCase>(
      () => ApplyHotelDecisionUseCase(sl()),
    )
    ..registerFactory<HotelListingsBloc>(
      () => HotelListingsBloc(getAgentAccounts: sl(), getHotelListings: sl()),
    )
    ..registerFactory<AgentAccountReviewBloc>(
      () => AgentAccountReviewBloc(getAccount: sl(), applyDecision: sl()),
    )
    ..registerFactory<HotelListingReviewBloc>(
      () => HotelListingReviewBloc(getListing: sl(), applyDecision: sl()),
    )
    // -------------------------------------------------------------------------
    // Feature: Manager E-Visas
    // -------------------------------------------------------------------------
    ..registerLazySingleton<EVisasRemoteDataSource>(
      () => EVisasRemoteDataSourceImpl(
        dioClient: sl(),
        secureStorageService: sl(),
      ),
    )
    ..registerLazySingleton<EVisasRepository>(
      () => EVisasRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton<GetEVisaApplicationsUseCase>(
      () => GetEVisaApplicationsUseCase(sl()),
    )
    ..registerLazySingleton<GetEVisaApplicationUseCase>(
      () => GetEVisaApplicationUseCase(sl()),
    )
    ..registerLazySingleton<ApplyEVisaDecisionUseCase>(
      () => ApplyEVisaDecisionUseCase(sl()),
    )
    ..registerFactory<EVisasBloc>(
      () => EVisasBloc(getApplications: sl()),
    )
    ..registerFactory<EVisaReviewBloc>(
      () => EVisaReviewBloc(getApplication: sl(), applyDecision: sl()),
    )
    // -------------------------------------------------------------------------
    // Feature: Hotels
    // -------------------------------------------------------------------------
    ..registerLazySingleton<HotelsRemoteDataSource>(
      () => HotelsRemoteDataSourceImpl(
        dioClient: sl(),
        secureStorageService: sl(),
      ),
    )
    ..registerLazySingleton<HotelsRepository>(
      () => HotelsRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton<GetHotelsUseCase>(() => GetHotelsUseCase(sl()))
    ..registerLazySingleton<RestoreHotelUseCase>(
      () => RestoreHotelUseCase(sl()),
    )
    ..registerLazySingleton<DeleteHotelUseCase>(
      () => DeleteHotelUseCase(sl()),
    )
    ..registerLazySingleton<SaveRoomInventoryUseCase>(
      () => SaveRoomInventoryUseCase(sl()),
    )
    ..registerLazySingleton<SubmitHotelUseCase>(
      () => SubmitHotelUseCase(sl()),
    )
    ..registerFactory<HotelsBloc>(
      () => HotelsBloc(
        getHotelsUseCase: sl(),
        restoreHotelUseCase: sl(),
        deleteHotelUseCase: sl(),
        saveRoomInventoryUseCase: sl(),
      ),
    )
    // -------------------------------------------------------------------------
    // Feature: Cars
    // -------------------------------------------------------------------------
    ..registerLazySingleton<CarsRemoteDataSource>(
      () => CarsRemoteDataSourceImpl(
        dioClient: sl(),
        secureStorageService: sl(),
      ),
    )
    ..registerLazySingleton<CarsRepository>(
      () => CarsRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton<GetCarsUseCase>(() => GetCarsUseCase(sl()))
    ..registerLazySingleton<RestoreCarUseCase>(() => RestoreCarUseCase(sl()))
    ..registerLazySingleton<DeleteCarUseCase>(() => DeleteCarUseCase(sl()))
    ..registerLazySingleton<SubmitCarUseCase>(() => SubmitCarUseCase(sl()))
    ..registerFactory<CarsBloc>(
      () => CarsBloc(
        getCarsUseCase: sl(),
        restoreCarUseCase: sl(),
        deleteCarUseCase: sl(),
      ),
    )
    // -------------------------------------------------------------------------
    // Feature: Requests
    // -------------------------------------------------------------------------
    ..registerLazySingleton<RequestsRemoteDataSource>(
      () => RequestsRemoteDataSourceImpl(
        dioClient: sl(),
        secureStorageService: sl(),
      ),
    )
    ..registerLazySingleton<RequestsRepository>(
      () => RequestsRepositoryImpl(remoteDataSource: sl()),
    )
    ..registerLazySingleton<GetRequestsUseCase>(() => GetRequestsUseCase(sl()))
    ..registerLazySingleton<AcceptRequestUseCase>(
      () => AcceptRequestUseCase(sl()),
    )
    ..registerLazySingleton<RejectRequestUseCase>(
      () => RejectRequestUseCase(sl()),
    )
    ..registerFactory<RequestsBloc>(
      () => RequestsBloc(
        getRequestsUseCase: sl(),
        acceptRequestUseCase: sl(),
        rejectRequestUseCase: sl(),
      ),
    )
    // -------------------------------------------------------------------------
    // Feature: Profile & Settings
    // -------------------------------------------------------------------------
    ..registerLazySingleton<ProfileRemoteDataSource>(
      () => ProfileRemoteDataSourceImpl(
        dioClient: sl(),
        secureStorageService: sl(),
      ),
    )
    ..registerLazySingleton<ProfileRepository>(
      () => ProfileRepositoryImpl(
        remoteDataSource: sl(),
        localStorageService: sl(),
        secureStorageService: sl(),
      ),
    )
    ..registerLazySingleton<GetProfileUseCase>(() => GetProfileUseCase(sl()))
    ..registerLazySingleton<UpdateContactUseCase>(
      () => UpdateContactUseCase(sl()),
    )
    ..registerLazySingleton<VerifyEmailChangeUseCase>(
      () => VerifyEmailChangeUseCase(sl()),
    )
    ..registerLazySingleton<ResendEmailChangeCodeUseCase>(
      () => ResendEmailChangeCodeUseCase(sl()),
    )
    ..registerLazySingleton<ChangePasswordUseCase>(
      () => ChangePasswordUseCase(sl()),
    )
    ..registerLazySingleton<SendContactMessageUseCase>(
      () => SendContactMessageUseCase(sl()),
    )
    ..registerLazySingleton<NotificationPreferencesUseCase>(
      () => NotificationPreferencesUseCase(sl()),
    )
    ..registerLazySingleton<SignOutUseCase>(() => SignOutUseCase(sl()))
    ..registerFactory<ProfileBloc>(
      () => ProfileBloc(
        getProfileUseCase: sl(),
        updateContactUseCase: sl(),
        verifyEmailChangeUseCase: sl(),
        resendEmailChangeCodeUseCase: sl(),
        changePasswordUseCase: sl(),
        sendContactMessageUseCase: sl(),
        signOutUseCase: sl(),
      ),
    )
    ..registerFactory<NotificationSettingsBloc>(
      () => NotificationSettingsBloc(sl()),
    );
}
