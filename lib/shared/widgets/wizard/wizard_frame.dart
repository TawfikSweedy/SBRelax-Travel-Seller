import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_buttons.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/wizard_stepper.dart';

/// App bar, stepper, scrolling step body and the Back / Next pair of an
/// Add / Edit listing form.
class WizardFrame extends StatelessWidget {
  const WizardFrame({
    required this.title,
    required this.stepLabels,
    required this.currentStep,
    required this.bodyKey,
    required this.body,
    required this.scrollController,
    required this.onBack,
    required this.bottom,
    super.key,
  });

  final String title;
  final List<String> stepLabels;
  final int currentStep;

  /// Changes with the step (and a restarted form) so the body starts fresh.
  final Key bodyKey;
  final Widget body;
  final ScrollController scrollController;
  final VoidCallback onBack;

  /// Usually [WizardButtons].
  final Widget bottom;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: WizardAppBar(title: title, onBack: onBack),
      body: SafeArea(
        top: false,
        bottom: false,
        child: Column(
          children: <Widget>[
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(21.w, 8.h, 21.w, 16.h),
              child: WizardStepper(labels: stepLabels, current: currentStep),
            ),
            Expanded(
              child: SingleChildScrollView(
                key: bodyKey,
                controller: scrollController,
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: EdgeInsetsDirectional.fromSTEB(16.w, 0, 16.w, 24.h),
                child: body,
              ),
            ),
            bottom,
          ],
        ),
      ),
    );
  }
}

class WizardAppBar extends StatelessWidget implements PreferredSizeWidget {
  const WizardAppBar({required this.title, required this.onBack, super.key});

  final String title;
  final VoidCallback onBack;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.white,
      surfaceTintColor: AppColors.white,
      automaticallyImplyLeading: false,
      leadingWidth: 46.w,
      leading: Padding(
        padding: EdgeInsetsDirectional.only(start: 16.w),
        child: Center(
          child: InkWell(
            onTap: onBack,
            customBorder: const CircleBorder(),
            child: DirectionalIcon(
              child: SvgPicture.asset(
                AssetPaths.hotelsBackIcon,
                width: 30.w,
                height: 30.w,
              ),
            ),
          ),
        ),
      ),
      centerTitle: true,
      title: Text(
        title,
        style: TextStyle(
          fontSize: 18.sp,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
    );
  }
}
