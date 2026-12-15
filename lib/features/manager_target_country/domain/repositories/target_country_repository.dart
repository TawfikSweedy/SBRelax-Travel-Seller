import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/domain/entities/target_country_entity.dart';

abstract class TargetCountryRepository {
  Future<Result<List<TargetCountryEntity>>> getCountries();
}
