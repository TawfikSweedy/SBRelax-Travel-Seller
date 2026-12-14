import 'package:sb_relax_and_travel_seller/features/auth/data/models/user_model.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/entities/auth_session_entity.dart';

class AuthSessionModel extends AuthSessionEntity {
  const AuthSessionModel({
    required super.accessToken,
    required super.refreshToken,
    required UserModel super.user,
  });

  factory AuthSessionModel.fromJson(Map<String, dynamic> json) {
    final userJson = json['user'];
    return AuthSessionModel(
      accessToken: json['accessToken']?.toString() ?? '',
      refreshToken: json['refreshToken']?.toString() ?? '',
      user: UserModel.fromJson(
        userJson is Map<String, dynamic> ? userJson : const <String, dynamic>{},
      ),
    );
  }
}
