import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/contact_message.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/notification_preferences.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/seller_profile.dart';

abstract class ProfileRepository {
  Future<Result<SellerProfile>> getProfile();

  Future<Result<ProfileUpdateResult>> updateContact({
    required String email,
    required String phone,
  });

  Future<Result<SellerProfile>> verifyEmailChange({
    required String email,
    required String code,
  });

  Future<Result<void>> resendEmailChangeCode({required String email});

  Future<Result<void>> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  Future<Result<void>> sendContactMessage(ContactMessage message);

  NotificationPreferences getNotificationPreferences();

  Future<void> saveNotificationPreferences(NotificationPreferences prefs);

  /// Ends the session on the server (best effort) and clears local data.
  Future<void> signOut();
}
