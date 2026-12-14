import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/error/exceptions.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/core/storage/local_storage_service.dart';
import 'package:sb_relax_and_travel_seller/core/storage/secure_storage_service.dart';
import 'package:sb_relax_and_travel_seller/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/contact_message.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/notification_preferences.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/seller_profile.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  const ProfileRepositoryImpl({
    required this.remoteDataSource,
    required this.localStorageService,
    required this.secureStorageService,
  });

  static const String _disabledNotificationsKey = 'disabled_notifications';

  final ProfileRemoteDataSource remoteDataSource;
  final ILocalStorageService localStorageService;
  final ISecureStorageService secureStorageService;

  @override
  Future<Result<SellerProfile>> getProfile() =>
      _guard(remoteDataSource.getProfile);

  @override
  Future<Result<ProfileUpdateResult>> updateContact({
    required String email,
    required String phone,
  }) =>
      _guard(() => remoteDataSource.updateContact(email: email, phone: phone));

  @override
  Future<Result<SellerProfile>> verifyEmailChange({
    required String email,
    required String code,
  }) =>
      _guard(
        () => remoteDataSource.verifyEmailChange(email: email, code: code),
      );

  @override
  Future<Result<void>> resendEmailChangeCode({required String email}) =>
      _guard(() => remoteDataSource.resendEmailChangeCode(email: email));

  @override
  Future<Result<void>> changePassword({
    required String currentPassword,
    required String newPassword,
  }) =>
      _guard(
        () => remoteDataSource.changePassword(
          currentPassword: currentPassword,
          newPassword: newPassword,
        ),
      );

  @override
  Future<Result<void>> sendContactMessage(ContactMessage message) =>
      _guard(() => remoteDataSource.sendContactMessage(message));

  @override
  NotificationPreferences getNotificationPreferences() {
    final saved =
        localStorageService.getString(_disabledNotificationsKey) ?? '';
    final names = saved.split(',').toSet();
    return NotificationPreferences(
      NotificationTopic.values.where((t) => names.contains(t.name)).toSet(),
    );
  }

  @override
  Future<void> saveNotificationPreferences(NotificationPreferences prefs) {
    // TODO(backend): sync with the server once there is an endpoint.
    return localStorageService.setString(
      _disabledNotificationsKey,
      prefs.disabled.map((t) => t.name).join(','),
    );
  }

  @override
  Future<void> signOut() async {
    try {
      await remoteDataSource.signOut();
    } catch (_) {
      // Signing out locally must still work when the call fails.
    }
    await secureStorageService.deleteAllSecureData();
    await localStorageService.remove(AppConstants.userDataKey);
    await localStorageService.remove(AppConstants.isLoggedInKey);
    await localStorageService.remove(AppConstants.userRoleKey);
  }

  Future<Result<T>> _guard<T>(Future<T> Function() request) async {
    try {
      return Success<T>(await request());
    } on ServerException catch (e) {
      return Error<T>(
        ServerFailure(message: e.message, code: e.statusCode?.toString()),
      );
    } on NetworkException catch (e) {
      return Error<T>(NetworkFailure(message: e.message));
    } catch (_) {
      return Error<T>(const UnexpectedFailure());
    }
  }
}
