import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/app/app_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/cars/domain/entities/car_entity.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/cars_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/cars_event.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/bloc/cars_state.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/widgets/car_fleet_card.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/widgets/car_labels.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/widgets/cars_filter_sheet.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/widgets/fleet_stats_row.dart';
import 'package:sb_relax_and_travel_seller/features/cars/presentation/widgets/open_car_form.dart';
import 'package:sb_relax_and_travel_seller/features/home/presentation/current_partner.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/dashed_empty_state.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/filter_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_buttons.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_search_field.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/status_filter_chips.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';

/// "Manage Vehicles" tab: the seller's fleet and its approval status.
class CarsScreen extends StatefulWidget {
  const CarsScreen({super.key});

  @override
  State<CarsScreen> createState() => _CarsScreenState();
}

class _CarsScreenState extends State<CarsScreen> {
  final TextEditingController _searchController = TextEditingController();

  static const List<CarStatus> _filterOrder = <CarStatus>[
    CarStatus.approved,
    CarStatus.submitted,
    CarStatus.underReview,
    CarStatus.rejected,
    CarStatus.archived,
  ];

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

  void _openAddCar() => openCarForm(context);

  void _openEditCar(CarEntity car) => openCarForm(context, car: car);

  void _openDetails(CarEntity car) {
    context.pushNamed(
      AppRouter.carDetailsRouteName,
      extra: CarDetailsPassArgs(
        carId: car.id,
        carsBloc: context.read<CarsBloc>(),
        partner: currentPartner(context),
      ),
    );
  }

  Future<void> _openFilters(CarsState state) async {
    final bloc = context.read<CarsBloc>();
    final result = await showCarsFilterSheet(
      context,
      initial: CarAttributeFilters(
        transmission: state.transmissionFilter,
        fuelType: state.fuelFilter,
      ),
    );
    if (result == null) return;
    bloc.add(
      CarsAttributeFiltersChanged(
        transmission: result.transmission,
        fuelType: result.fuelType,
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
          l10n.manageVehiclesTitle,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: BlocConsumer<CarsBloc, CarsState>(
        listenWhen: (previous, current) =>
            current.feedback != null || current.actionError != null,
        listener: (context, state) {
          final error = state.actionError;
          if (error != null) {
            _showMessage(error);
            return;
          }
          final message = switch (state.feedback) {
            CarsFeedback.carRestored => l10n.carRestoredMessage,
            CarsFeedback.carDeleted => l10n.carDeletedMessage,
            null => null,
          };
          if (message != null) _showMessage(message);
        },
        builder: (context, state) {
          switch (state.status) {
            case CarsStatus.initial:
            case CarsStatus.loading:
              return const LoadingView();
            case CarsStatus.failure:
              return ErrorView(
                message: state.errorMessage ?? l10n.errorTitle,
                onRetry: () => context.read<CarsBloc>().add(const LoadCars()),
              );
            case CarsStatus.loaded:
              return RefreshIndicator(
                color: AppColors.primary,
                onRefresh: () async {
                  context.read<CarsBloc>().add(const RefreshCars());
                },
                child: _buildList(context, state),
              );
          }
        },
      ),
    );
  }

  Widget _buildList(BuildContext context, CarsState state) {
    final l10n = context.l10n;
    final bloc = context.read<CarsBloc>();
    final cars = state.filteredCars;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: EdgeInsetsDirectional.fromSTEB(16.w, 4.h, 16.w, 24.h),
      children: <Widget>[
        Text(
          l10n.fleetManagementLabel,
          style: TextStyle(
            fontSize: 11.sp,
            fontWeight: FontWeight.w700,
            height: 1.2,
            color: AppColors.primary,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          l10n.myVehiclesTitle,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            height: 1.2,
            color: AppColors.secondary,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          l10n.myVehiclesSubtitle,
          style: TextStyle(
            fontSize: 12.sp,
            fontWeight: FontWeight.w400,
            height: 1.4,
            color: AppColors.textSecondary,
          ),
        ),
        SizedBox(height: 12.h),
        AddListingButton(label: l10n.addVehicleButton, onPressed: _openAddCar),
        SizedBox(height: 12.h),
        FleetStatsRow(state: state),
        SizedBox(height: 12.h),
        Row(
          children: <Widget>[
            Expanded(
              child: ListingSearchField(
                controller: _searchController,
                hint: l10n.carsSearchHint,
                onChanged: (query) => bloc.add(CarsSearchChanged(query)),
              ),
            ),
            SizedBox(width: 8.w),
            ListingFilterButton(
              isActive: state.hasAttributeFilters,
              onPressed: () => _openFilters(state),
            ),
          ],
        ),
        SizedBox(height: 12.h),
        StatusFilterChips<CarStatus>(
          wrap: true,
          options: <StatusFilterOption<CarStatus>>[
            StatusFilterOption<CarStatus>(
              value: null,
              label: l10n.filterAllStatuses,
            ),
            for (final status in _filterOrder)
              StatusFilterOption<CarStatus>(
                value: status,
                label: status.label(l10n),
              ),
          ],
          selected: state.statusFilter,
          countFor: state.countFor,
          onSelected: (status) => bloc.add(CarsStatusFilterChanged(status)),
        ),
        SizedBox(height: 12.h),
        if (cars.isEmpty)
          DashedEmptyState(
            iconPath: AssetPaths.carsEmptyIcon,
            title: l10n.noVehiclesTitle,
            message: l10n.noVehiclesMessage,
          )
        else ...<Widget>[
          Text(
            l10n.vehiclesCount(cars.length),
            style: TextStyle(
              fontSize: 12.sp,
              fontWeight: FontWeight.w600,
              height: 1.2,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: 12.h),
          for (final car in cars) ...<Widget>[
            CarFleetCard(
              car: car,
              isBusy: state.busyCarIds.contains(car.id),
              onEdit: () => _openEditCar(car),
              onViewDetails: () => _openDetails(car),
              onRestore: () => bloc.add(RestoreCarRequested(car.id)),
            ),
            if (car != cars.last) SizedBox(height: 16.h),
          ],
        ],
      ],
    );
  }
}
