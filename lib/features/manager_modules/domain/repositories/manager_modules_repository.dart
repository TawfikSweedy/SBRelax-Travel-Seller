import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/domain/entities/manager_module_entity.dart';

abstract class ManagerModulesRepository {
  /// The modules the signed-in admin can open, with their access level.
  Future<Result<List<ManagerModuleEntity>>> getModules();
}
