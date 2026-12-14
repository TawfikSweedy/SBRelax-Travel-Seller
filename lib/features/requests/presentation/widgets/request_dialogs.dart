import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/request_reasons.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/seller_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/bloc/requests_state.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/widgets/request_labels.dart';
import 'package:sb_relax_and_travel_seller/shared/models/catalog_item.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/wizard_form_widgets.dart';

/// What the seller typed when accepting.
class AcceptDecision {
  const AcceptDecision({this.note});

  final String? note;
}

class RejectDecision {
  const RejectDecision({required this.reasonId, this.message});

  final String reasonId;
  final String? message;
}

/// Null when cancelled.
Future<AcceptDecision?> showAcceptRequestDialog(
  BuildContext context,
  SellerRequest request,
) =>
    showDialog<AcceptDecision>(
      context: context,
      builder: (_) => _AcceptDialog(request: request),
    );

/// Null when cancelled.
Future<RejectDecision?> showRejectRequestDialog(
  BuildContext context,
  SellerRequest request,
) =>
    showDialog<RejectDecision>(
      context: context,
      builder: (_) => _RejectDialog(request: request),
    );

String? _trimmed(String text) {
  final value = text.trim();
  return value.isEmpty ? null : value;
}

class _AcceptDialog extends StatefulWidget {
  const _AcceptDialog({required this.request});

  final SellerRequest request;

  @override
  State<_AcceptDialog> createState() => _AcceptDialogState();
}

class _AcceptDialogState extends State<_AcceptDialog> {
  final TextEditingController _note = TextEditingController();

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final request = widget.request;
    final isHotel = request.kind == RequestKind.hotel;

    return _DialogFrame(
      icon: AssetPaths.reqCheckc32,
      iconBackground: AppColors.successLight,
      title: isHotel ? l10n.acceptBookingTitle : l10n.acceptRentalTitle,
      message: isHotel
          ? l10n.acceptBookingMessage(
              request.customer.name,
              request.listingName,
              formatCompactRange(context, request),
            )
          : l10n.acceptRentalMessage(
              request.customer.name,
              request.listingName,
              formatCompactRange(context, request),
            ),
      body: LabeledField(
        label: isHotel ? l10n.noteToGuestLabel : l10n.noteToCustomerLabel,
        child: FormTextInput(
          controller: _note,
          hint: isHotel ? l10n.noteToGuestHint : l10n.noteToCustomerHint,
          minLines: 3,
          onChanged: (_) {},
        ),
      ),
      confirmLabel: l10n.confirmButton,
      confirmColor: AppColors.primary,
      onConfirm: () => Navigator.of(context).pop(
        AcceptDecision(note: _trimmed(_note.text)),
      ),
    );
  }
}

class _RejectDialog extends StatefulWidget {
  const _RejectDialog({required this.request});

  final SellerRequest request;

  @override
  State<_RejectDialog> createState() => _RejectDialogState();
}

class _RejectDialogState extends State<_RejectDialog> {
  final TextEditingController _message = TextEditingController();
  String? _reasonId;

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final language = Localizations.localeOf(context).languageCode;
    final isHotel = widget.request.kind == RequestKind.hotel;
    final reasonId = _reasonId;

    return _DialogFrame(
      icon: AssetPaths.reqXc32,
      iconBackground: AppColors.errorLight,
      spacing: 14,
      title: isHotel ? l10n.rejectBookingTitle : l10n.rejectRentalTitle,
      message: l10n.rejectReasonMessage,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          for (final reason in RequestReasons.forKind(widget.request.kind))
            Padding(
              padding: EdgeInsetsDirectional.only(
                bottom:
                    reason == RequestReasons.forKind(widget.request.kind).last
                        ? 14.h
                        : 8.h,
              ),
              child: _ReasonTile(
                reason: reason,
                label: reason.label(language),
                selected: reason.id == reasonId,
                onTap: () => setState(() => _reasonId = reason.id),
              ),
            ),
          FormTextInput(
            controller: _message,
            hint: l10n.rejectMessageHint,
            minLines: 2,
            onChanged: (_) {},
          ),
        ],
      ),
      confirmLabel: l10n.rejectButton,
      confirmColor: AppColors.error,
      // A reason is needed before rejecting.
      onConfirm: reasonId == null
          ? null
          : () => Navigator.of(context).pop(
                RejectDecision(
                  reasonId: reasonId,
                  message: _trimmed(_message.text),
                ),
              ),
    );
  }
}

class _ReasonTile extends StatelessWidget {
  const _ReasonTile({
    required this.reason,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final CatalogItem reason;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(8.r);
    return Material(
      color: selected ? AppColors.choiceSelected : AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: radius,
        side: BorderSide(
          color: selected ? AppColors.secondary : AppColors.border,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Container(
          constraints: BoxConstraints(minHeight: 40.h),
          padding: EdgeInsetsDirectional.symmetric(
            horizontal: 12.w,
            vertical: 10.h,
          ),
          child: Row(
            children: <Widget>[
              Container(
                width: 18.w,
                height: 18.w,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: selected
                        ? AppColors.secondary
                        : AppColors.otpPlaceholder,
                    width: selected ? 5 : 1.5,
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                    height: 1.2,
                    color: AppColors.textPrimary,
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

/// Icon in a tinted circle, title, message, [body] and Cancel / confirm.
class _DialogFrame extends StatelessWidget {
  const _DialogFrame({
    required this.icon,
    required this.iconBackground,
    required this.title,
    required this.message,
    required this.body,
    required this.confirmLabel,
    required this.confirmColor,
    required this.onConfirm,
    this.spacing = 16,
  });

  /// 32px design icon, drawn in its own colour.
  final String icon;
  final Color iconBackground;

  /// Vertical gap between the parts, per design.
  final double spacing;
  final String title;
  final String message;
  final Widget body;
  final String confirmLabel;
  final Color confirmColor;
  final VoidCallback? onConfirm;

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8.r),
    );
    final buttonText = TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600);
    final gap = SizedBox(height: spacing.h);

    return Dialog(
      backgroundColor: AppColors.white,
      surfaceTintColor: AppColors.white,
      insetPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      child: SingleChildScrollView(
        padding: EdgeInsetsDirectional.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Center(
              child: Container(
                width: 64.w,
                height: 64.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: iconBackground,
                  shape: BoxShape.circle,
                ),
                child: SvgIcon(icon, size: 32),
              ),
            ),
            gap,
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            gap,
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14.sp,
                height: 1.4,
                color: AppColors.textSecondary,
              ),
            ),
            gap,
            body,
            gap,
            Row(
              children: <Widget>[
                Expanded(
                  child: SizedBox(
                    height: 40.h,
                    child: OutlinedButton(
                      onPressed: () => Navigator.of(context).pop(),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.secondary,
                        side: const BorderSide(color: AppColors.secondary),
                        minimumSize: Size(0, 40.h),
                        shape: shape,
                      ),
                      child: Text(
                        context.l10n.cancelButton,
                        style: buttonText.copyWith(fontWeight: FontWeight.w400),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: SizedBox(
                    height: 40.h,
                    child: ElevatedButton(
                      onPressed: onConfirm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: confirmColor,
                        foregroundColor: AppColors.white,
                        disabledBackgroundColor:
                            confirmColor.withValues(alpha: 0.4),
                        disabledForegroundColor: AppColors.white,
                        elevation: 0,
                        minimumSize: Size(0, 40.h),
                        shape: shape,
                      ),
                      child: Text(confirmLabel, style: buttonText),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Returns the chosen order, or null when dismissed.
Future<RequestsSort?> showRequestsSortSheet(
  BuildContext context, {
  required RequestsSort current,
}) {
  final l10n = context.l10n;
  final options = <RequestsSort, String>{
    RequestsSort.newest: l10n.sortNewest,
    RequestsSort.oldest: l10n.sortOldest,
    RequestsSort.highestTotal: l10n.sortHighestTotal,
  };
  return showModalBottomSheet<RequestsSort>(
    context: context,
    backgroundColor: AppColors.white,
    showDragHandle: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
    ),
    builder: (context) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(16.w, 0, 16.w, 8.h),
            child: Text(
              l10n.sortRequestsTitle,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w600,
                color: AppColors.secondary,
              ),
            ),
          ),
          for (final entry in options.entries)
            ListTile(
              title: Text(
                entry.value,
                style: TextStyle(
                  fontSize: 14.sp,
                  fontWeight:
                      entry.key == current ? FontWeight.w600 : FontWeight.w400,
                  color: entry.key == current
                      ? AppColors.primary
                      : AppColors.textPrimary,
                ),
              ),
              trailing: entry.key == current
                  ? const SvgIcon(
                      AssetPaths.reqCheck18,
                      size: 18,
                      color: AppColors.primary,
                    )
                  : null,
              onTap: () => Navigator.of(context).pop(entry.key),
            ),
          SizedBox(height: 8.h),
        ],
      ),
    ),
  );
}
