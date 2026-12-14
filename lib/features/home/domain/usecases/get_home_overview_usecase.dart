import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/home/domain/entities/home_overview_entity.dart';
import 'package:sb_relax_and_travel_seller/features/home/domain/repositories/home_repository.dart';

class GetHomeOverviewUseCase {
  const GetHomeOverviewUseCase(this.repository);

  final HomeRepository repository;

  Future<Result<HomeOverviewEntity>> call() => repository.getHomeOverview();
}
