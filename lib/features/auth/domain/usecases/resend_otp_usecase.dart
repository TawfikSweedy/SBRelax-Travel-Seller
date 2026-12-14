import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/repositories/auth_repository.dart';

class ResendOtpUseCase {
  const ResendOtpUseCase(this.repository);

  final AuthRepository repository;

  Future<Result<void>> call({required String email}) =>
      repository.resendOtp(email: email);
}
