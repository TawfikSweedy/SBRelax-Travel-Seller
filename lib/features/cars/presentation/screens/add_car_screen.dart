import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/add_car_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/add_car_event.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/add_car_state.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/widgets/car_documents_step.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/widgets/car_photos_step.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/widgets/car_specs_step.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/widgets/partner_info_step.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/document_upload_box.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/partner_card.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/photos_section.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/submitted_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/wizard_form_widgets.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/wizard_frame.dart';

/// Add Car wizard; with a car in [AddCarBloc] it edits that car.
class AddCarScreen extends StatefulWidget {
  const AddCarScreen({
    super.key,
    this.partner,
    this.onSubmitted,
    this.pickPhotos = pickPhotosFromDevice,
    this.pickDocument = pickDocumentFromDevice,
  });

  final PartnerInfo? partner;

  /// Called after a successful submit (e.g. to refresh the fleet).
  final VoidCallback? onSubmitted;
  final PhotoPicker pickPhotos;
  final DocumentPicker pickDocument;

  @override
  State<AddCarScreen> createState() => _AddCarScreenState();
}

class _AddCarScreenState extends State<AddCarScreen> {
  final ScrollController _scroll = ScrollController();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _close() => Navigator.of(context).maybePop();

  /// The first step closes the wizard; later steps go one step back.
  void _back() {
    final bloc = context.read<AddCarBloc>();
    if (bloc.state.step.index == 0) {
      _close();
    } else {
      bloc.add(const AddCarBackPressed());
    }
  }

  Widget _stepBody(AddCarStep step) => switch (step) {
        AddCarStep.partnerInfo => PartnerInfoStep(partner: widget.partner),
        AddCarStep.specs => const CarSpecsStep(),
        AddCarStep.documents =>
          CarDocumentsStep(pickDocument: widget.pickDocument),
        AddCarStep.photos => CarPhotosStep(pickPhotos: widget.pickPhotos),
      };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocConsumer<AddCarBloc, AddCarState>(
      listenWhen: (previous, current) =>
          previous.step != current.step ||
          previous.formVersion != current.formVersion ||
          previous.submitStatus != current.submitStatus ||
          (current.showErrors && !previous.showErrors),
      listener: (context, state) {
        if (state.submitStatus == AddCarSubmitStatus.success) {
          widget.onSubmitted?.call();
          return;
        }
        if (state.submitStatus == AddCarSubmitStatus.failure) {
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
        final submitted = state.submitStatus == AddCarSubmitStatus.success;
        final bloc = context.read<AddCarBloc>();

        return PopScope(
          // Device back goes to the previous step first.
          canPop: submitted || state.step == AddCarStep.partnerInfo,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) bloc.add(const AddCarBackPressed());
          },
          child: submitted
              ? ListingSubmittedView(
                  title: state.isEditing
                      ? l10n.hotelChangesSentTitle
                      : l10n.carUnderReviewTitle,
                  message: state.isEditing
                      ? l10n.hotelChangesSentMessage
                      : l10n.carUnderReviewMessage,
                  isEdit: state.isEditing,
                  onClose: _close,
                  onSubmitAnother: () => bloc.add(const AddCarStartedOver()),
                )
              : WizardFrame(
                  title: state.isEditing ? l10n.editCarTitle : l10n.addCarTitle,
                  stepLabels: <String>[
                    l10n.stepPartnerInfo,
                    l10n.stepSpecsPricing,
                    l10n.stepOfficialDocs,
                    l10n.stepCarPhotos,
                  ],
                  currentStep: state.step.index,
                  bodyKey: ValueKey<String>(
                    '${state.formVersion}-${state.step.name}',
                  ),
                  scrollController: _scroll,
                  onBack: _back,
                  body: _stepBody(state.step),
                  bottom: BlocSelector<AddCarBloc, AddCarState, bool>(
                    selector: (s) => s.isSubmitting,
                    builder: (context, isSubmitting) => WizardButtons(
                      backLabel: l10n.backButton,
                      nextLabel: state.isLastStep
                          ? l10n.submitButton
                          : l10n.nextButton,
                      isLoading: isSubmitting,
                      onBack: isSubmitting ? null : _back,
                      onNext: () => bloc.add(const AddCarNextPressed()),
                    ),
                  ),
                ),
        );
      },
    );
  }
}
