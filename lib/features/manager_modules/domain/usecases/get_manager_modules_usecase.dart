import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/domain/entities/manager_module_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/domain/repositories/manager_modules_repository.dart';

class GetManagerModulesUseCase {
  const GetManagerModulesUseCase(this.repository);

  final ManagerModulesRepository repository;

  Future<Result<List<ManagerModuleEntity>>> call() => repository.getModules();
}
