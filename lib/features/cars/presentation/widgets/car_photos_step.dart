import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/add_car_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/add_car_event.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/add_car_state.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/photos_section.dart';

/// Step 4: at least [AddCarState.minPhotos] photos.
class CarPhotosStep extends StatelessWidget {
  const CarPhotosStep({super.key, this.pickPhotos = pickPhotosFromDevice});

  final PhotoPicker pickPhotos;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bloc = context.read<AddCarBloc>();

    return BlocBuilder<AddCarBloc, AddCarState>(
      buildWhen: (p, c) => p.photos != c.photos || p.showErrors != c.showErrors,
      builder: (context, state) => ListingPhotosSection(
        title: l10n.uploadCarPhotosTitle,
        label: l10n.attachCarPhotosLabel,
        photos: state.photos,
        minPhotos: AddCarState.minPhotos,
        showError: state.showErrors && state.hasTooFewPhotos,
        onAdd: () => pickAndAdd(
          context,
          pick: pickPhotos,
          onPicked: (value) => bloc.add(AddCarPhotosAdded(value)),
        ),
        onRemove: (value) => bloc.add(AddCarPhotoRemoved(value)),
      ),
    );
  }
}
