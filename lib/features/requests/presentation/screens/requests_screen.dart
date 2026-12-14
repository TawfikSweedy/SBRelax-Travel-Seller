import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/app/app_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/seller_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/bloc/requests_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/bloc/requests_event.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/bloc/requests_state.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/widgets/request_actions.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/widgets/request_card.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/widgets/request_dialogs.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/widgets/request_labels.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/widgets/requests_feedback_listener.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/dashed_empty_state.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/filter_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_search_field.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/segment_tab.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/stat_tile.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/status_filter_chips.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';

/// The Requests tab: hotel bookings and car rental requests.
class RequestsScreen extends StatefulWidget {
  const RequestsScreen({super.key});

  @override
  State<RequestsScreen> createState() => _RequestsScreenState();
}

class _RequestsScreenState extends State<RequestsScreen> {
  late final TextEditingController _search = TextEditingController(
    text: context.read<RequestsBloc>().state.searchQuery,
  );

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _openDetails(SellerRequest request) {
    context.pushNamed(
      AppRouter.requestDetailsRouteName,
      extra: RequestDetailsPassArgs(
        kind: request.kind,
        requestId: request.id,
        requestsBloc: context.read<RequestsBloc>(),
      ),
    );
  }

  Future<void> _openSort(RequestsState state) async {
    final bloc = context.read<RequestsBloc>();
    final sort = await showRequestsSortSheet(context, current: state.sort);
    if (sort != null) bloc.add(RequestsSortChanged(sort));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        title: Text(
          l10n.tabRequests,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: RequestsFeedbackListener(
        child: BlocBuilder<RequestsBloc, RequestsState>(
          builder: (context, state) {
            switch (state.status) {
              case RequestsLoadStatus.initial:
              case RequestsLoadStatus.loading:
                return const LoadingView();
              case RequestsLoadStatus.failure:
                return ErrorView(
                  message: state.errorMessage ?? l10n.errorTitle,
                  onRetry: () =>
                      context.read<RequestsBloc>().add(const LoadRequests()),
                );
              case RequestsLoadStatus.loaded:
                return RefreshIndicator(
                  color: AppColors.primary,
                  onRefresh: () async =>
                      context.read<RequestsBloc>().add(const RefreshRequests()),
                  child: _buildList(context, state),
                );
            }
          },
        ),
      ),
    );
  }

  Widget _buildList(BuildContext context, RequestsState state) {
    final l10n = context.l10n;
    final bloc = context.read<RequestsBloc>();
    final kind = state.tab;
    final isHotel = kind == RequestKind.hotel;
    final requests = state.visible(kind);

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      padding: EdgeInsetsDirectional.fromSTEB(16.w, 4.h, 16.w, 24.h),
      children: <Widget>[
        _KindTabs(state: state),
        SizedBox(height: 16.h),
        if (!isHotel) ...<Widget>[
          const _CarHeader(),
          SizedBox(height: 16.h),
        ],
        StatTilesRow(
          tiles: isHotel
              ? <Widget>[
                  StatTile(
                    value: '${state.countFor(kind, null)}',
                    label: l10n.statTotalInquiries,
                    color: AppColors.secondary,
                  ),
                  StatTile(
                    value: '${state.newCount(kind)}',
                    label: l10n.statNewInquiries,
                    color: AppColors.newRequest,
                  ),
                  StatTile(
                    value: '${state.countFor(kind, RequestStatus.confirmed)}',
                    label: l10n.statConfirmedStays,
                    color: AppColors.success,
                  ),
                  StatTile(
                    value: '${state.countFor(kind, RequestStatus.contacted)}',
                    label: l10n.statFollowedUp,
                    color: AppColors.primary,
                  ),
                ]
              : <Widget>[
                  StatTile(
                    value: '${state.countFor(kind, null)}',
                    label: l10n.statTotal,
                    color: AppColors.secondary,
                  ),
                  StatTile(
                    value: '${state.newCount(kind)}',
                    label: l10n.statNew,
                    color: AppColors.newRequest,
                  ),
                  StatTile(
                    value: '${state.countFor(kind, RequestStatus.confirmed)}',
                    label: l10n.statConfirmed,
                    color: AppColors.success,
                  ),
                  StatTile(
                    value: formatMoney(state.bookedValue(kind)),
                    label: l10n.statValue,
                    color: AppColors.submitted,
                  ),
                ],
        ),
        SizedBox(height: 16.h),
        Row(
          children: <Widget>[
            Expanded(
              child: ListingSearchField(
                controller: _search,
                hint: isHotel
                    ? l10n.hotelRequestsSearchHint
                    : l10n.carRequestsSearchHint,
                onChanged: (query) => bloc.add(RequestsSearchChanged(query)),
              ),
            ),
            SizedBox(width: 8.w),
            ListingFilterButton(
              isActive: state.sort != RequestsSort.newest,
              onPressed: () => _openSort(state),
            ),
          ],
        ),
        SizedBox(height: 16.h),
        StatusFilterChips<RequestStatus>(
          wrap: true,
          options: <StatusFilterOption<RequestStatus>>[
            StatusFilterOption<RequestStatus>(
              value: null,
              label: isHotel ? l10n.filterAllRequests : l10n.filterAllStatuses,
            ),
            for (final status in requestFilterOrder(kind))
              StatusFilterOption<RequestStatus>(
                value: status,
                label: status.filter(l10n, kind),
              ),
          ],
          selected: state.filterOf(kind),
          countFor: (status) => state.countFor(kind, status),
          onSelected: (status) => bloc.add(RequestsStatusFilterChanged(status)),
        ),
        SizedBox(height: 16.h),
        if (requests.isEmpty)
          DashedEmptyState(
            iconPath:
                isHotel ? AssetPaths.hotelsEmptyIcon : AssetPaths.carsEmptyIcon,
            title: l10n.noRequestsTitle,
            message: l10n.noRequestsMessage,
          )
        else ...<Widget>[
          // Only the car tab shows the count in the design.
          if (!isHotel) ...<Widget>[
            Text(
              l10n.requestsCount(requests.length),
              style: TextStyle(
                fontSize: 12.sp,
                fontWeight: FontWeight.w600,
                height: 1.2,
                color: AppColors.textSecondary,
              ),
            ),
            SizedBox(height: 16.h),
          ],
          for (final request in requests) ...<Widget>[
            RequestCard(
              request: request,
              isBusy: state.isBusy(request),
              onOpen: () => _openDetails(request),
              onAccept: () => acceptRequest(context, request),
              onReject: () => rejectRequest(context, request),
            ),
            if (request != requests.last) SizedBox(height: 16.h),
          ],
        ],
      ],
    );
  }
}

class _KindTabs extends StatelessWidget {
  const _KindTabs({required this.state});

  final RequestsState state;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bloc = context.read<RequestsBloc>();

    Widget tab(RequestKind kind, String label) => Expanded(
          child: SegmentTab(
            label: label,
            tag: '${state.newCount(kind)}',
            isSelected: state.tab == kind,
            onTap: () => bloc.add(RequestsTabChanged(kind)),
          ),
        );

    return Container(
      padding: EdgeInsetsDirectional.all(4.w),
      decoration: BoxDecoration(
        color: AppColors.segmentTrack,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            tab(RequestKind.hotel, l10n.hotelBookingsTab),
            SizedBox(width: 4.w),
            tab(RequestKind.car, l10n.carRequestsTab),
          ],
        ),
      ),
    );
  }
}

class _CarHeader extends StatelessWidget {
  const _CarHeader();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          l10n.carRequestsLabel,
          style: TextStyle(
            fontSize: 11.sp,
            fontWeight: FontWeight.w700,
            height: 1.2,
            color: AppColors.primary,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          l10n.carRequestsTitle,
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w600,
            height: 1.2,
            color: AppColors.secondary,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          l10n.carRequestsSubtitle,
          style: TextStyle(
            fontSize: 12.sp,
            height: 1.4,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
