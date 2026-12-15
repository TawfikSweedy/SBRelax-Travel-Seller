import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';

/// White bordered card with 10px gaps between its rows.
class ReviewCard extends StatelessWidget {
  const ReviewCard({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.all(14.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          for (final (i, child) in children.indexed) ...<Widget>[
            if (i > 0) SizedBox(height: 10.h),
            child,
          ],
        ],
      ),
    );
  }
}

/// Card header: leading tile, navy title over a gray caption, and a badge.
class ReviewCardHeader extends StatelessWidget {
  const ReviewCardHeader({
    required this.leading,
    required this.title,
    required this.caption,
    required this.badge,
    this.titleMaxLines = 1,
    super.key,
  });

  final Widget leading;
  final String title;
  final String caption;
  final Widget badge;
  final int titleMaxLines;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        leading,
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                title,
                maxLines: titleMaxLines,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.secondary,
                  height: 1.2,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                caption,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11.sp,
                  color: AppColors.textSecondary,
                  height: 1.2,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 8.w),
        badge,
      ],
    );
  }
}

/// Navy main button, 34px tall, filling the row next to quick actions.
class ReviewCardMainButton extends StatelessWidget {
  const ReviewCardMainButton({
    required this.label,
    required this.onPressed,
    super.key,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 34.h,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.secondary,
          foregroundColor: AppColors.white,
          elevation: 0,
          padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(fontSize: 14.sp, color: AppColors.white),
        ),
      ),
    );
  }
}

/// Bold section title with a gray count at the end.
class TitleCountRow extends StatelessWidget {
  const TitleCountRow({required this.title, required this.count, super.key});

  final String title;
  final String count;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 15.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
              height: 1.2,
            ),
          ),
        ),
        SizedBox(width: 8.w),
        Text(
          count,
          style: TextStyle(
            fontSize: 12.sp,
            color: AppColors.textSecondary,
            height: 1.2,
          ),
        ),
      ],
    );
  }
}

/// Centered gray "Nothing to review here." under an empty list.
class NothingToReviewText extends StatelessWidget {
  const NothingToReviewText({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(top: 32.h),
      child: Text(
        context.l10n.nothingToReview,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
      ),
    );
  }
}
