import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/app/app_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/entities/flight_booking_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/bloc/flight_bookings_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/bloc/flight_bookings_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/bloc/flight_bookings_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/widgets/flight_booking_card.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/widgets/flight_bookings_csv.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/widgets/flight_bookings_stats.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/presentation/widgets/target_country_pill.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/app_back_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/filter_sort_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/review_card_parts.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/selectable_pill_chip.dart';

/// Manager App "Flight Bookings – Bookings Log".
class FlightBookingsScreen extends StatelessWidget {
  const FlightBookingsScreen({super.key});

  void _openDetails(BuildContext context, FlightBookingEntity booking) {
    context.pushNamed(
      AppRouter.managerFlightBookingRouteName,
      extra: FlightBookingPassArgs(bookingId: booking.id),
    );
  }

  Future<void> _export(
    BuildContext context,
    List<FlightBookingEntity> bookings,
  ) async {
    if (bookings.isEmpty) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(context.l10n.nothingToExportMessage)),
        );
      return;
    }
    await shareFlightBookingsCsv(context, bookings);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        leading: const AppBackButton(),
        titleSpacing: 0,
        title: Text(
          l10n.moduleFlightBookings,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: BlocBuilder<FlightBookingsBloc, FlightBookingsState>(
        builder: (context, state) {
          final bloc = context.read<FlightBookingsBloc>();
          final overview = state.overview;
          if (overview == null) {
            return state.status == FlightBookingsLoadStatus.failure
                ? ErrorView(
                    message: state.errorMessage ?? l10n.errorTitle,
                    onRetry: () => bloc.add(const LoadFlightBookings()),
                  )
                : const LoadingView();
          }
          final visible = state.visibleBookings;
          final chips = <(FlightBookingStatus?, String)>[
            (null, l10n.filterAll),
            (FlightBookingStatus.confirmed, l10n.requestStatusConfirmed),
            (FlightBookingStatus.pending, l10n.pendingLabel),
            (FlightBookingStatus.cancelled, l10n.approvalCancelled),
            (FlightBookingStatus.expired, l10n.filterExpired),
          ];

          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () async => bloc.add(const RefreshFlightBookings()),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 12.h, 16.w, 24.h),
              children: <Widget>[
                const Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TargetCountryPill(),
                ),
                SizedBox(height: 16.h),
                FlightBookingsStats(overview: overview),
                SizedBox(height: 16.h),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        l10n.activeFlightBookingsLogTitle,
                        style: TextStyle(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                          height: 1.2,
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                    Builder(
                      builder: (buttonContext) => _OutlinedSmallButton(
                        label: l10n.exportCsvButton,
                        onTap: () => _export(buttonContext, visible),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: FilterSortButton(
                    // TODO(design): open the filter & sort sheet.
                    onTap: () {},
                  ),
                ),
                SizedBox(height: 16.h),
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: <Widget>[
                    for (final (status, label) in chips)
                      SelectablePillChip(
                        label: label,
                        isSelected: state.filter == status,
                        onTap: () =>
                            bloc.add(FlightBookingsFilterChanged(status)),
                      ),
                  ],
                ),
                if (visible.isEmpty)
                  const NothingToReviewText()
                else
                  for (final booking in visible) ...<Widget>[
                    SizedBox(height: 16.h),
                    FlightBookingCard(
                      booking: booking,
                      onViewDetails: () => _openDetails(context, booking),
                    ),
                  ],
              ],
            ),
          );
        },
      ),
    );
  }
}

/// Outlined navy button, 32px tall, e.g. "Export CSV".
class _OutlinedSmallButton extends StatelessWidget {
  const _OutlinedSmallButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 32.h,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.secondary,
          side: const BorderSide(color: AppColors.secondary),
          padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            color: AppColors.secondary,
            height: 1.2,
          ),
        ),
      ),
    );
  }
}
