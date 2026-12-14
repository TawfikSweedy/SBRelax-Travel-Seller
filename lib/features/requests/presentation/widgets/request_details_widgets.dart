import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/car_rental_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/hotel_booking_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/seller_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/widgets/request_labels.dart';
import 'package:sb_relax_and_travel_seller/shared/utils/external_links.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_image.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

/// White bordered card with an icon + title on top; children are 12 apart.
class DetailsCard extends StatelessWidget {
  const DetailsCard({
    required this.icon,
    required this.title,
    required this.children,
    super.key,
  });

  /// 16px design icon (keeps its own colour).
  final String icon;
  final String title;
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
          Row(
            children: <Widget>[
              SvgIcon(icon),
              SizedBox(width: 8.w),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w600,
                    height: 1.2,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
          for (final child in children) ...<Widget>[
            SizedBox(height: 12.h),
            child,
          ],
        ],
      ),
    );
  }
}

/// Icon + label on the start, value on the end.
class InfoRow extends StatelessWidget {
  const InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    super.key,
    this.valueStyle,
  });

  /// 14px design icon.
  final String icon;
  final String label;
  final String value;
  final TextStyle? valueStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: EdgeInsetsDirectional.only(top: 1.h),
          child: SvgIcon(icon, size: 14),
        ),
        SizedBox(width: 6.w),
        Text(
          label,
          style: TextStyle(
            fontSize: 13.sp,
            height: 1.2,
            color: AppColors.textSecondary,
          ),
        ),
        SizedBox(width: 8.w),
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: valueStyle ??
                TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  height: 1.2,
                  color: AppColors.textPrimary,
                ),
          ),
        ),
      ],
    );
  }
}

class DetailsDivider extends StatelessWidget {
  const DetailsDivider({super.key});

  @override
  Widget build(BuildContext context) =>
      Container(height: 1, color: AppColors.border);
}

/// Photo, name, location and a detail line of the hotel / car.
class ListingSummaryRow extends StatelessWidget {
  const ListingSummaryRow({required this.request, super.key});

  final SellerRequest request;

  @override
  Widget build(BuildContext context) {
    final request = this.request;
    final detail = switch (request) {
      HotelBookingRequest() => request.roomType,
      CarRentalRequest() => request.specsSummary,
      _ => '',
    };
    final image = request.listingImage;

    return Row(
      children: <Widget>[
        ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: SizedBox(
            width: 72.w,
            height: 64.w,
            child: image == null
                ? const ColoredBox(color: AppColors.imagePlaceholder)
                : ListingImage(path: image, isLocalAsset: false),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                request.listingName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.secondary,
                ),
              ),
              SizedBox(height: 4.h),
              Row(
                children: <Widget>[
                  const SvgIcon(AssetPaths.reqPin12, size: 12),
                  SizedBox(width: 4.w),
                  Expanded(
                    child: Text(
                      request.listingLocation,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 4.h),
              Text(
                detail,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 12.sp, color: AppColors.textDark),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Call / WhatsApp / Email buttons for the customer.
class ContactButtons extends StatelessWidget {
  const ContactButtons({required this.customer, super.key});

  final RequestCustomer customer;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final digits = customer.phone.replaceAll(RegExp('[^0-9+]'), '');
    final buttons = <Widget>[
      if (digits.isNotEmpty) ...<Widget>[
        _ContactButton(
          icon: AssetPaths.reqPhone14,
          label: l10n.callButton,
          onTap: () => openExternal(context, phoneUri(digits)),
        ),
        _ContactButton(
          icon: AssetPaths.reqMsg14,
          label: l10n.whatsappButton,
          onTap: () => openExternal(context, whatsAppUri(digits)),
        ),
      ],
      if (customer.email.isNotEmpty)
        _ContactButton(
          icon: AssetPaths.reqMail14,
          label: l10n.emailButton,
          onTap: () => openExternal(context, emailUri(customer.email)),
        ),
    ];

    return Row(
      children: <Widget>[
        for (var i = 0; i < buttons.length; i++) ...<Widget>[
          if (i > 0) SizedBox(width: 8.w),
          Expanded(child: buttons[i]),
        ],
      ],
    );
  }
}

class _ContactButton extends StatelessWidget {
  const _ContactButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final String icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36.h,
      child: TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          backgroundColor: AppColors.primaryLight,
          foregroundColor: AppColors.primary,
          minimumSize: Size(0, 36.h),
          padding: EdgeInsetsDirectional.symmetric(horizontal: 8.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            SvgIcon(icon, size: 14, color: AppColors.primary),
            SizedBox(width: 8.w),
            Flexible(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A row in Customer Documents: open it, and whether it's verified.
class DocumentRow extends StatelessWidget {
  const DocumentRow({required this.document, super.key});

  final CustomerDocument document;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final meta = <String>[
      if (document.format.isNotEmpty) document.format,
      if (document.sizeBytes > 0) formatFileSize(document.sizeBytes),
    ].join(' · ');
    final uri = Uri.tryParse(document.url);

    return Row(
      children: <Widget>[
        Container(
          width: 36.w,
          height: 36.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.documentTile,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: const SvgIcon(AssetPaths.reqDoc18, size: 18),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                document.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              if (meta.isNotEmpty)
                Text(
                  meta,
                  style: TextStyle(
                    fontSize: 11.sp,
                    color: AppColors.textSecondary,
                  ),
                ),
            ],
          ),
        ),
        InkWell(
          onTap: uri == null ? null : () => openExternal(context, uri),
          customBorder: const CircleBorder(),
          child: Padding(
            padding: EdgeInsetsDirectional.all(4.w),
            child: const SvgIcon(AssetPaths.reqEye18, size: 18),
          ),
        ),
        SizedBox(width: 8.w),
        Tooltip(
          message: document.isVerified
              ? l10n.documentVerified
              : l10n.documentNotVerified,
          child: SvgIcon(
            AssetPaths.reqCheckc18,
            size: 18,
            color: document.isVerified ? null : AppColors.otpPlaceholder,
          ),
        ),
      ],
    );
  }
}

/// Received → contacted → confirmed → completed, or the step it stopped at.
class StatusTimeline extends StatelessWidget {
  const StatusTimeline({required this.request, super.key});

  final HotelBookingRequest request;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final r = request;
    final status = r.status;
    String when(DateTime? time) => time == null
        ? '—'
        : '${formatShortDate(context, time)} · '
            '${MaterialLocalizations.of(context).formatTimeOfDay(
            TimeOfDay.fromDateTime(time),
          )}';

    final reachedContact = status != RequestStatus.pending;
    final steps = <_Step>[
      _Step(l10n.timelineReceived, when(r.receivedAt), done: true),
      _Step(
        l10n.timelineContacted,
        r.contactedAt != null ? when(r.contactedAt) : '—',
        done: r.contactedAt != null ||
            status == RequestStatus.confirmed ||
            status == RequestStatus.completed,
      ),
      if (status == RequestStatus.rejected)
        _Step(
          l10n.timelineRejected,
          when(r.respondedAt),
          done: true,
          isEnd: true,
        )
      else if (status == RequestStatus.cancelled)
        _Step(
          l10n.timelineCancelled,
          when(r.respondedAt),
          done: true,
          isEnd: true,
        )
      else ...<_Step>[
        _Step(
          l10n.timelineConfirmed,
          when(r.respondedAt),
          done: status == RequestStatus.confirmed ||
              status == RequestStatus.completed,
        ),
        _Step(
          l10n.timelineCompleted,
          when(r.completedAt),
          done: status == RequestStatus.completed,
        ),
      ],
    ];
    // The first step not done yet is the one being waited on.
    final next = steps.indexWhere((s) => !s.done);
    if (!reachedContact && next < 0) return const SizedBox.shrink();

    return Column(
      children: <Widget>[
        for (var i = 0; i < steps.length; i++)
          _TimelineRow(
            step: steps[i],
            subtitle: i == next ? l10n.timelinePending : steps[i].time,
            isLast: i == steps.length - 1,
          ),
      ],
    );
  }
}

class _Step {
  const _Step(this.title, this.time, {required this.done, this.isEnd = false});

  final String title;
  final String time;
  final bool done;

  /// Rejected / cancelled: drawn in red.
  final bool isEnd;
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({
    required this.step,
    required this.subtitle,
    required this.isLast,
  });

  final _Step step;
  final String subtitle;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final color = step.isEnd ? AppColors.error : AppColors.primary;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Column(
            children: <Widget>[
              Container(
                width: 18.w,
                height: 18.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: step.done ? color : AppColors.white,
                  border: step.done
                      ? null
                      : Border.all(color: AppColors.otpPlaceholder),
                ),
                child: step.done
                    ? SvgIcon(
                        step.isEnd ? AssetPaths.reqX14 : AssetPaths.reqCheck11,
                        size: 11,
                        color: AppColors.white,
                      )
                    : null,
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    constraints: BoxConstraints(minHeight: 22.h),
                    color: AppColors.border,
                  ),
                ),
            ],
          ),
          SizedBox(width: 10.w),
          Expanded(
            child: Padding(
              padding: EdgeInsetsDirectional.only(bottom: isLast ? 0 : 9.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    step.title,
                    style: TextStyle(
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w600,
                      height: 1.2,
                      color: step.done
                          ? AppColors.textPrimary
                          : AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 11.sp,
                      height: 1.2,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
