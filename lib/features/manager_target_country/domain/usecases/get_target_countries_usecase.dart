import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/domain/entities/target_country_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/domain/repositories/target_country_repository.dart';

class GetTargetCountriesUseCase {
  const GetTargetCountriesUseCase(this.repository);

  final TargetCountryRepository repository;

  Future<Result<List<TargetCountryEntity>>> call() => repository.getCountries();
}
