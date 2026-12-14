import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/repositories/auth_repository.dart';

class SignUpUseCase {
  const SignUpUseCase(this.repository);

  final AuthRepository repository;

  Future<Result<void>> call({
    required String firstName,
    required String lastName,
    required String companyName,
    required String phone,
    required String email,
    required String password,
    required String role,
  }) =>
      repository.signUp(
        firstName: firstName,
        lastName: lastName,
        companyName: companyName,
        phone: phone,
        email: email,
        password: password,
        role: role,
      );
}
