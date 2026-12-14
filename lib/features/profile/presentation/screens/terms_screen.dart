import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/constants/company_info.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/widgets/info_page.dart';

// TODO(content): replace with the approved terms and privacy policy.
class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final updated = DateFormat.yMMMM(locale).format(CompanyInfo.termsUpdatedOn);
    final sections = <(String, String)>[
      (l10n.termsUseTitle, l10n.termsUseBody),
      (l10n.termsListingsTitle, l10n.termsListingsBody),
      (l10n.termsDataTitle, l10n.termsDataBody),
      (l10n.termsContactTitle, l10n.termsContactBody(CompanyInfo.email)),
    ];

    return InfoPage(
      title: l10n.termsTitle,
      children: <Widget>[
        Text(
          l10n.termsUpdated(updated),
          style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
        ),
        SizedBox(height: 16.h),
        for (final (title, body) in sections)
          InfoParagraph(title: title, body: body),
      ],
    );
  }
}
