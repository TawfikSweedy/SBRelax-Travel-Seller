import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_e_visas/domain/entities/e_visa_entities.dart';

const Color _mutedOnDark = Color(0xFF9FB7C9);

/// Navy gradient card that mirrors the applicant's passport data page.
class DigitalPassportCard extends StatelessWidget {
  const DigitalPassportCard({required this.details, super.key});

  final EVisaApplicationDetailsEntity details;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final date =
        DateFormat.yMd(Localizations.localeOf(context).toLanguageTag());

    return Container(
      padding: EdgeInsetsDirectional.all(16.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.r),
        gradient: const LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: <Color>[
            AppColors.secondary,
            AppColors.profileGradientMid,
            AppColors.profileGradientEnd,
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      l10n.digitalPassportLabel,
                      style: TextStyle(
                        fontSize: 11.sp,
                        fontWeight: FontWeight.w700,
                        color: AppColors.verifiedOnDark,
                        letterSpacing: 0.6,
                        height: 1.2,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      details.passportCountry,
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.white,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  Text(
                    'SB RELAX',
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: AppColors.white,
                      height: 1.2,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    l10n.eVisaDeptLabel,
                    style: TextStyle(
                      fontSize: 9.sp,
                      fontWeight: FontWeight.w600,
                      color: _mutedOnDark,
                      height: 1.2,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 14.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _Photo(url: details.photoUrl),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: <Widget>[
                    _Field(label: l10n.fullNameCaps, value: details.fullName),
                    SizedBox(height: 8.h),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: _Field(
                            label: l10n.passportNoCaps,
                            value: details.passportNumber,
                          ),
                        ),
                        Expanded(
                          child: _Field(
                            label: l10n.authorityCaps,
                            value: details.issuingAuthority,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: _Field(
                            label: l10n.dateOfBirthCaps,
                            value: date.format(details.dateOfBirth),
                          ),
                        ),
                        Expanded(
                          child: _Field(
                            label: l10n.dateOfExpiryCaps,
                            value: date.format(details.dateOfExpiry),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (details.mrzLines.isNotEmpty) ...<Widget>[
            SizedBox(height: 14.h),
            Container(
              padding: EdgeInsetsDirectional.all(8.w),
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(6.r),
              ),
              // Machine-readable lines are always left-to-right.
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    for (final line in details.mrzLines)
                      Text(
                        line,
                        maxLines: 1,
                        overflow: TextOverflow.clip,
                        softWrap: false,
                        style: TextStyle(
                          fontSize: 9.sp,
                          color: AppColors.mutedLight,
                          letterSpacing: 0.5,
                          height: 1.4,
                          fontFeatures: const <FontFeature>[
                            FontFeature.tabularFigures(),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _Photo extends StatelessWidget {
  const _Photo({required this.url});

  final String? url;

  @override
  Widget build(BuildContext context) {
    final placeholder = Icon(
      Icons.person_rounded,
      size: 40.w,
      color: AppColors.white.withValues(alpha: 0.6),
    );
    final photo = url;

    return ClipRRect(
      borderRadius: BorderRadius.circular(8.r),
      child: Container(
        width: 72.w,
        height: 88.w,
        color: AppColors.white.withValues(alpha: 0.15),
        alignment: Alignment.center,
        child: photo == null
            ? placeholder
            : Image.network(
                photo,
                width: 72.w,
                height: 88.w,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => placeholder,
              ),
      ),
    );
  }
}

class _Field extends StatelessWidget {
  const _Field({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: TextStyle(
            fontSize: 9.sp,
            fontWeight: FontWeight.w700,
            color: _mutedOnDark,
            height: 1.2,
          ),
        ),
        SizedBox(height: 2.h),
        Text(
          value,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 13.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.white,
            height: 1.2,
          ),
        ),
      ],
    );
  }
}
