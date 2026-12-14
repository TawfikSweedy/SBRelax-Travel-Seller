import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/car_rental_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/hotel_booking_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/seller_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/bloc/requests_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/bloc/requests_state.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/widgets/request_actions.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/widgets/request_card.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/widgets/request_details_widgets.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/widgets/request_labels.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/widgets/requests_feedback_listener.dart';
import 'package:sb_relax_and_travel_seller/l10n/app_localizations.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/wizard_frame.dart';

/// Booking Details (hotel) / Request Details (car).
class RequestDetailsScreen extends StatelessWidget {
  const RequestDetailsScreen({
    required this.kind,
    required this.requestId,
    super.key,
  });

  final RequestKind kind;
  final String requestId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<RequestsBloc, RequestsState>(
      builder: (context, state) {
        final request = state.byId(kind, requestId);
        return Scaffold(
          backgroundColor: AppColors.white,
          appBar: WizardAppBar(
            title: kind == RequestKind.hotel
                ? l10n.bookingDetailsTitle
                : l10n.requestDetailsTitle,
            onBack: () => Navigator.of(context).maybePop(),
          ),
          body: RequestsFeedbackListener(
            child: request == null
                ? const SizedBox.shrink()
                : _Body(request: request),
          ),
          bottomNavigationBar: request == null || !request.status.isOpen
              ? null
              : _ActionBar(request: request, isBusy: state.isBusy(request)),
        );
      },
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.request});

  final SellerRequest request;

  @override
  Widget build(BuildContext context) {
    final gap = SizedBox(height: 16.h);
    final request = this.request;

    return ListView(
      padding: EdgeInsetsDirectional.fromSTEB(16.w, 8.h, 16.w, 24.h),
      children: <Widget>[
        Container(
          padding: EdgeInsetsDirectional.all(14.w),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: AppColors.border),
          ),
          child: RequestHeader(request: request, large: true),
        ),
        gap,
        ContactButtons(customer: request.customer),
        gap,
        ...switch (request) {
          HotelBookingRequest() => _hotelSections(context, request),
          CarRentalRequest() => _carSections(context, request),
          _ => const <Widget>[],
        }
            .expand((section) => <Widget>[section, gap]),
      ],
    );
  }

  List<Widget> _hotelSections(BuildContext context, HotelBookingRequest r) {
    final l10n = context.l10n;
    final customer = r.customer;
    return <Widget>[
      DetailsCard(
        icon: AssetPaths.reqHotel16,
        title: l10n.stayDetailsTitle,
        children: <Widget>[
          ListingSummaryRow(request: r),
          const DetailsDivider(),
          InfoRow(
            icon: AssetPaths.reqCal14,
            label: l10n.checkInLabel,
            value: formatLongDate(context, r.startDate),
          ),
          InfoRow(
            icon: AssetPaths.reqCal14,
            label: l10n.checkOutLabel,
            value: formatLongDate(context, r.endDate),
          ),
          InfoRow(
            icon: AssetPaths.reqClock14,
            label: l10n.durationLabel,
            value: l10n.nightsCount(r.duration),
          ),
          InfoRow(
            icon: AssetPaths.reqUsers14,
            label: l10n.guestsLabel,
            value: <String>[
              l10n.adultsCount(r.adults),
              if (r.children > 0) l10n.childrenCount(r.children),
            ].join(' · '),
          ),
          InfoRow(
            icon: AssetPaths.reqBed14,
            label: l10n.roomsLabel,
            value: '${r.roomsCount} × ${r.roomType}',
          ),
        ],
      ),
      DetailsCard(
        icon: AssetPaths.reqUser16,
        title: l10n.guestInfoTitle,
        children: <Widget>[
          ..._contactRows(l10n, customer),
          if (customer.nationality case final nationality?)
            InfoRow(
              icon: AssetPaths.reqGlobe14,
              label: l10n.nationalityLabel,
              value: nationality,
            ),
        ],
      ),
      if (r.specialRequests.trim().isNotEmpty)
        DetailsCard(
          icon: AssetPaths.reqMsg16,
          title: l10n.specialRequestsTitle,
          children: <Widget>[
            Text(
              r.specialRequests,
              style: TextStyle(
                fontSize: 13.sp,
                height: 1.4,
                color: AppColors.textDark,
              ),
            ),
          ],
        ),
      DetailsCard(
        icon: AssetPaths.reqDollar16,
        title: l10n.priceSummaryTitle,
        children: <Widget>[
          InfoRow(
            icon: AssetPaths.reqBed14,
            label: '${formatMoney(r.pricePerNightUsd)} × '
                '${l10n.nightsCount(r.duration)}',
            value: formatMoney(r.pricePerNightUsd * r.duration * r.roomsCount),
          ),
          InfoRow(
            icon: AssetPaths.reqInfo14,
            label: l10n.taxesFeesLabel,
            value: r.taxesIncluded ? l10n.includedLabel : l10n.notIncludedLabel,
          ),
          const DetailsDivider(),
          _TotalRow(total: r.totalUsd),
        ],
      ),
      DetailsCard(
        icon: AssetPaths.reqClock16,
        title: l10n.statusTimelineTitle,
        children: <Widget>[StatusTimeline(request: r)],
      ),
    ];
  }

  List<Widget> _carSections(BuildContext context, CarRentalRequest r) {
    final l10n = context.l10n;
    final customer = r.customer;
    final deposit = r.depositUsd;
    return <Widget>[
      DetailsCard(
        icon: AssetPaths.reqCar16,
        title: l10n.rentalDetailsTitle,
        children: <Widget>[
          ListingSummaryRow(request: r),
          const DetailsDivider(),
          InfoRow(
            icon: AssetPaths.reqCal14,
            label: l10n.pickupLabel,
            value: formatDateTime(context, r.startDate),
          ),
          InfoRow(
            icon: AssetPaths.reqCal14,
            label: l10n.dropoffLabel,
            value: formatDateTime(context, r.endDate),
          ),
          InfoRow(
            icon: AssetPaths.reqClock14,
            label: l10n.durationLabel,
            value: l10n.daysCount(r.duration),
          ),
          InfoRow(
            icon: AssetPaths.reqPin14,
            label: l10n.pickupLocationLabel,
            value: r.pickupLocation.isEmpty
                ? r.handover.label(l10n)
                : r.pickupLocation,
          ),
          InfoRow(
            icon: AssetPaths.reqUser14,
            label: l10n.withDriverLabel,
            value: r.withDriver ? l10n.yesLabel : l10n.noLabel,
          ),
        ],
      ),
      if (r.documents.isNotEmpty)
        DetailsCard(
          icon: AssetPaths.reqShield16,
          title: l10n.customerDocumentsTitle,
          children: <Widget>[
            for (final document in r.documents) DocumentRow(document: document),
          ],
        ),
      DetailsCard(
        icon: AssetPaths.reqUser16,
        title: l10n.customerInfoTitle,
        children: <Widget>[
          ..._contactRows(l10n, customer, withEmail: false),
          if (customer.age case final age?)
            InfoRow(
              icon: AssetPaths.reqInfo14,
              label: l10n.ageLabel,
              value: l10n.ageYears(age),
            ),
        ],
      ),
      DetailsCard(
        icon: AssetPaths.reqDollar16,
        title: l10n.priceSummaryTitle,
        children: <Widget>[
          InfoRow(
            icon: AssetPaths.reqCar14,
            label: '${formatMoney(r.pricePerDayUsd)} × '
                '${l10n.daysCount(r.duration)}',
            value: formatMoney(r.pricePerDayUsd * r.duration),
          ),
          if (deposit != null)
            InfoRow(
              icon: AssetPaths.reqShield14,
              label: l10n.securityDepositRowLabel,
              value: l10n.refundableAmount(formatMoney(deposit)),
            ),
          const DetailsDivider(),
          _TotalRow(total: r.totalUsd),
        ],
      ),
    ];
  }

  List<Widget> _contactRows(
    AppLocalizations l10n,
    RequestCustomer customer, {
    bool withEmail = true,
  }) =>
      <Widget>[
        InfoRow(
          icon: AssetPaths.reqUser14,
          label: l10n.fullNameRowLabel,
          value: customer.name,
        ),
        if (customer.phone.isNotEmpty)
          InfoRow(
            icon: AssetPaths.reqPhone14,
            label: l10n.phoneRowLabel,
            // Phone numbers read left to right in Arabic too.
            value: '‎${customer.phone}',
          ),
        if (withEmail && customer.email.isNotEmpty)
          InfoRow(
            icon: AssetPaths.reqMail14,
            label: l10n.emailRowLabel,
            value: customer.email,
          ),
      ];
}

class _TotalRow extends StatelessWidget {
  const _TotalRow({required this.total});

  final num total;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.zero,
      child: Row(
        children: <Widget>[
          Expanded(
            child: Text(
              context.l10n.totalLabel,
              style: TextStyle(
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          Text(
            formatMoney(total),
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.submitted,
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionBar extends StatelessWidget {
  const _ActionBar({required this.request, required this.isBusy});

  final SellerRequest request;
  final bool isBusy;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.actionBarBorder)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(16.w, 12.h, 16.w, 12.h),
          child: isBusy
              ? SizedBox(
                  height: 40.h,
                  child: const Center(
                    child: CircularProgressIndicator(color: AppColors.primary),
                  ),
                )
              : Row(
                  children: <Widget>[
                    Expanded(
                      child: RequestActionButton.reject(
                        label: l10n.rejectButton,
                        height: 40,
                        onPressed: () => rejectRequest(context, request),
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: RequestActionButton.accept(
                        label: l10n.acceptRequestButton,
                        height: 40,
                        onPressed: () => acceptRequest(context, request),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
