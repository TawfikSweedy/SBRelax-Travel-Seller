import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/domain/entities/inbox_message_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/message_details_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/message_details_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/bloc/message_details_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_messages/presentation/widgets/message_details_sections.dart';
import 'package:sb_relax_and_travel_seller/shared/utils/external_links.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/app_back_button.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/error_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/loading_view.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

/// Manager App "Messages – Incoming Message Details".
class MessageDetailsScreen extends StatelessWidget {
  const MessageDetailsScreen({required this.messageId, super.key});

  final String messageId;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return BlocBuilder<MessageDetailsBloc, MessageDetailsState>(
      builder: (context, state) {
        final message = state.message;

        return Scaffold(
          backgroundColor: AppColors.white,
          appBar: AppBar(
            leading: const AppBackButton(),
            title: Text(
              l10n.incomingMessageDetailsTitle,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          bottomNavigationBar: _ActionBar(message: message),
          body: message == null
              ? state.status == MessageDetailsStatus.failure
                  ? ErrorView(
                      message: state.errorMessage ?? l10n.errorTitle,
                      onRetry: () => context
                          .read<MessageDetailsBloc>()
                          .add(LoadMessageDetails(messageId)),
                    )
                  : const LoadingView()
              : ListView(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(16.w, 8.h, 16.w, 24.h),
                  children: <Widget>[
                    MessageInfoSection(message: message),
                    SizedBox(height: 16.h),
                    MessageContentSection(body: message.body),
                  ],
                ),
        );
      },
    );
  }
}

/// Pinned "Close" and "Reply via Email"; reply waits for the message.
class _ActionBar extends StatelessWidget {
  const _ActionBar({required this.message});

  final InboxMessageEntity? message;

  void _reply(BuildContext context, InboxMessageEntity message) {
    final subject = message.subject;
    openExternal(
      context,
      emailUri(
        message.senderEmail,
        subject: subject.isEmpty ? null : 'Re: $subject',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final m = message;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8.r),
    );
    final size = Size.fromHeight(40.h);

    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.actionBarBorder)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(16.w, 12.h, 16.w, 12.h),
          child: Row(
            children: <Widget>[
              Expanded(
                child: OutlinedButton(
                  onPressed: () => context.pop(),
                  style: OutlinedButton.styleFrom(
                    minimumSize: size,
                    foregroundColor: AppColors.secondary,
                    side: const BorderSide(color: AppColors.secondary),
                    shape: shape,
                  ),
                  child: Text(
                    l10n.closeButton,
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: AppColors.secondary,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: ElevatedButton(
                  onPressed: m == null || m.senderEmail.isEmpty
                      ? null
                      : () => _reply(context, m),
                  style: ElevatedButton.styleFrom(
                    minimumSize: size,
                    elevation: 0,
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.white,
                    disabledBackgroundColor:
                        AppColors.primary.withValues(alpha: 0.5),
                    padding: EdgeInsetsDirectional.symmetric(horizontal: 12.w),
                    shape: shape,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      const SvgIcon(
                        AssetPaths.managerMailIcon,
                        size: 18,
                        color: AppColors.white,
                      ),
                      SizedBox(width: 8.w),
                      Flexible(
                        child: Text(
                          l10n.replyViaEmailButton,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.w600,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
