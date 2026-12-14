import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_catalog.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_draft.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/add_hotel_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/add_hotel_event.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/add_hotel_state.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_card.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/wizard_form_widgets.dart';

/// Step 3: capacity, room types and each type's price / count / guests.
class RoomDetailsStep extends StatefulWidget {
  const RoomDetailsStep({super.key});

  static const Map<String, String> presetIcons = <String, String>{
    'king_bed': AssetPaths.roomPresetKingIcon,
    'single_beds': AssetPaths.roomPresetSingleIcon,
    'deluxe_room': AssetPaths.roomPresetDeluxeIcon,
    'executive_suite': AssetPaths.roomPresetExecutiveIcon,
    'family_suite': AssetPaths.roomPresetFamilyIcon,
    'presidential_suite': AssetPaths.roomPresetPresidentialIcon,
    'studio_apartment': AssetPaths.roomPresetStudioIcon,
    'private_villa': AssetPaths.roomPresetVillaIcon,
  };

  @override
  State<RoomDetailsStep> createState() => _RoomDetailsStepState();
}

class _RoomDetailsStepState extends State<RoomDetailsStep> {
  final Map<String, TextEditingController> _priceControllers =
      <String, TextEditingController>{};

  @override
  void dispose() {
    for (final controller in _priceControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  TextEditingController _priceController(HotelRoomDraft room) =>
      _priceControllers.putIfAbsent(
        room.typeId,
        () => TextEditingController(
          text: room.pricePerNightUsd > 0
              ? formatListingPrice(room.pricePerNightUsd)
              : '',
        ),
      );

  void _togglePreset(CatalogItem type) {
    final bloc = context.read<AddHotelBloc>();
    final existing = bloc.state.room(type.id);
    if (existing != null && existing.bookedTonight > 0) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text(context.l10n.roomTypeBookedError)),
        );
      return;
    }
    bloc.add(AddHotelRoomTypeToggled(type));
    // A type added again later starts with an empty price field.
    if (existing != null) _priceControllers.remove(type.id)?.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bloc = context.read<AddHotelBloc>();
    final language = Localizations.localeOf(context).languageCode;

    return BlocBuilder<AddHotelBloc, AddHotelState>(
      builder: (context, state) {
        final errors = state.showErrors;
        String? roomsError;
        if (errors && state.hasNoRooms) {
          roomsError = l10n.roomTypeRequiredError;
        } else if (errors && state.roomsExceedCapacity) {
          roomsError = l10n.roomsExceedCapacityError(state.roomsTotal);
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              l10n.hotelInfoTitle,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            SizedBox(height: 16.h),
            LabeledField(
              label: l10n.totalRoomsCapacityLabel,
              isRequired: true,
              error: errors && state.roomsExceedCapacity
                  ? l10n.roomsExceedCapacityError(state.roomsTotal)
                  : null,
              child: CounterField(
                large: true,
                value: l10n.roomsCount(state.capacity),
                onDecrement: state.capacity > 1
                    ? () => bloc.add(const AddHotelCapacityChanged(-1))
                    : null,
                onIncrement: () => bloc.add(const AddHotelCapacityChanged(1)),
              ),
            ),
            SizedBox(height: 16.h),
            FormFieldLabel(text: l10n.quickPresetsLabel),
            SizedBox(height: 4.h),
            Wrap(
              spacing: 8.w,
              runSpacing: 4.h,
              children: <Widget>[
                for (final type in HotelCatalog.roomTypes)
                  _PresetChip(
                    label: type.label(language),
                    iconPath: RoomDetailsStep.presetIcons[type.id]!,
                    selected: state.room(type.id) != null,
                    onTap: () => _togglePreset(type),
                  ),
              ],
            ),
            SizedBox(height: 16.h),
            FormFieldLabel(text: l10n.roomDetailsLabel, isRequired: true),
            SizedBox(height: 4.h),
            if (state.rooms.isEmpty)
              Text(
                l10n.chooseRoomTypeHint,
                style: TextStyle(
                  fontSize: 12.sp,
                  height: 1.4,
                  color: AppColors.textSecondary,
                ),
              ),
            for (final room in state.rooms) ...<Widget>[
              _RoomCard(
                title: HotelCatalog.roomType(room.typeId)?.label(language) ??
                    room.name,
                room: room,
                priceController: _priceController(room),
                showErrors: errors,
              ),
              SizedBox(height: 8.h),
            ],
            if (roomsError != null && state.hasNoRooms)
              FormErrorText(roomsError),
          ],
        );
      },
    );
  }
}

class _PresetChip extends StatelessWidget {
  const _PresetChip({
    required this.label,
    required this.iconPath,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final String iconPath;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final foreground = selected ? AppColors.white : AppColors.textPrimary;
    final radius = BorderRadius.circular(28.r);

    return Material(
      color: selected ? AppColors.primary : AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: selected
            ? BorderSide.none
            : const BorderSide(color: AppColors.border),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          height: 28.h,
          padding: EdgeInsetsDirectional.symmetric(horizontal: 8.w),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              SvgPicture.asset(
                iconPath,
                width: 16.w,
                height: 16.w,
                colorFilter: ColorFilter.mode(
                  selected ? AppColors.white : const Color(0xFF6D6D6D),
                  BlendMode.srcIn,
                ),
              ),
              SizedBox(width: 8.w),
              Text(label, style: TextStyle(fontSize: 12.sp, color: foreground)),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoomCard extends StatelessWidget {
  const _RoomCard({
    required this.title,
    required this.room,
    required this.priceController,
    required this.showErrors,
  });

  final String title;
  final HotelRoomDraft room;
  final TextEditingController priceController;
  final bool showErrors;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bloc = context.read<AddHotelBloc>();
    final priceError = showErrors && bloc.state.isRoomPriceInvalid(room);

    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.cardBorderLight),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            title,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 8.h),
          const Divider(height: 1, color: AppColors.cardBorderLight),
          SizedBox(height: 8.h),
          LabeledField(
            label: l10n.dailyPriceLabel,
            isRequired: true,
            error: priceError ? l10n.priceInvalidError : null,
            child: PriceInput(
              controller: priceController,
              hint: l10n.priceHint,
              hasError: priceError,
              onChanged: (value) =>
                  bloc.add(AddHotelRoomPriceChanged(room.typeId, value)),
            ),
          ),
          SizedBox(height: 8.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: LabeledField(
                  label: l10n.roomsOfTypeLabel,
                  child: CounterField(
                    value: l10n.roomsCount(room.roomsCount),
                    onDecrement: room.roomsCount > room.minRooms
                        ? () =>
                            bloc.add(AddHotelRoomCountChanged(room.typeId, -1))
                        : null,
                    onIncrement: () =>
                        bloc.add(AddHotelRoomCountChanged(room.typeId, 1)),
                  ),
                ),
              ),
              SizedBox(width: 9.w),
              Expanded(
                child: LabeledField(
                  label: l10n.maxGuestsLabel,
                  child: CounterField(
                    value: l10n.guestsCount(room.maxGuests),
                    onDecrement: room.maxGuests > 1
                        ? () =>
                            bloc.add(AddHotelRoomGuestsChanged(room.typeId, -1))
                        : null,
                    onIncrement: () =>
                        bloc.add(AddHotelRoomGuestsChanged(room.typeId, 1)),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 4.h),
        ],
      ),
    );
  }
}
