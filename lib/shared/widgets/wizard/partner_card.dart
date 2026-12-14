import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';

/// The signed-in seller, shown on the "Verified Partner Account" card.
class PartnerInfo {
  const PartnerInfo({
    required this.name,
    required this.phone,
    required this.email,
  });

  final String name;
  final String phone;
  final String email;
}

/// Green "Verified Partner Account" card.
class PartnerCard extends StatelessWidget {
  const PartnerCard({required this.partner, super.key});

  final PartnerInfo partner;

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontSize: 18.sp,
      height: 1.3,
      color: AppColors.textMuted,
    );
    final contact = <String>[partner.phone, partner.email]
        .where((s) => s.isNotEmpty)
        .join(' - ');

    return Container(
      padding: EdgeInsetsDirectional.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.partnerCard,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            context.l10n.verifiedPartnerTitle,
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 12.h),
          Row(
            children: <Widget>[
              SvgPicture.asset(
                AssetPaths.addHotelPartnerIcon,
                width: 32.w,
                height: 32.w,
              ),
              SizedBox(width: 8.w),
              Expanded(child: Text(partner.name, style: style)),
            ],
          ),
          if (contact.isNotEmpty) ...<Widget>[
            SizedBox(height: 12.h),
            Text(contact, style: style),
          ],
        ],
      ),
    );
  }
}

/// Icon, title and a short note on a tinted card.
class InfoNoteCard extends StatelessWidget {
  const InfoNoteCard({
    required this.icon,
    required this.title,
    required this.message,
    super.key,
    this.color = AppColors.uploadSurface,
    this.iconColor = AppColors.primary,
  });

  final IconData icon;
  final String title;
  final String message;
  final Color color;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.all(12.w),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 32.w,
            height: 32.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 18.w, color: iconColor),
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 13.sp,
                    height: 1.4,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
