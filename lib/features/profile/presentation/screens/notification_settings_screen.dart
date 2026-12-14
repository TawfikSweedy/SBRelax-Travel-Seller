import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/notification_preferences.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/notification_settings_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/notification_settings_event.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/widgets/info_page.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/widgets/settings_list.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

class NotificationSettingsScreen extends StatelessWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final topics = <(NotificationTopic, String, String, String)>[
      (
        NotificationTopic.bookingRequests,
        AssetPaths.moreHotel23,
        l10n.notifyBookingRequests,
        l10n.notifyBookingRequestsHint,
      ),
      (
        NotificationTopic.rentalRequests,
        AssetPaths.moreCar23,
        l10n.notifyRentalRequests,
        l10n.notifyRentalRequestsHint,
      ),
      (
        NotificationTopic.listingReviews,
        AssetPaths.moreDoc23,
        l10n.notifyListingReviews,
        l10n.notifyListingReviewsHint,
      ),
      (
        NotificationTopic.news,
        AssetPaths.moreBell23,
        l10n.notifyNews,
        l10n.notifyNewsHint,
      ),
    ];

    return BlocBuilder<NotificationSettingsBloc, NotificationPreferences>(
      builder: (context, prefs) {
        return InfoPage(
          title: l10n.notificationsTitle,
          children: <Widget>[
            Text(
              l10n.notificationsSubtitle,
              style: TextStyle(
                fontSize: 14.sp,
                height: 1.4,
                color: AppColors.textSecondary,
              ),
            ),
            SizedBox(height: 16.h),
            SettingsCard(
              padding: EdgeInsetsDirectional.symmetric(vertical: 4.h),
              child: Column(
                children: <Widget>[
                  for (var i = 0; i < topics.length; i++) ...<Widget>[
                    if (i > 0)
                      Divider(
                        height: 1,
                        thickness: 1,
                        indent: 12.w,
                        endIndent: 12.w,
                        color: AppColors.cardBorderLight,
                      ),
                    _TopicTile(
                      icon: topics[i].$2,
                      title: topics[i].$3,
                      subtitle: topics[i].$4,
                      value: prefs.isEnabled(topics[i].$1),
                      onChanged: (enabled) =>
                          context.read<NotificationSettingsBloc>().add(
                                NotificationTopicToggled(
                                  topics[i].$1,
                                  enabled: enabled,
                                ),
                              ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _TopicTile extends StatelessWidget {
  const _TopicTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final String icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(!value),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(12.w, 10.h, 8.w, 10.h),
        child: Row(
          children: <Widget>[
            SvgIcon(icon, size: 23, color: AppColors.secondary),
            SizedBox(width: 10.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w400,
                      color: AppColors.textDark,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
            Switch.adaptive(
              value: value,
              onChanged: onChanged,
              activeTrackColor: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
}
