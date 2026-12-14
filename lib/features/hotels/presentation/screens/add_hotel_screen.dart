import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/add_hotel_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/add_hotel_event.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/add_hotel_state.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/widgets/basic_info_step.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/widgets/hotel_details_step.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/widgets/hotel_photos_step.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/widgets/room_details_step.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/partner_card.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/photos_section.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/submitted_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/wizard_form_widgets.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/wizard_frame.dart';

/// Add Hotel wizard; with a hotel in [AddHotelBloc] it edits that hotel.
class AddHotelScreen extends StatefulWidget {
  const AddHotelScreen({
    super.key,
    this.partner,
    this.onSubmitted,
    this.pickPhotos = pickPhotosFromDevice,
  });

  final PartnerInfo? partner;

  /// Called after a successful submit (e.g. to refresh the hotel list).
  final VoidCallback? onSubmitted;
  final PhotoPicker pickPhotos;

  @override
  State<AddHotelScreen> createState() => _AddHotelScreenState();
}

class _AddHotelScreenState extends State<AddHotelScreen> {
  final ScrollController _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _close() => Navigator.of(context).maybePop();

  /// The first step closes the wizard; later steps go one step back.
  void _back() {
    final bloc = context.read<AddHotelBloc>();
    if (bloc.state.step.index == 0) {
      _close();
    } else {
      bloc.add(const AddHotelBackPressed());
    }
  }

  Widget _stepBody(AddHotelStep step) => switch (step) {
        AddHotelStep.basicInfo => BasicInfoStep(partner: widget.partner),
        AddHotelStep.hotelDetails => const HotelDetailsStep(),
        AddHotelStep.roomDetails => const RoomDetailsStep(),
        AddHotelStep.photos => HotelPhotosStep(pickPhotos: widget.pickPhotos),
      };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocConsumer<AddHotelBloc, AddHotelState>(
      listenWhen: (previous, current) =>
          previous.step != current.step ||
          previous.formVersion != current.formVersion ||
          previous.submitStatus != current.submitStatus ||
          (current.showErrors && !previous.showErrors),
      listener: (context, state) {
        if (state.submitStatus == AddHotelSubmitStatus.success) {
          widget.onSubmitted?.call();
          return;
        }
        if (state.submitStatus == AddHotelSubmitStatus.failure) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(content: Text(state.errorMessage ?? l10n.errorTitle)),
            );
          return;
        }
        // New step, fresh form, or errors to look at: back to the top.
        if (_scroll.hasClients) _scroll.jumpTo(0);
      },
      buildWhen: (previous, current) =>
          previous.step != current.step ||
          previous.formVersion != current.formVersion ||
          previous.submitStatus != current.submitStatus,
      builder: (context, state) {
        final submitted = state.submitStatus == AddHotelSubmitStatus.success;
        final bloc = context.read<AddHotelBloc>();

        return PopScope(
          // Device back goes to the previous step first.
          canPop: submitted || state.step == AddHotelStep.basicInfo,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) bloc.add(const AddHotelBackPressed());
          },
          child: submitted
              ? ListingSubmittedView(
                  title: state.isEditing
                      ? l10n.hotelChangesSentTitle
                      : l10n.hotelUnderReviewTitle,
                  message: state.isEditing
                      ? l10n.hotelChangesSentMessage
                      : l10n.hotelUnderReviewMessage,
                  isEdit: state.isEditing,
                  onClose: _close,
                  onSubmitAnother: () => bloc.add(const AddHotelStartedOver()),
                )
              : WizardFrame(
                  title: state.isEditing
                      ? l10n.editHotelTitle
                      : l10n.addHotelTitle,
                  stepLabels: <String>[
                    l10n.stepBasicInfo,
                    l10n.stepHotelDetails,
                    l10n.stepRoomDetails,
                    l10n.stepHotelPhotos,
                  ],
                  currentStep: state.step.index,
                  bodyKey: ValueKey<String>(
                    '${state.formVersion}-${state.step.name}',
                  ),
                  scrollController: _scroll,
                  onBack: _back,
                  body: _stepBody(state.step),
                  bottom: BlocSelector<AddHotelBloc, AddHotelState, bool>(
                    selector: (s) => s.isSubmitting,
                    builder: (context, isSubmitting) => WizardButtons(
                      backLabel: l10n.backButton,
                      nextLabel: state.isLastStep
                          ? l10n.submitButton
                          : l10n.nextButton,
                      isLoading: isSubmitting,
                      onBack: isSubmitting ? null : _back,
                      onNext: () => bloc.add(const AddHotelNextPressed()),
                    ),
                  ),
                ),
        );
      },
    );
  }
}
