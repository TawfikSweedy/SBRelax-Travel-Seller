import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';

/// Navy square filter button beside the search field; dot when active.
class ListingFilterButton extends StatelessWidget {
  const ListingFilterButton({
    required this.isActive,
    required this.onPressed,
    super.key,
  });

  final bool isActive;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 40.h,
      child: Stack(
        clipBehavior: Clip.none,
        children: <Widget>[
          Positioned.fill(
            child: Material(
              color: AppColors.secondary,
              borderRadius: BorderRadius.circular(8.r),
              child: InkWell(
                onTap: onPressed,
                borderRadius: BorderRadius.circular(8.r),
                child: Center(
                  child: SvgPicture.asset(
                    AssetPaths.carsFilterIcon,
                    width: 18.w,
                    height: 18.w,
                  ),
                ),
              ),
            ),
          ),
          if (isActive)
            PositionedDirectional(
              top: -3,
              end: -3,
              child: Container(
                width: 10.w,
                height: 10.w,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.white, width: 1.5),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
