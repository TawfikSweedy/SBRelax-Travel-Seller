import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/domain/entities/manager_home_overview_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/domain/repositories/manager_home_repository.dart';

class GetManagerHomeOverviewUseCase {
  const GetManagerHomeOverviewUseCase(this.repository);

  final ManagerHomeRepository repository;

  Future<Result<ManagerHomeOverviewEntity>> call() => repository.getOverview();
}
