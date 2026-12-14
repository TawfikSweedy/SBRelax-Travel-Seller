import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/car_rental_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/hotel_booking_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/seller_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/widgets/request_labels.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_buttons.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

/// A booking / rental request in the list.
class RequestCard extends StatelessWidget {
  const RequestCard({
    required this.request,
    required this.onOpen,
    required this.onAccept,
    required this.onReject,
    super.key,
    this.isBusy = false,
  });

  final SellerRequest request;
  final VoidCallback onOpen;
  final VoidCallback onAccept;
  final VoidCallback onReject;
  final bool isBusy;

  /// New and under-review requests are answered right from the list.
  bool get _canAnswerHere =>
      request.status == RequestStatus.pending ||
      request.status == RequestStatus.underReview;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final radius = BorderRadius.circular(12.r);

    return Material(
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        onTap: onOpen,
        borderRadius: radius,
        child: Padding(
          padding: EdgeInsetsDirectional.all(14.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              RequestHeader(request: request),
              SizedBox(height: 12.h),
              _Summary(request: request),
              SizedBox(height: 12.h),
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          l10n.totalLabel,
                          style: TextStyle(
                            fontSize: 11.sp,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        Text(
                          formatMoney(request.totalUsd),
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w700,
                            height: 1.2,
                            color: AppColors.submitted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isBusy)
                    SizedBox(
                      width: 24.w,
                      height: 24.w,
                      child: const CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.primary,
                      ),
                    )
                  else if (_canAnswerHere) ...<Widget>[
                    RequestActionButton.reject(
                      label: l10n.rejectButton,
                      onPressed: onReject,
                    ),
                    SizedBox(width: 8.w),
                    RequestActionButton.accept(
                      label: l10n.acceptButton,
                      onPressed: onAccept,
                    ),
                  ] else
                    _ViewDetailsButton(
                      label: l10n.viewDetailsButton,
                      onPressed: onOpen,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Avatar, customer name, reference · time and the status badge.
class RequestHeader extends StatelessWidget {
  const RequestHeader({
    required this.request,
    super.key,
    this.large = false,
  });

  final SellerRequest request;

  /// The bigger variant at the top of the details page.
  final bool large;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ago = formatTimeAgo(l10n, request.receivedAt);
    final avatar = (large ? 48 : 40).w;

    return Row(
      children: <Widget>[
        Container(
          width: avatar,
          height: avatar,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: request.status.color.withValues(alpha: 0.15),
            shape: BoxShape.circle,
          ),
          child: Text(
            request.customer.initials,
            style: TextStyle(
              fontSize: (large ? 18.24 : 15.2).sp,
              fontWeight: FontWeight.w700,
              color: request.status.color,
            ),
          ),
        ),
        SizedBox(width: (large ? 12 : 10).w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                request.customer.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: (large ? 16 : 15).sp,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                '${request.reference} · '
                '${large ? l10n.receivedAgo(ago) : ago}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: (large ? 12 : 11).sp,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 8.w),
        RequestStatusBadge(status: request.status),
      ],
    );
  }
}

class RequestStatusBadge extends StatelessWidget {
  const RequestStatusBadge({required this.status, super.key});

  final RequestStatus status;

  @override
  Widget build(BuildContext context) {
    final color = status.color;
    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: status.lightColor,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: 6.w,
            height: 6.w,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          SizedBox(width: 4.w),
          Text(
            status.badge(context.l10n),
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
              height: 1.2,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

/// Listing, dates and guests / hand-over on a grey box.
class _Summary extends StatelessWidget {
  const _Summary({required this.request});

  final SellerRequest request;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final request = this.request;
    final isHotel = request is HotelBookingRequest;
    final String detail;
    final String extra;
    final String extraIcon;
    switch (request) {
      case HotelBookingRequest():
        detail = request.roomType;
        extra = <String>[
          l10n.adultsCount(request.adults),
          if (request.children > 0) l10n.childrenCount(request.children),
        ].join(' · ');
        extraIcon = AssetPaths.reqUsers14;
      case CarRentalRequest():
        detail = request.category;
        extra = request.handover.label(l10n);
        extraIcon = AssetPaths.reqPin14;
      default:
        detail = '';
        extra = '';
        extraIcon = AssetPaths.reqInfo14;
    }
    final small = TextStyle(fontSize: 12.sp, color: AppColors.textDark);

    return Container(
      padding: EdgeInsetsDirectional.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.statTile,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              SvgIcon(
                isHotel ? AssetPaths.reqHotel14 : AssetPaths.reqCar14,
                size: 14,
              ),
              SizedBox(width: 6.w),
              Flexible(
                child: Text.rich(
                  TextSpan(
                    children: <InlineSpan>[
                      TextSpan(
                        text: request.listingName,
                        style: TextStyle(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.secondary,
                        ),
                      ),
                      if (detail.isNotEmpty)
                        TextSpan(
                          text: ' · $detail',
                          style: small.copyWith(color: AppColors.textSecondary),
                        ),
                    ],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Row(
            children: <Widget>[
              const SvgIcon(AssetPaths.reqCal14, size: 14),
              SizedBox(width: 6.w),
              Expanded(
                child: Text(
                  '${formatDateRange(context, request)} · '
                  '${formatDuration(l10n, request)}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: small,
                ),
              ),
              SizedBox(width: 8.w),
              SvgIcon(extraIcon, size: 14),
              SizedBox(width: 4.w),
              Text(extra, style: small),
            ],
          ),
        ],
      ),
    );
  }
}

/// Small red-outlined Reject / teal Accept button.
class RequestActionButton extends StatelessWidget {
  const RequestActionButton.accept({
    required this.label,
    required this.onPressed,
    super.key,
    this.height = 34,
  }) : isAccept = true;

  const RequestActionButton.reject({
    required this.label,
    required this.onPressed,
    super.key,
    this.height = 34,
  }) : isAccept = false;

  final String label;
  final VoidCallback? onPressed;
  final bool isAccept;
  final double height;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8.r),
    );
    final padding = EdgeInsetsDirectional.symmetric(horizontal: 16.w);
    // The big buttons on the details page use the 18px icons.
    final isLarge = height > 34;
    // Per design: Accept is semibold, Reject regular.
    final textStyle = TextStyle(
      fontSize: (isLarge ? 16 : 14).sp,
      fontWeight: isAccept ? FontWeight.w600 : FontWeight.w400,
    );
    final icon = SvgIcon(
      isAccept
          ? (isLarge ? AssetPaths.reqCheck18 : AssetPaths.reqCheck14)
          : (isLarge ? AssetPaths.reqX18 : AssetPaths.reqX14),
      size: isLarge ? 18 : 14,
      color: isAccept ? AppColors.white : AppColors.error,
    );

    return SizedBox(
      height: height.h,
      child: isAccept
          ? ElevatedButton.icon(
              onPressed: onPressed,
              icon: icon,
              label: Text(label, style: textStyle),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
                elevation: 0,
                padding: padding,
                minimumSize: Size(0, height.h),
                shape: shape,
              ),
            )
          : OutlinedButton.icon(
              onPressed: onPressed,
              icon: icon,
              label: Text(label, style: textStyle),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.error,
                side: const BorderSide(color: AppColors.error),
                padding: padding,
                minimumSize: Size(0, height.h),
                shape: shape,
              ),
            ),
    );
  }
}

class _ViewDetailsButton extends StatelessWidget {
  const _ViewDetailsButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 34.h,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.secondary,
          side: const BorderSide(color: AppColors.secondary),
          padding: EdgeInsetsDirectional.symmetric(horizontal: 14.w),
          minimumSize: Size(0, 34.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              label,
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w400),
            ),
            SizedBox(width: 8.w),
            const DirectionalIcon(
              child: SvgIcon(AssetPaths.reqRight14, size: 14),
            ),
          ],
        ),
      ),
    );
  }
}
