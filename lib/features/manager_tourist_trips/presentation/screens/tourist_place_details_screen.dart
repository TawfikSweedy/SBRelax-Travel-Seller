import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_place_details_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_place_details_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_place_details_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/tourist_place_details_sections.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/trip_close_bar.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/app_back_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';

/// Manager App "Tourist Trips – View Details" of one place.
class TouristPlaceDetailsScreen extends StatelessWidget {
  const TouristPlaceDetailsScreen({required this.placeId, super.key});

  final String placeId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<TouristPlaceDetailsBloc, TouristPlaceDetailsState>(
      builder: (context, state) {
        final details = state.details;

        return Scaffold(
          backgroundColor: AppColors.white,
          appBar: AppBar(
            leading: const AppBackButton(),
            title: Text(
              details?.place.name ?? l10n.moduleTouristTrips,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          bottomNavigationBar: const TripCloseBar(),
          body: details == null
              ? state.status == TouristPlaceDetailsStatus.failure
                  ? ErrorView(
                      message: state.errorMessage ?? l10n.errorTitle,
                      onRetry: () => context
                          .read<TouristPlaceDetailsBloc>()
                          .add(LoadTouristPlaceDetails(placeId)),
                    )
                  : const LoadingView()
              : ListView(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(16.w, 8.h, 16.w, 24.h),
                  children: <Widget>[
                    PlaceHeroSection(details: details),
                    SizedBox(height: 16.h),
                    PlaceInfoGrid(details: details),
                    SizedBox(height: 16.h),
                    PlaceInfoSections(details: details),
                  ],
                ),
        );
      },
    );
  }
}
