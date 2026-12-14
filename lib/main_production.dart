import 'package:sb_relax_and_travel_seller/app/app.dart';
import 'package:sb_relax_and_travel_seller/app/bootstrap.dart';
import 'package:sb_relax_and_travel_seller/core/network/api_endpoints.dart';

void main() {
  bootstrap(
    () => const App(),
    environmentUrl: ApiEndpoints.defaultBaseUrl,
    flavorName: 'production',
  );
}
