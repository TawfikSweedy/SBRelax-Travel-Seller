import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/app/app_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/domain/entities/inbox_message_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/manager_messages_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/manager_messages_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/manager_messages_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/widgets/message_card.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/filter_sort_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/review_card_parts.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/selectable_pill_chip.dart';

/// Manager App "Messages – Incoming Messages" tab.
class ManagerMessagesScreen extends StatelessWidget {
  const ManagerMessagesScreen({super.key});

  Future<void> _openMessage(
    BuildContext context,
    InboxMessageEntity message,
  ) async {
    final bloc = context.read<ManagerMessagesBloc>();
    await context.pushNamed<void>(
      AppRouter.managerMessageRouteName,
      extra: MessagePassArgs(messageId: message.id),
    );
    // Opening an unread message reads it.
    if (!message.isRead) bloc.add(const RefreshManagerMessages());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          l10n.tabMessages,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: BlocConsumer<ManagerMessagesBloc, ManagerMessagesState>(
        listenWhen: (previous, current) =>
            current.markReadError != null &&
            previous.markReadError != current.markReadError,
        listener: (context, state) => ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(state.markReadError!))),
        builder: (context, state) {
          final bloc = context.read<ManagerMessagesBloc>();
          final messages = state.messages;
          if (messages == null) {
            return state.status == MessagesLoadStatus.failure
                ? ErrorView(
                    message: state.errorMessage ?? l10n.errorTitle,
                    onRetry: () => bloc.add(const LoadManagerMessages()),
                  )
                : const LoadingView();
          }
          final visible = state.visibleMessages;
          final chips = <(MessagesFilter, String)>[
            (MessagesFilter.all, l10n.filterAll),
            (MessagesFilter.unread, l10n.filterUnread),
            (MessagesFilter.read, l10n.filterRead),
          ];

          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () async => bloc.add(const RefreshManagerMessages()),
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsetsDirectional.fromSTEB(16.w, 12.h, 16.w, 24.h),
              children: <Widget>[
                Text(
                  l10n.incomingMessagesTitle,
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 2.h),
                Text(
                  l10n.totalMessagesCount(messages.length),
                  style: TextStyle(
                    fontSize: 12.sp,
                    color: AppColors.textSecondary,
                    height: 1.2,
                  ),
                ),
                SizedBox(height: 16.h),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: FilterSortButton(
                    // TODO(design): open the filter & sort sheet.
                    onTap: () {},
                  ),
                ),
                SizedBox(height: 16.h),
                Wrap(
                  spacing: 8.w,
                  runSpacing: 8.h,
                  children: <Widget>[
                    for (final (filter, label) in chips)
                      SelectablePillChip(
                        label: label,
                        isSelected: state.filter == filter,
                        onTap: () =>
                            bloc.add(ManagerMessagesFilterChanged(filter)),
                      ),
                  ],
                ),
                if (visible.isEmpty)
                  NothingToReviewText(message: l10n.noMessagesText)
                else
                  for (final message in visible) ...<Widget>[
                    SizedBox(height: 16.h),
                    MessageCard(
                      message: message,
                      isMarking: state.markingIds.contains(message.id),
                      onView: () => _openMessage(context, message),
                      onMarkRead: () =>
                          bloc.add(MarkMessageReadRequested(message.id)),
                    ),
                  ],
              ],
            ),
          );
        },
      ),
    );
  }
}
