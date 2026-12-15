import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tour_inquiry_details_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tour_inquiry_details_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tour_inquiry_details_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/tour_inquiry_details_sections.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/trip_close_bar.dart';
import 'package:sb_relax_and_travel_seller/shared/utils/external_links.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/app_back_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

/// Manager App "Tourist Trips – Tour Inquiry Details".
class TourInquiryDetailsScreen extends StatelessWidget {
  const TourInquiryDetailsScreen({required this.inquiryId, super.key});

  final String inquiryId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<TourInquiryDetailsBloc, TourInquiryDetailsState>(
      builder: (context, state) {
        final details = state.details;
        final phone = details?.inquiry.customerPhone ?? '';

        return Scaffold(
          backgroundColor: AppColors.white,
          appBar: AppBar(
            leading: const AppBackButton(),
            title: Text(
              l10n.tourInquiryDetailsTitle,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          bottomNavigationBar: TripCloseBar(
            trailing: ElevatedButton(
              onPressed: phone.isEmpty
                  ? null
                  : () => openExternal(context, whatsAppUri(phone)),
              style: ElevatedButton.styleFrom(
                minimumSize: Size.fromHeight(40.h),
                elevation: 0,
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
                disabledBackgroundColor:
                    AppColors.primary.withValues(alpha: 0.5),
                padding: EdgeInsetsDirectional.symmetric(horizontal: 6.w),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.r),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const SvgIcon(
                    AssetPaths.managerMsgIcon,
                    size: 18,
                    color: AppColors.white,
                  ),
                  SizedBox(width: 8.w),
                  Flexible(
                    child: Text(
                      l10n.chatOnWhatsAppButton,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          body: details == null
              ? state.status == TourInquiryDetailsStatus.failure
                  ? ErrorView(
                      message: state.errorMessage ?? l10n.errorTitle,
                      onRetry: () => context
                          .read<TourInquiryDetailsBloc>()
                          .add(LoadTourInquiryDetails(inquiryId)),
                    )
                  : const LoadingView()
              : ListView(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(16.w, 8.h, 16.w, 24.h),
                  children: <Widget>[TourInquirySections(details: details)],
                ),
        );
      },
    );
  }
}
