import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/entities/user_entity.dart';

class AuthSessionEntity extends Equatable {
  const AuthSessionEntity({
    required this.accessToken,
    required this.refreshToken,
    required this.user,
  });

  final String accessToken;
  final String refreshToken;
  final UserEntity user;

  @override
  List<Object?> get props => <Object?>[accessToken, refreshToken, user];
}
