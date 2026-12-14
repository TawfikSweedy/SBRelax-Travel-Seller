import 'package:get_it/get_it.dart';
import 'package:sb_relax_and_travel_seller/app/bloc/locale_cubit.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';
import 'package:sb_relax_and_travel_seller/core/network/dio_client.dart';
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
    ..registerLazySingleton<DioClient>(
      () => DioClient(
        baseUrl: apiBaseUrl,
        secureStorageService: sl(),
        localStorageService: sl(),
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
