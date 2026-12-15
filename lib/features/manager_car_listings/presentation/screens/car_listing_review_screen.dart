import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/bloc/car_listing_review_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/bloc/car_listing_review_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/bloc/car_listing_review_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/widgets/car_decision_section.dart';
import 'package:sb_relax_and_travel_seller/features/manager_car_listings/presentation/widgets/car_review_sections.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/app_back_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/decision_action_bar.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/photo_gallery.dart';

/// Manager App "Car Listings – Review".
///
/// Pops with `true` once a decision is saved, so the list can refresh.
class CarListingReviewScreen extends StatelessWidget {
  const CarListingReviewScreen({required this.carId, super.key});

  final String carId;

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocConsumer<CarListingReviewBloc, CarListingReviewState>(
      listenWhen: (previous, current) =>
          previous.saveStatus != current.saveStatus,
      listener: (context, state) {
        switch (state.saveStatus) {
          case CarDecisionSaveStatus.success:
            _showMessage(context, l10n.decisionAppliedMessage);
            context.pop(true);
          case CarDecisionSaveStatus.failure:
            _showMessage(
              context,
              state.reasonRequired
                  ? l10n.rejectionReasonRequiredError
                  : state.errorMessage ?? l10n.errorTitle,
            );
          case CarDecisionSaveStatus.idle:
          case CarDecisionSaveStatus.saving:
            break;
        }
      },
      builder: (context, state) {
        final bloc = context.read<CarListingReviewBloc>();
        final details = state.details;

        return Scaffold(
          backgroundColor: AppColors.white,
          appBar: AppBar(
            leading: const AppBackButton(),
            titleSpacing: 0,
            title: Text(
              details?.title ?? l10n.moduleCarListings,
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
                  confirmLabel: l10n.saveDecisionButton,
                  isBusy: state.isSaving,
                  onConfirm: state.selected == null
                      ? null
                      : () => bloc.add(const CarDecisionSaved()),
                ),
          body: switch (state.status) {
            CarReviewLoadStatus.failure when details == null => ErrorView(
                message: state.errorMessage ?? l10n.errorTitle,
                onRetry: () => bloc.add(LoadCarListingReview(carId)),
              ),
            _ when details == null => const LoadingView(),
            _ => ListView(
                padding: EdgeInsetsDirectional.fromSTEB(16.w, 8.h, 16.w, 24.h),
                children: <Widget>[
                  CarReviewHeader(details: details),
                  SizedBox(height: 16.h),
                  PhotoGallery(images: details.images),
                  SizedBox(height: 16.h),
                  CarVehicleSection(details: details),
                  SizedBox(height: 16.h),
                  CarAgentSection(agent: details.agent),
                  SizedBox(height: 16.h),
                  CarPricingSection(details: details),
                  SizedBox(height: 16.h),
                  CarRegistrationSection(details: details),
                  if (details.documents.isNotEmpty) ...<Widget>[
                    SizedBox(height: 16.h),
                    CarDocumentsSection(
                      documents: details.documents,
                      // TODO(design): open the document viewer.
                      onPreview: (_) => _showMessage(
                        context,
                        l10n.documentPreviewUnavailable,
                      ),
                    ),
                  ],
                  SizedBox(height: 16.h),
                  CarDescriptionSection(details: details),
                  SizedBox(height: 16.h),
                  CarDecisionSection(
                    selected: state.selected,
                    initialNotes: details.adminNotes,
                    notesError: state.reasonRequired
                        ? l10n.rejectionReasonRequiredError
                        : null,
                    onSelected: (status) => bloc.add(CarStatusSelected(status)),
                    onNotesChanged: (notes) => bloc.add(CarNotesChanged(notes)),
                  ),
                ],
              ),
          },
        );
      },
    );
  }
}
