import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/app/app_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_constants.dart';
import 'package:sb_relax_and_travel_seller/core/di/injection_container.dart';
import 'package:sb_relax_and_travel_seller/core/storage/local_storage_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      final isLoggedIn =
          sl<ILocalStorageService>().getBool(AppConstants.isLoggedInKey) ??
              false;
      if (isLoggedIn) {
        final role =
            sl<ILocalStorageService>().getString(AppConstants.userRoleKey);
        context.goNamed(AppRouter.homeRouteNameFor(role));
      } else {
        context.goNamed(AppRouter.signInRouteName);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Center(
        child: Image.asset(
          AssetPaths.logo,
          width: 200.w,
          height: 188.h,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
