import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/bloc/flight_booking_details_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/bloc/flight_booking_details_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/bloc/flight_booking_details_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/presentation/widgets/flight_details_sections.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/app_back_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';

/// Manager App "Flight Bookings – Journey & Passenger Details".
class FlightBookingDetailsScreen extends StatelessWidget {
  const FlightBookingDetailsScreen({required this.bookingId, super.key});

  final String bookingId;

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
      bottomNavigationBar: const _CloseBar(),
      body: BlocBuilder<FlightBookingDetailsBloc, FlightBookingDetailsState>(
        builder: (context, state) {
          final details = state.details;
          if (details == null) {
            return state.status == FlightDetailsLoadStatus.failure
                ? ErrorView(
                    message: state.errorMessage ?? l10n.errorTitle,
                    onRetry: () => context
                        .read<FlightBookingDetailsBloc>()
                        .add(LoadFlightBookingDetails(bookingId)),
                  )
                : const LoadingView();
          }

          return ListView(
            padding: EdgeInsetsDirectional.fromSTEB(16.w, 8.h, 16.w, 24.h),
            children: <Widget>[
              FlightAirlineHeader(details: details),
              SizedBox(height: 16.h),
              FlightJourneySection(details: details),
              SizedBox(height: 16.h),
              FlightPoliciesSection(details: details),
              SizedBox(height: 16.h),
              if (details.passengers.isNotEmpty) ...<Widget>[
                FlightPassengersSection(passengers: details.passengers),
                SizedBox(height: 16.h),
              ],
              FlightFareSection(details: details),
            ],
          );
        },
      ),
    );
  }
}

/// Pinned outlined "Close Window" button.
class _CloseBar extends StatelessWidget {
  const _CloseBar();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.actionBarBorder)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(16.w, 12.h, 16.w, 12.h),
          child: OutlinedButton(
            onPressed: () => context.pop(),
            style: OutlinedButton.styleFrom(
              minimumSize: Size.fromHeight(40.h),
              foregroundColor: AppColors.secondary,
              side: const BorderSide(color: AppColors.secondary),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ),
            ),
            child: Text(
              context.l10n.closeWindowButton,
              style: TextStyle(fontSize: 16.sp, color: AppColors.secondary),
            ),
          ),
        ),
      ),
    );
  }
}
