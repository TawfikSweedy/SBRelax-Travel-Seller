import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/screens/cars_screen.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/screens/home_screen.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/screens/hotels_screen.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/screens/more_screen.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/screens/requests_screen.dart';

class MainTabBarScreen extends StatefulWidget {
  const MainTabBarScreen({super.key});

  @override
  State<MainTabBarScreen> createState() => _MainTabBarScreenState();
}

class _MainTabBarScreenState extends State<MainTabBarScreen> {
  int _currentIndex = 0;

  void _selectTab(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: IndexedStack(
        index: _currentIndex,
        children: <Widget>[
          HomeScreen(onNavigateToTab: _selectTab),
          const HotelsScreen(),
          const CarsScreen(),
          const RequestsScreen(),
          const MoreScreen(),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: AppColors.white,
          border: Border(
            top: BorderSide(color: AppColors.segmentBackground),
          ),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(20.w, 12.h, 20.w, 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                _BottomNavItem(
                  iconPath: AssetPaths.navHomeIcon,
                  label: l10n.tabHome,
                  isSelected: _currentIndex == 0,
                  onTap: () => _selectTab(0),
                ),
                _BottomNavItem(
                  iconPath: AssetPaths.navHotelsIcon,
                  label: l10n.tabHotels,
                  isSelected: _currentIndex == 1,
                  onTap: () => _selectTab(1),
                ),
                _BottomNavItem(
                  iconPath: AssetPaths.navCarsIcon,
                  label: l10n.tabCars,
                  isSelected: _currentIndex == 2,
                  onTap: () => _selectTab(2),
                ),
                _BottomNavItem(
                  iconPath: AssetPaths.navRequestsIcon,
                  label: l10n.tabRequests,
                  isSelected: _currentIndex == 3,
                  onTap: () => _selectTab(3),
                ),
                _BottomNavItem(
                  iconPath: AssetPaths.navMoreIcon,
                  label: l10n.tabMore,
                  isSelected: _currentIndex == 4,
                  onTap: () => _selectTab(4),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  const _BottomNavItem({
    required this.iconPath,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String iconPath;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.primary : AppColors.otpPlaceholder;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8.r),
      child: Padding(
        padding:
            EdgeInsetsDirectional.symmetric(horizontal: 6.w, vertical: 4.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SvgPicture.asset(
              iconPath,
              width: 23.w,
              height: 23.w,
              colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            ),
            SizedBox(height: 4.h),
            Text(
              label,
              style: TextStyle(
                fontSize: 10.sp,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
