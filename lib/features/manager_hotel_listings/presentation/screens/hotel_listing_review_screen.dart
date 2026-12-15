import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/hotel_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listing_review_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listing_review_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/hotel_listing_review_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/bloc/review_submit_status.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/widgets/admin_decision_section.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/presentation/widgets/hotel_review_sections.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/app_back_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/decision_action_bar.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/photo_gallery.dart';

/// Manager App "Hotel Listings – Hotel Review".
///
/// Pops with `true` once a decision is applied, so lists can refresh.
class HotelListingReviewScreen extends StatelessWidget {
  const HotelListingReviewScreen({
    required this.hotelId,
    this.initialDecision,
    super.key,
  });

  final String hotelId;
  final HotelDecision? initialDecision;

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocConsumer<HotelListingReviewBloc, HotelListingReviewState>(
      listenWhen: (previous, current) =>
          previous.submitStatus != current.submitStatus,
      listener: (context, state) {
        switch (state.submitStatus) {
          case ReviewSubmitStatus.success:
            _showMessage(context, l10n.decisionAppliedMessage);
            context.pop(true);
          case ReviewSubmitStatus.failure:
            _showMessage(context, state.errorMessage ?? l10n.errorTitle);
          case ReviewSubmitStatus.idle:
          case ReviewSubmitStatus.submitting:
            break;
        }
      },
      builder: (context, state) {
        final bloc = context.read<HotelListingReviewBloc>();
        final details = state.details;

        return Scaffold(
          backgroundColor: AppColors.white,
          appBar: AppBar(
            leading: const AppBackButton(),
            titleSpacing: 0,
            title: Text(
              details?.name ?? l10n.moduleHotelListings,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          bottomNavigationBar: details == null
              ? null
              : DecisionActionBar(
                  confirmLabel: l10n.applyDecisionButton,
                  isBusy: state.isSubmitting,
                  onConfirm: state.selected == null
                      ? null
                      : () => bloc.add(const HotelDecisionSubmitted()),
                ),
          body: switch (state.status) {
            HotelReviewLoadStatus.failure when details == null => ErrorView(
                message: state.errorMessage ?? l10n.errorTitle,
                onRetry: () => bloc.add(
                  LoadHotelListingReview(
                    hotelId,
                    initialDecision: initialDecision,
                  ),
                ),
              ),
            _ when details == null => const LoadingView(),
            _ => ListView(
                padding: EdgeInsetsDirectional.fromSTEB(16.w, 8.h, 16.w, 24.h),
                children: <Widget>[
                  HotelReviewHeader(details: details),
                  SizedBox(height: 16.h),
                  PhotoGallery(images: details.images),
                  SizedBox(height: 16.h),
                  HotelDescriptionSection(description: details.description),
                  SizedBox(height: 16.h),
                  HotelLocationSection(details: details),
                  SizedBox(height: 16.h),
                  HotelRoomsSection(details: details),
                  SizedBox(height: 16.h),
                  HotelFacilitiesSection(details: details),
                  SizedBox(height: 16.h),
                  HotelOwnerSection(details: details),
                  SizedBox(height: 16.h),
                  AdminDecisionSection<HotelDecision>(
                    options: <DecisionOption<HotelDecision>>[
                      DecisionOption<HotelDecision>(
                        value: HotelDecision.approvePublish,
                        label: l10n.decisionApprovePublish,
                        description: l10n.decisionApprovePublishHint,
                      ),
                      DecisionOption<HotelDecision>(
                        value: HotelDecision.putUnderReview,
                        label: l10n.decisionPutUnderReview,
                        description: l10n.decisionPutUnderReviewHint,
                      ),
                      DecisionOption<HotelDecision>(
                        value: HotelDecision.reject,
                        label: l10n.decisionRejectListing,
                        description: l10n.decisionRejectListingHint,
                      ),
                    ],
                    selected: state.selected,
                    notesLabel: l10n.adminCommentsOptionalLabel,
                    initialNotes: details.adminNotes,
                    onSelected: (decision) =>
                        bloc.add(HotelDecisionSelected(decision)),
                    onNotesChanged: (notes) =>
                        bloc.add(HotelNotesChanged(notes)),
                  ),
                ],
              ),
          },
        );
      },
    );
  }
}
