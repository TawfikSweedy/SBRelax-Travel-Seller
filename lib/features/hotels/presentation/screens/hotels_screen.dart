import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/app/app_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/current_partner.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_entity.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/hotels_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/hotels_event.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/hotels_state.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/widgets/hotel_portfolio_view.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/widgets/hotels_segmented_control.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/widgets/open_hotel_form.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/widgets/room_inventory_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';

/// "Manage Hotels" tab: hotel portfolio and live room inventory.
class HotelsScreen extends StatefulWidget {
  const HotelsScreen({super.key});

  @override
  State<HotelsScreen> createState() => _HotelsScreenState();
}

class _HotelsScreenState extends State<HotelsScreen> {
  final TextEditingController _searchController = TextEditingController();
  HotelsTab _tab = HotelsTab.portfolio;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _openAddHotel() => openHotelForm(context);

  void _openEditHotel(HotelEntity hotel) =>
      openHotelForm(context, hotel: hotel);

  void _openDetails(HotelEntity hotel) {
    context.pushNamed(
      AppRouter.hotelDetailsRouteName,
      extra: HotelDetailsPassArgs(
        hotelId: hotel.id,
        hotelsBloc: context.read<HotelsBloc>(),
        partner: currentPartner(context),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          l10n.manageHotelsTitle,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: BlocConsumer<HotelsBloc, HotelsState>(
        listenWhen: (previous, current) =>
            current.feedback != null || current.actionError != null,
        listener: (context, state) {
          final error = state.actionError;
          if (error != null) {
            _showMessage(error);
            return;
          }
          final message = switch (state.feedback) {
            HotelsFeedback.inventorySaved => l10n.inventorySavedMessage,
            HotelsFeedback.hotelRestored => l10n.hotelRestoredMessage,
            HotelsFeedback.hotelDeleted => l10n.hotelDeletedMessage,
            null => null,
          };
          if (message != null) _showMessage(message);
        },
        builder: (context, state) {
          switch (state.status) {
            case HotelsStatus.initial:
            case HotelsStatus.loading:
              return const LoadingView();
            case HotelsStatus.failure:
              return ErrorView(
                message: state.errorMessage ?? l10n.errorTitle,
                onRetry: () =>
                    context.read<HotelsBloc>().add(const LoadHotels()),
              );
            case HotelsStatus.loaded:
              return RefreshIndicator(
                color: AppColors.primary,
                onRefresh: () async {
                  context.read<HotelsBloc>().add(const RefreshHotels());
                },
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  keyboardDismissBehavior:
                      ScrollViewKeyboardDismissBehavior.onDrag,
                  padding: EdgeInsetsDirectional.fromSTEB(
                    16.w,
                    4.h,
                    16.w,
                    24.h,
                  ),
                  children: <Widget>[
                    HotelsSegmentedControl(
                      selected: _tab,
                      hotelsCount: state.hotels.length,
                      onChanged: (tab) => setState(() => _tab = tab),
                    ),
                    SizedBox(height: 16.h),
                    if (_tab == HotelsTab.portfolio)
                      HotelPortfolioView(
                        state: state,
                        searchController: _searchController,
                        onAddHotel: _openAddHotel,
                        onEditHotel: _openEditHotel,
                        onViewDetails: _openDetails,
                      )
                    else
                      RoomInventoryView(state: state),
                  ],
                ),
              );
          }
        },
      ),
    );
  }
}
