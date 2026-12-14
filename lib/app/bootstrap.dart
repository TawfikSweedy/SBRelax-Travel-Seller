import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/core/di/injection_container.dart';
import 'package:sb_relax_and_travel_seller/core/observability/talker_bloc_observer.dart';
import 'package:sb_relax_and_travel_seller/core/observability/talker_service.dart';

Future<void> bootstrap(
  Widget Function() builder, {
  required String environmentUrl,
  required String flavorName,
}) async {
  await runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      FlutterError.onError = (details) {
        TalkerService.error(
          'FlutterError',
          details.exception,
          details.stack,
        );
      };

      PlatformDispatcher.instance.onError = (error, stack) {
        TalkerService.error('PlatformDispatcher', error, stack);
        return true;
      };

      Bloc.observer = TalkerBlocObserver();

      TalkerService.info('Bootstrapping flavor: $flavorName');
      await initDependencies(apiBaseUrl: environmentUrl);

      runApp(builder());
    },
    (error, stackTrace) {
      TalkerService.error('Uncaught zoned error', error, stackTrace);
    },
  );
}
