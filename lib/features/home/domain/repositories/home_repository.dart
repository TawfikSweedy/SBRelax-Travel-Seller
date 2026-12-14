import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/home/domain/entities/home_overview_entity.dart';

abstract class HomeRepository {
  Future<Result<HomeOverviewEntity>> getHomeOverview();
}
