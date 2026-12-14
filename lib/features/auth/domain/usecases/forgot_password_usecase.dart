import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/repositories/auth_repository.dart';

class ForgotPasswordUseCase {
  const ForgotPasswordUseCase(this.repository);

  final AuthRepository repository;

  Future<Result<void>> call({required String email}) =>
      repository.forgotPassword(email: email);
}
