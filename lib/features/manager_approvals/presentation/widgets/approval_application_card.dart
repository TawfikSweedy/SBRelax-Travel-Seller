import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/l10n/app_localizations.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/dot_badge.dart';

class ApprovalApplicationCard extends StatelessWidget {
  const ApprovalApplicationCard({
    required this.application,
    required this.onAction,
    this.now,
    super.key,
  });

  final ApprovalApplicationEntity application;

  /// "Review" for an e-visa, "View & Manage" for a business setup.
  final VoidCallback onAction;

  /// Clock for the "17d" age; defaults to now.
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final a = application;
    final isVisa = a.kind == ApprovalKind.eVisa;

    final rows = <(String, String)>[
      (l10n.phoneLabel, a.phone),
      if (isVisa) ...<(String, String)>[
        (l10n.targetCountryLabel, a.targetCountry),
        (l10n.passportLabel, a.maskedPassport ?? '—'),
        (
          l10n.submittedOnLabel,
          l10n.submittedWithAge(
            DateFormat('d MMM y, HH:mm', locale).format(a.submittedAt),
            (now ?? DateTime.now()).difference(a.submittedAt).inDays,
          ),
        ),
      ] else ...<(String, String)>[
        (l10n.proposedNameLabel, a.proposedName ?? '—'),
        (l10n.altNamesLabel, a.alternativeNames.join(', ')),
        (l10n.targetCountryLabel, a.targetCountry),
        (l10n.packageLabel, a.packageName ?? '—'),
        (l10n.agentLabel, a.agentCode ?? '—'),
        (
          l10n.submittedOnLabel,
          DateFormat.yMd(locale).format(a.submittedAt),
        ),
      ],
    ];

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
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                width: 40.w,
                height: 40.w,
                decoration: BoxDecoration(
                  color: isVisa
                      ? AppColors.documentTile
                      : AppColors.newRequestLight,
                  borderRadius: BorderRadius.circular(9.r),
                ),
                alignment: Alignment.center,
                child: SvgPicture.asset(
                  isVisa
                      ? AssetPaths.managerPassportIcon
                      : AssetPaths.managerBriefIcon,
                  width: 20.w,
                  height: 20.w,
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      a.applicantName,
                      maxLines: 1,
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
                      a.email,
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
              ApprovalStatusBadge(status: a.status),
            ],
          ),
          for (final (label, value) in rows) ...<Widget>[
            SizedBox(height: 10.h),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.textSecondary,
                    height: 1.2,
                  ),
                ),
                SizedBox(width: 8.w),
                Expanded(
                  child: Text(
                    value,
                    textAlign: TextAlign.end,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                      height: 1.2,
                    ),
                  ),
                ),
              ],
            ),
          ],
          SizedBox(height: 10.h),
          SizedBox(
            height: 34.h,
            child: ElevatedButton(
              onPressed: onAction,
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
                isVisa ? l10n.reviewButton : l10n.viewManageButton,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Dot + label pill for an application's status.
class ApprovalStatusBadge extends StatelessWidget {
  const ApprovalStatusBadge({required this.status, super.key});

  final ApprovalStatus status;

  @override
  Widget build(BuildContext context) {
    final label = approvalStatusLabel(context.l10n, status);
    final (color, background) = switch (status) {
      ApprovalStatus.submitted => (AppColors.submitted, AppColors.documentTile),
      ApprovalStatus.underReview => (AppColors.pending, AppColors.pendingLight),
      ApprovalStatus.approved => (AppColors.success, AppColors.successLight),
      ApprovalStatus.rejected => (AppColors.error, AppColors.errorLight),
      ApprovalStatus.cancelled => (
          AppColors.textSecondary,
          AppColors.neutralBadge,
        ),
    };

    return DotBadge(label: label, color: color, background: background);
  }
}

/// Localized name of an application status.
String approvalStatusLabel(AppLocalizations l10n, ApprovalStatus status) =>
    switch (status) {
      ApprovalStatus.submitted => l10n.approvalSubmitted,
      ApprovalStatus.underReview => l10n.approvalUnderReview,
      ApprovalStatus.approved => l10n.approvalApproved,
      ApprovalStatus.rejected => l10n.approvalRejected,
      ApprovalStatus.cancelled => l10n.approvalCancelled,
    };
