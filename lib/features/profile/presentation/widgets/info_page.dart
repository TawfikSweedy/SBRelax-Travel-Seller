import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/wizard_frame.dart';

/// White page with a back app bar and a scrolling body.
class InfoPage extends StatelessWidget {
  const InfoPage({required this.title, required this.children, super.key});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: WizardAppBar(
        title: title,
        onBack: () => Navigator.of(context).maybePop(),
      ),
      body: ListView(
        padding: EdgeInsetsDirectional.fromSTEB(16.w, 16.h, 16.w, 32.h),
        children: children,
      ),
    );
  }
}

/// Semi-bold heading over a paragraph, 4 apart as in the About page.
class InfoParagraph extends StatelessWidget {
  const InfoParagraph({required this.title, required this.body, super.key});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(bottom: 4.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            title,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            body,
            style: TextStyle(
              fontSize: 14.sp,
              height: 1.33,
              color: AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
