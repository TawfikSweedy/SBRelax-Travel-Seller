import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/app/app_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/domain/entities/manager_module_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/presentation/bloc/manager_modules_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/presentation/bloc/manager_modules_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/presentation/bloc/manager_modules_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_modules/presentation/widgets/module_card.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/country_filter_pill.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';

/// Manager App "Modules – Super Admin".
class ManagerModulesScreen extends StatelessWidget {
  const ManagerModulesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          l10n.tabModules,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: BlocBuilder<ManagerModulesBloc, ManagerModulesState>(
        builder: (context, state) {
          final bloc = context.read<ManagerModulesBloc>();
          if (state is ManagerModulesError) {
            return ErrorView(
              message: state.message,
              onRetry: () => bloc.add(const LoadManagerModules()),
            );
          }
          if (state is! ManagerModulesLoaded) return const LoadingView();

          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () async => bloc.add(const RefreshManagerModules()),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 12.h, 16.w, 24.h),
              children: <Widget>[
                CountryFilterPill(
                  label: l10n.allCountries,
                  // TODO(design): open the "Target Country" sheet.
                  onTap: () {},
                ),
                SizedBox(height: 16.h),
                _ModulesGrid(modules: state.modules),
              ],
            ),
          );
        },
      ),
    );
  }
}

void _openModule(BuildContext context, ManagerModuleType type) {
  switch (type) {
    case ManagerModuleType.eVisas:
      context.pushNamed(AppRouter.managerEVisasRouteName);
    case ManagerModuleType.businessSetup:
      context.pushNamed(AppRouter.managerBusinessSetupsRouteName);
    case ManagerModuleType.hotelListings:
      context.pushNamed(AppRouter.managerHotelListingsRouteName);
    case ManagerModuleType.carListings:
      context.pushNamed(AppRouter.managerCarListingsRouteName);
    case ManagerModuleType.messages:
      context.goNamed(AppRouter.managerMessagesRouteName);
    // TODO(design): open the other modules' screens.
    case ManagerModuleType.flightBookings ||
          ManagerModuleType.touristTrips ||
          ManagerModuleType.newsletter ||
          ManagerModuleType.rolesPermissions:
      break;
  }
}

/// Two cards a row; an odd last card takes the full width.
class _ModulesGrid extends StatelessWidget {
  const _ModulesGrid({required this.modules});

  final List<ManagerModuleEntity> modules;

  @override
  Widget build(BuildContext context) {
    Widget card(ManagerModuleEntity module) => ModuleCard(
          module: module,
          onTap: () => _openModule(context, module.type),
        );

    return Column(
      children: <Widget>[
        for (var i = 0; i < modules.length; i += 2) ...<Widget>[
          if (i > 0) SizedBox(height: 12.h),
          if (i + 1 < modules.length)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Expanded(child: card(modules[i])),
                  SizedBox(width: 12.w),
                  Expanded(child: card(modules[i + 1])),
                ],
              ),
            )
          else
            SizedBox(width: double.infinity, child: card(modules[i])),
        ],
      ],
    );
  }
}
