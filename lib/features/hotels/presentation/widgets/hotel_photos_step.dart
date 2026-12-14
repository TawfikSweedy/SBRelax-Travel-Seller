import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/add_hotel_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/add_hotel_event.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/add_hotel_state.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/photos_section.dart';

/// Step 4: at least [AddHotelState.minPhotos] photos.
class HotelPhotosStep extends StatelessWidget {
  const HotelPhotosStep({super.key, this.pickPhotos = pickPhotosFromDevice});

  final PhotoPicker pickPhotos;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bloc = context.read<AddHotelBloc>();

    return BlocBuilder<AddHotelBloc, AddHotelState>(
      builder: (context, state) => ListingPhotosSection(
        title: l10n.uploadPhotosTitle,
        label: l10n.attachPhotosLabel,
        photos: state.photos,
        minPhotos: AddHotelState.minPhotos,
        showError: state.showErrors && state.hasTooFewPhotos,
        onAdd: () => pickAndAdd(
          context,
          pick: pickPhotos,
          onPicked: (paths) => bloc.add(AddHotelPhotosAdded(paths)),
        ),
        onRemove: (photo) => bloc.add(AddHotelPhotoRemoved(photo)),
      ),
    );
  }
}
