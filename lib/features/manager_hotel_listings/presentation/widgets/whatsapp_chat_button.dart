import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/shared/utils/external_links.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

/// Full-width mint button that opens a WhatsApp chat with [phone].
class WhatsAppChatButton extends StatelessWidget {
  const WhatsAppChatButton({
    required this.label,
    required this.phone,
    super.key,
  });

  final String label;
  final String phone;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(8.r);

    return Material(
      color: AppColors.primaryLight,
      borderRadius: radius,
      child: InkWell(
        onTap: () => openExternal(context, whatsAppUri(phone)),
        borderRadius: radius,
        child: SizedBox(
          height: 36.h,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              const SvgIcon(
                AssetPaths.managerMsg16,
                size: 14,
                color: AppColors.primary,
              ),
              SizedBox(width: 8.w),
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.primary,
                    height: 1.2,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
