import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/contact_message.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/notification_preferences.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/seller_profile.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/repositories/profile_repository.dart';

class GetProfileUseCase {
  const GetProfileUseCase(this._repository);

  final ProfileRepository _repository;

  Future<Result<SellerProfile>> call() => _repository.getProfile();
}

class UpdateContactUseCase {
  const UpdateContactUseCase(this._repository);

  final ProfileRepository _repository;

  Future<Result<ProfileUpdateResult>> call({
    required String email,
    required String phone,
  }) =>
      _repository.updateContact(email: email, phone: phone);
}

class VerifyEmailChangeUseCase {
  const VerifyEmailChangeUseCase(this._repository);

  final ProfileRepository _repository;

  Future<Result<SellerProfile>> call({
    required String email,
    required String code,
  }) =>
      _repository.verifyEmailChange(email: email, code: code);
}

class ResendEmailChangeCodeUseCase {
  const ResendEmailChangeCodeUseCase(this._repository);

  final ProfileRepository _repository;

  Future<Result<void>> call({required String email}) =>
      _repository.resendEmailChangeCode(email: email);
}

class SendContactMessageUseCase {
  const SendContactMessageUseCase(this._repository);

  final ProfileRepository _repository;

  Future<Result<void>> call(ContactMessage message) =>
      _repository.sendContactMessage(message);
}

class ChangePasswordUseCase {
  const ChangePasswordUseCase(this._repository);

  final ProfileRepository _repository;

  Future<Result<void>> call({
    required String currentPassword,
    required String newPassword,
  }) =>
      _repository.changePassword(
        currentPassword: currentPassword,
        newPassword: newPassword,
      );
}

class NotificationPreferencesUseCase {
  const NotificationPreferencesUseCase(this._repository);

  final ProfileRepository _repository;

  NotificationPreferences load() => _repository.getNotificationPreferences();

  Future<void> save(NotificationPreferences prefs) =>
      _repository.saveNotificationPreferences(prefs);
}

class SignOutUseCase {
  const SignOutUseCase(this._repository);

  final ProfileRepository _repository;

  Future<void> call() => _repository.signOut();
}
