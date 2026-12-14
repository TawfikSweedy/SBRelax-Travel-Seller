import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/constants/company_info.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/widgets/info_page.dart';
import 'package:sb_relax_and_travel_seller/shared/utils/external_links.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

/// Phone numbers, email, website, hours and offices.
class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final phones = <(String, String)>[
      (l10n.countryOman, CompanyInfo.omanPhone),
      (l10n.countryRwanda, CompanyInfo.rwandaPhone),
      (l10n.countryBurundi, CompanyInfo.burundiPhone),
    ];
    final offices = <(String, String, String, String)>[
      ('🇴🇲', l10n.omanOffice, l10n.omanOfficeAddress, CompanyInfo.omanPhone),
      (
        '🇷🇼',
        l10n.rwandaOffice,
        l10n.rwandaOfficeAddress,
        CompanyInfo.rwandaPhone,
      ),
      (
        '🇧🇮',
        l10n.burundiOffice,
        l10n.burundiOfficeAddress,
        CompanyInfo.burundiPhone,
      ),
    ];

    return InfoPage(
      title: l10n.supportTitle,
      children: <Widget>[
        Text(l10n.getInTouchTitle, style: _sectionTitleStyle),
        SizedBox(height: 4.h),
        Text(
          l10n.getInTouchSubtitle,
          style: TextStyle(fontSize: 16.sp, color: AppColors.textSecondary),
        ),
        SizedBox(height: 14.h),
        SupportInfoCard(
          children: <Widget>[
            _GroupTitle(icon: AssetPaths.reqPhone14, label: l10n.callUsLabel),
            for (final (country, phone) in phones)
              _LinkRow(
                label: country,
                value: phone,
                onTap: () => openExternal(context, phoneUri(phone)),
              ),
            const _CardDivider(),
            _GroupTitle(icon: AssetPaths.reqMail14, label: l10n.emailUsLabel),
            _LinkRow(
              value: CompanyInfo.email,
              onTap: () => openExternal(context, emailUri(CompanyInfo.email)),
            ),
            const _CardDivider(),
            _GroupTitle(icon: AssetPaths.reqGlobe14, label: l10n.websiteLabel),
            _LinkRow(
              value: CompanyInfo.website,
              onTap: () =>
                  openExternal(context, Uri.parse(CompanyInfo.website)),
            ),
            const _CardDivider(),
            _GroupTitle(
              icon: AssetPaths.reqClock14,
              label: l10n.workingHoursLabel,
            ),
            _PlainRow(l10n.workingHoursWeekdays),
            _PlainRow(l10n.workingHoursSunday),
          ],
        ),
        SizedBox(height: 16.h),
        Text(l10n.ourOfficesTitle, style: _sectionTitleStyle),
        for (final (flag, name, address, phone) in offices) ...<Widget>[
          SizedBox(height: 16.h),
          _OfficeCard(flag: flag, name: name, address: address, phone: phone),
        ],
      ],
    );
  }
}

TextStyle get _sectionTitleStyle => TextStyle(
      fontSize: 16.sp,
      fontWeight: FontWeight.w600,
      color: AppColors.textPrimary,
    );

TextStyle get _bodyStyle =>
    TextStyle(fontSize: 14.sp, color: AppColors.textPrimary);

/// Light card (#FBFDFF, radius 8) used by the support and contact pages.
class SupportInfoCard extends StatelessWidget {
  const SupportInfoCard({required this.children, super.key});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsetsDirectional.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.infoCard,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          for (var i = 0; i < children.length; i++) ...<Widget>[
            if (i > 0) SizedBox(height: 8.h),
            children[i],
          ],
        ],
      ),
    );
  }
}

class _GroupTitle extends StatelessWidget {
  const _GroupTitle({required this.icon, required this.label});

  final String icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        SvgIcon(icon, size: 15, color: AppColors.primary),
        SizedBox(width: 8.w),
        Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }
}

/// Optional label on the start side, tappable link value on the end side.
class _LinkRow extends StatelessWidget {
  const _LinkRow({required this.value, required this.onTap, this.label});

  final String? label;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final link = Directionality(
      textDirection: TextDirection.ltr,
      child: Text(value, style: _bodyStyle),
    );

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(6.r),
      child: Row(
        children: <Widget>[
          if (label != null) ...<Widget>[
            Expanded(child: Text(label!, style: _bodyStyle)),
            link,
          ] else
            Expanded(
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: link,
              ),
            ),
        ],
      ),
    );
  }
}

class _PlainRow extends StatelessWidget {
  const _PlainRow(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Text(text, style: _bodyStyle);
}

class _CardDivider extends StatelessWidget {
  const _CardDivider();

  @override
  Widget build(BuildContext context) {
    return const Divider(height: 1, thickness: 1, color: AppColors.border);
  }
}

class _OfficeCard extends StatelessWidget {
  const _OfficeCard({
    required this.flag,
    required this.name,
    required this.address,
    required this.phone,
  });

  final String flag;
  final String name;
  final String address;
  final String phone;

  @override
  Widget build(BuildContext context) {
    return SupportInfoCard(
      children: <Widget>[
        Row(
          children: <Widget>[
            Container(
              width: 30.w,
              height: 30.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: AppColors.segmentTrack,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.white, width: 2),
              ),
              child: Text(flag, style: TextStyle(fontSize: 16.sp)),
            ),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  Text(
                    address,
                    style: TextStyle(
                      fontSize: 15.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  InkWell(
                    onTap: () => openExternal(context, phoneUri(phone)),
                    child: Directionality(
                      textDirection: TextDirection.ltr,
                      child: Text(
                        phone,
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}
