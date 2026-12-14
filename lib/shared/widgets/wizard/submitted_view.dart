import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/wizard_form_widgets.dart';

/// "Under Review" page after a successful submit. When editing there is
/// only a Close button.
class ListingSubmittedView extends StatelessWidget {
  const ListingSubmittedView({
    required this.title,
    required this.message,
    required this.isEdit,
    required this.onClose,
    required this.onSubmitAnother,
    super.key,
  });

  final String title;
  final String message;
  final bool isEdit;
  final VoidCallback onClose;
  final VoidCallback onSubmitAnother;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Expanded(
              child: Center(
                child: Padding(
                  padding: EdgeInsetsDirectional.symmetric(horizontal: 46.w),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      SvgPicture.asset(
                        AssetPaths.addHotelUnderReviewIcon,
                        width: 113.w,
                        height: 100.w,
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        title,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 20.sp,
                          fontWeight: FontWeight.w700,
                          color: AppColors.secondary,
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        message,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16.sp,
                          height: 1.3,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      // Sits a little above the middle, as in the design.
                      SizedBox(height: 100.h),
                    ],
                  ),
                ),
              ),
            ),
            WizardButtons(
              backLabel: isEdit ? null : l10n.closeButton,
              nextLabel: isEdit ? l10n.closeButton : l10n.submitAnotherButton,
              onBack: onClose,
              onNext: isEdit ? onClose : onSubmitAnother,
            ),
          ],
        ),
      ),
    );
  }
}
