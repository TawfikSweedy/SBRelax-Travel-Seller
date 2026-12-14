import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_entity.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/hotels_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/hotels_event.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/hotels_state.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/dashed_empty_state.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_buttons.dart';

/// "Live Room Inventory & Stock" tab content (without the segmented control).
class RoomInventoryView extends StatelessWidget {
  const RoomInventoryView({required this.state, super.key});

  final HotelsState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hotels = state.inventoryHotels;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        _InventoryHeader(
          hotelsCount: hotels.length,
          totalRooms: state.inventoryTotalRooms,
        ),
        SizedBox(height: 16.h),
        const _InventoryInfo(),
        SizedBox(height: 16.h),
        if (hotels.isEmpty)
          DashedEmptyState(
            iconPath: AssetPaths.hotelsEmptyIcon,
            title: l10n.noInventoryTitle,
            message: l10n.noInventoryMessage,
          )
        else ...<Widget>[
          for (final hotel in hotels) ...<Widget>[
            _HotelInventoryCard(hotel: hotel),
            SizedBox(height: 16.h),
          ],
          NavyActionButton(
            label: l10n.saveInventoryButton,
            isLoading: state.isSavingInventory,
            onPressed: state.hasInventoryChanges
                ? () => context
                    .read<HotelsBloc>()
                    .add(const SaveInventoryRequested())
                : null,
          ),
        ],
      ],
    );
  }
}

BoxDecoration _cardDecoration() => BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(12.r),
      border: Border.all(color: AppColors.border),
    );

class _InventoryHeader extends StatelessWidget {
  const _InventoryHeader({
    required this.hotelsCount,
    required this.totalRooms,
  });

  final int hotelsCount;
  final int totalRooms;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Container(
      padding: EdgeInsetsDirectional.all(14.w),
      decoration: _cardDecoration(),
      child: Row(
        children: <Widget>[
          Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(10.r),
            ),
            alignment: Alignment.center,
            child: SvgPicture.asset(
              AssetPaths.hotelsBedIcon,
              width: 20.w,
              height: 20.w,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  l10n.roomInventoryManagerTitle,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    height: 1.2,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  l10n.roomInventoryManagerSubtitle,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    height: 1.4,
                    color: AppColors.textSecondary,
                  ),
                ),
                SizedBox(height: 6.h),
                Wrap(
                  spacing: 6.w,
                  runSpacing: 6.h,
                  children: <Widget>[
                    _TealPill(label: l10n.inventoryHotelsCount(hotelsCount)),
                    _TealPill(
                      label: l10n.inventoryTotalRoomsCount(totalRooms),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TealPill extends StatelessWidget {
  const _TealPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11.sp,
          fontWeight: FontWeight.w600,
          height: 1.2,
          color: AppColors.primary,
        ),
      ),
    );
  }
}

class _InventoryInfo extends StatelessWidget {
  const _InventoryInfo();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.primaryLight,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.infoBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SvgPicture.asset(
            AssetPaths.hotelsInfoIcon,
            width: 16.w,
            height: 16.w,
          ),
          SizedBox(width: 8.w),
          Expanded(
            child: Text(
              context.l10n.inventoryInfoNote,
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
                height: 1.4,
                color: AppColors.infoText,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _HotelInventoryCard extends StatelessWidget {
  const _HotelInventoryCard({required this.hotel});

  /// Hotel with unsaved drafts already applied.
  final HotelEntity hotel;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final divider = Padding(
      padding: EdgeInsetsDirectional.symmetric(vertical: 12.h),
      child: const Divider(height: 1, thickness: 1, color: AppColors.border),
    );

    return Container(
      padding: EdgeInsetsDirectional.all(16.w),
      decoration: _cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      hotel.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                        height: 1.2,
                        color: AppColors.secondary,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Row(
                      children: <Widget>[
                        SvgPicture.asset(
                          AssetPaths.hotelsPinSmallIcon,
                          width: 12.w,
                          height: 12.w,
                        ),
                        SizedBox(width: 4.w),
                        Expanded(
                          child: Text(
                            hotel.location,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w400,
                              height: 1.2,
                              color: AppColors.textSecondary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(width: 8.w),
              const _LiveBadge(),
            ],
          ),
          for (final room in hotel.rooms) ...<Widget>[
            divider,
            _RoomRow(hotelId: hotel.id, room: room),
          ],
          SizedBox(height: 12.h),
          Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  l10n.totalRoomsLabel,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w400,
                    height: 1.2,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
              Text(
                hotel.totalRooms.toString(),
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                  color: AppColors.secondary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _LiveBadge extends StatelessWidget {
  const _LiveBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 8.w, vertical: 3.h),
      decoration: BoxDecoration(
        color: AppColors.successLight,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Container(
            width: 6.w,
            height: 6.w,
            decoration: const BoxDecoration(
              color: AppColors.success,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: 4.w),
          Text(
            context.l10n.liveBadge,
            style: TextStyle(
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
              height: 1.2,
              color: AppColors.success,
            ),
          ),
        ],
      ),
    );
  }
}

class _RoomRow extends StatelessWidget {
  const _RoomRow({required this.hotelId, required this.room});

  final String hotelId;
  final RoomInventoryItemEntity room;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bloc = context.read<HotelsBloc>();
    final canDecrease = room.availableRooms > room.bookedTonight;

    void change(int delta) => bloc.add(
          RoomInventoryChanged(
            hotelId: hotelId,
            roomId: room.id,
            delta: delta,
          ),
        );

    return Row(
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                room.roomTypeName,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                  height: 1.2,
                  color: AppColors.textPrimary,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                l10n.bookedTonight(room.bookedTonight),
                style: TextStyle(
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w400,
                  height: 1.2,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 8.w),
        _StepperButton(
          iconPath: AssetPaths.hotelsMinusIcon,
          isPrimary: false,
          onPressed: canDecrease ? () => change(-1) : null,
        ),
        SizedBox(width: 8.w),
        Container(
          width: 76.w,
          height: 32.w,
          padding: EdgeInsetsDirectional.symmetric(horizontal: 4.w),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: AppColors.border),
          ),
          alignment: Alignment.center,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              l10n.roomsCount(room.availableRooms),
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                height: 1.2,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ),
        SizedBox(width: 8.w),
        _StepperButton(
          iconPath: AssetPaths.hotelsPlusSmallIcon,
          isPrimary: true,
          onPressed: () => change(1),
        ),
      ],
    );
  }
}

class _StepperButton extends StatelessWidget {
  const _StepperButton({
    required this.iconPath,
    required this.isPrimary,
    required this.onPressed,
  });

  final String iconPath;
  final bool isPrimary;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(8.r);

    return Opacity(
      opacity: onPressed == null ? 0.4 : 1,
      child: Material(
        color: isPrimary ? AppColors.primary : AppColors.white,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: isPrimary
              ? BorderSide.none
              : const BorderSide(color: AppColors.border),
        ),
        child: InkWell(
          onTap: onPressed,
          borderRadius: radius,
          child: SizedBox(
            width: 32.w,
            height: 32.w,
            child: Center(
              child: SvgPicture.asset(iconPath, width: 14.w, height: 14.w),
            ),
          ),
        ),
      ),
    );
  }
}
