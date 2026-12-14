import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/entities/auth_session_entity.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/repositories/auth_repository.dart';

class SignInUseCase {
  const SignInUseCase(this.repository);

  final AuthRepository repository;

  Future<Result<AuthSessionEntity>> call({
    required String email,
    required String password,
    required String role,
  }) =>
      repository.signIn(email: email, password: password, role: role);
}
