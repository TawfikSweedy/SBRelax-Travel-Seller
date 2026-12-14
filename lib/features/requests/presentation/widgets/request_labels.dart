import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/car_rental_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/seller_request.dart';
import 'package:sb_relax_and_travel_seller/l10n/app_localizations.dart';

/// Chips shown on each tab, in order (null is "All").
List<RequestStatus> requestFilterOrder(RequestKind kind) => <RequestStatus>[
      RequestStatus.pending,
      if (kind == RequestKind.hotel)
        RequestStatus.contacted
      else
        RequestStatus.underReview,
      RequestStatus.confirmed,
      RequestStatus.rejected,
      RequestStatus.cancelled,
      RequestStatus.completed,
    ];

extension RequestStatusLabels on RequestStatus {
  /// Text of the badge on a card.
  String badge(AppLocalizations l10n) => switch (this) {
        RequestStatus.pending => l10n.requestStatusNew,
        RequestStatus.contacted => l10n.requestStatusContacted,
        RequestStatus.underReview => l10n.statusUnderReview,
        RequestStatus.confirmed => l10n.requestStatusConfirmed,
        RequestStatus.rejected => l10n.statusRejected,
        RequestStatus.cancelled => l10n.requestStatusCancelled,
        RequestStatus.completed => l10n.requestStatusCompleted,
      };

  /// Text of the filter chip on the [kind] tab.
  String filter(AppLocalizations l10n, RequestKind kind) =>
      kind == RequestKind.hotel
          ? switch (this) {
              RequestStatus.pending => l10n.hotelFilterPending,
              RequestStatus.contacted => l10n.hotelFilterContacted,
              RequestStatus.confirmed => l10n.hotelFilterConfirmed,
              RequestStatus.cancelled => l10n.hotelFilterCancelled,
              RequestStatus.completed => l10n.hotelFilterCompleted,
              _ => badge(l10n),
            }
          : switch (this) {
              RequestStatus.pending => l10n.carFilterPending,
              _ => badge(l10n),
            };

  Color get color => switch (this) {
        RequestStatus.pending => AppColors.newRequest,
        RequestStatus.contacted => AppColors.primary,
        RequestStatus.underReview => AppColors.pending,
        RequestStatus.confirmed => AppColors.success,
        RequestStatus.rejected => AppColors.error,
        RequestStatus.cancelled => AppColors.textSecondary,
        RequestStatus.completed => AppColors.secondary,
      };

  /// Badge background.
  Color get lightColor => switch (this) {
        RequestStatus.pending => AppColors.newRequestLight,
        RequestStatus.contacted => AppColors.primaryLight,
        RequestStatus.underReview => AppColors.pendingLight,
        RequestStatus.confirmed => AppColors.successLight,
        RequestStatus.rejected => AppColors.errorLight,
        RequestStatus.cancelled => AppColors.segmentTrack,
        RequestStatus.completed => AppColors.border,
      };
}

extension CarHandoverLabel on CarHandover {
  String label(AppLocalizations l10n) => switch (this) {
        CarHandover.airport => l10n.handoverAirport,
        CarHandover.branch => l10n.handoverBranch,
        CarHandover.delivery => l10n.handoverDelivery,
      };
}

/// "$1,280" (always Latin digits, like the rest of the app's prices).
String formatMoney(num value) =>
    '\$${NumberFormat('#,##0.##', 'en').format(value)}';

/// "10 min ago", "Yesterday", "3 days ago"...
String formatTimeAgo(AppLocalizations l10n, DateTime time, {DateTime? now}) {
  final current = now ?? DateTime.now();
  final diff = current.difference(time);
  if (diff.inMinutes < 1) return l10n.timeJustNow;
  if (diff.inHours < 1) return l10n.minutesAgo(diff.inMinutes);
  final today = DateTime(current.year, current.month, current.day);
  final day = DateTime(time.year, time.month, time.day);
  final days = today.difference(day).inDays;
  if (days == 0) return l10n.hoursAgo(diff.inHours);
  if (days == 1) return l10n.timeYesterday;
  return l10n.daysAgo(days);
}

/// "12 Dec".
String formatShortDate(BuildContext context, DateTime date) =>
    DateFormat('dd MMM', _locale(context)).format(date);

/// "Fri, 12 Dec 2026".
String formatLongDate(BuildContext context, DateTime date) =>
    DateFormat('EEE, d MMM y', _locale(context)).format(date);

/// "Sun, 14 Dec · 10:00 AM".
String formatDateTime(BuildContext context, DateTime date) {
  final locale = _locale(context);
  return '${DateFormat('EEE, d MMM', locale).format(date)} · '
      '${DateFormat.jm(locale).format(date)}';
}

/// "12 Dec → 15 Dec".
String formatDateRange(BuildContext context, SellerRequest request) =>
    '${formatShortDate(context, request.startDate)} → '
    '${formatShortDate(context, request.endDate)}';

/// "12 – 15 Dec" for one month, else "28 Dec – 02 Jan".
String formatCompactRange(BuildContext context, SellerRequest request) {
  final start = request.startDate;
  final end = request.endDate;
  if (start.year == end.year && start.month == end.month) {
    return '${start.day} – ${formatShortDate(context, end)}';
  }
  return '${formatShortDate(context, start)} – '
      '${formatShortDate(context, end)}';
}

/// "3 nights" for a stay, "3 days" for a rental.
String formatDuration(AppLocalizations l10n, SellerRequest request) =>
    request.kind == RequestKind.hotel
        ? l10n.nightsCount(request.duration)
        : l10n.daysCount(request.duration);

/// "1.2 MB", "860 KB".
String formatFileSize(int bytes) {
  if (bytes >= 1024 * 1024) {
    return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }
  return '${(bytes / 1024).round()} KB';
}

String _locale(BuildContext context) =>
    Localizations.localeOf(context).toLanguageTag();
