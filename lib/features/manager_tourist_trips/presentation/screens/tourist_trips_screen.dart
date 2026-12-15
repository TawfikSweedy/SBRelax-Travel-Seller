import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/app/app_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/presentation/widgets/target_country_pill.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tour_inquiry_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tourist_place_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_trips_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_trips_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_trips_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/tour_inquiries_tab.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/tourist_places_tab.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/tourist_trips_tabs.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/app_back_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/confirm_remove_dialog.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';

/// Manager App "Tourist Trips": the places directory and tour inquiries.
class TouristTripsScreen extends StatelessWidget {
  const TouristTripsScreen({super.key});

  Future<void> _deletePlace(
    BuildContext context,
    TouristPlaceEntity place,
  ) async {
    final bloc = context.read<TouristTripsBloc>();
    final l10n = context.l10n;
    final confirmed = await showConfirmRemoveDialog(
      context,
      title: l10n.deletePlaceTitle,
      message: l10n.deletePlaceMessage(place.name),
    );
    if (confirmed) bloc.add(PlaceDeleteRequested(place.id));
  }

  Future<void> _deleteInquiry(
    BuildContext context,
    TourInquiryEntity inquiry,
  ) async {
    final bloc = context.read<TouristTripsBloc>();
    final l10n = context.l10n;
    final confirmed = await showConfirmRemoveDialog(
      context,
      title: l10n.deleteInquiryTitle,
      message: l10n.deleteInquiryMessage('#${inquiry.reference}'),
    );
    if (confirmed) bloc.add(InquiryDeleteRequested(inquiry.id));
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
          l10n.moduleTouristTrips,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: BlocConsumer<TouristTripsBloc, TouristTripsState>(
        listenWhen: (previous, current) =>
            current.actionError != null &&
            previous.actionError != current.actionError,
        listener: (context, state) => ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(state.actionError!))),
        builder: (context, state) {
          final bloc = context.read<TouristTripsBloc>();
          final places = state.places;
          final inquiries = state.inquiries;
          if (places == null || inquiries == null) {
            return state.status == TouristTripsLoadStatus.failure
                ? ErrorView(
                    message: state.errorMessage ?? l10n.errorTitle,
                    onRetry: () => bloc.add(const LoadTouristTrips()),
                  )
                : const LoadingView();
          }

          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () async => bloc.add(const RefreshTouristTrips()),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 12.h, 16.w, 24.h),
              children: <Widget>[
                const TargetCountryPill(),
                SizedBox(height: 16.h),
                TouristTripsTabs(
                  selected: state.tab,
                  placesCount: places.places.length,
                  inquiriesCount: inquiries.length,
                  onChanged: (tab) => bloc.add(TouristTripsTabChanged(tab)),
                ),
                SizedBox(height: 16.h),
                switch (state.tab) {
                  TouristTripsTab.places => TouristPlacesTabBody(
                      state: state,
                      onCountryChanged: (country) =>
                          bloc.add(PlaceCountryChanged(country)),
                      onCategoryChanged: (category) =>
                          bloc.add(PlaceCategoryChanged(category)),
                      onFilterChanged: (filter) =>
                          bloc.add(PlaceFilterChanged(filter)),
                      onActiveChanged: (place, isActive) => bloc.add(
                        PlaceActiveToggled(place.id, isActive: isActive),
                      ),
                      onView: (place) => context.pushNamed(
                        AppRouter.managerTouristPlaceRouteName,
                        extra: TouristPlacePassArgs(placeId: place.id),
                      ),
                      onDelete: (place) => _deletePlace(context, place),
                    ),
                  TouristTripsTab.inquiries => TourInquiriesTabBody(
                      state: state,
                      onFilterChanged: (status) =>
                          bloc.add(InquiryFilterChanged(status)),
                      onStatusChanged: (inquiry, status) => bloc.add(
                        InquiryStatusChangeRequested(inquiry.id, status),
                      ),
                      onViewDetails: (inquiry) => context.pushNamed(
                        AppRouter.managerTourInquiryRouteName,
                        extra: TourInquiryPassArgs(inquiryId: inquiry.id),
                      ),
                      onDelete: (inquiry) => _deleteInquiry(context, inquiry),
                    ),
                },
              ],
            ),
          );
        },
      ),
    );
  }
}
