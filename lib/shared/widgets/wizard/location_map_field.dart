import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_details_widgets.dart';

/// Map tile with a pin; under it the chosen address, or [hint].
class LocationMapField extends StatelessWidget {
  const LocationMapField({
    required this.onTap,
    required this.hint,
    super.key,
    this.address,
    this.showHint = true,
  });

  final VoidCallback onTap;

  /// Null until a location is set.
  final String? address;
  final String hint;
  final bool showHint;

  @override
  Widget build(BuildContext context) {
    final value = address;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        // TODO(map): pick the point on a real map.
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8.r),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: SizedBox(
              height: 80.h,
              child: Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  Image.asset(AssetPaths.addHotelMap, fit: BoxFit.cover),
                  Center(
                    child: SvgPicture.asset(
                      AssetPaths.addHotelPinIcon,
                      width: 24.w,
                      height: 24.w,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(height: 8.h),
        if (value != null)
          InkWell(onTap: onTap, child: AddressRow(address: value))
        else if (showHint)
          Text(
            hint,
            style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
          ),
      ],
    );
  }
}
