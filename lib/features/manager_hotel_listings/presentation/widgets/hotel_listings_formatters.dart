import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/agent_account_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_hotel_listings/domain/entities/hotel_listing_entities.dart';
import 'package:sb_relax_and_travel_seller/l10n/app_localizations.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/dot_badge.dart';

/// "Dec 10, 2026, 07:05 PM".
String formatReviewDate(BuildContext context, DateTime date) => DateFormat(
      'MMM d, y, hh:mm a',
      Localizations.localeOf(context).toLanguageTag(),
    ).format(date);

/// "$320"; keeps cents only when there are any.
String formatPrice(num amount, String currency) => NumberFormat.simpleCurrency(
      locale: 'en',
      name: currency,
      decimalDigits: amount % 1 == 0 ? 0 : 2,
    ).format(amount);

/// "$320 / night".
String formatPerNight(AppLocalizations l10n, num amount, String currency) =>
    l10n.pricePerNight(formatPrice(amount, currency));

String agentStatusLabel(AppLocalizations l10n, AgentAccountStatus status) =>
    switch (status) {
      AgentAccountStatus.pendingEmail => l10n.agentStatusPendingEmail,
      AgentAccountStatus.pendingReview => l10n.agentStatusPendingReview,
      AgentAccountStatus.active => l10n.agentStatusActive,
      AgentAccountStatus.suspended => l10n.agentStatusSuspended,
      AgentAccountStatus.rejected => l10n.approvalRejected,
    };

String hotelStatusLabel(AppLocalizations l10n, HotelListingStatus status) =>
    switch (status) {
      HotelListingStatus.newSubmission => l10n.hotelStatusNew,
      HotelListingStatus.underReview => l10n.approvalUnderReview,
      HotelListingStatus.approved => l10n.approvalApproved,
      HotelListingStatus.rejected => l10n.approvalRejected,
      HotelListingStatus.archived => l10n.statusArchived,
    };

class AgentStatusBadge extends StatelessWidget {
  const AgentStatusBadge({required this.status, super.key});

  final AgentAccountStatus status;

  @override
  Widget build(BuildContext context) {
    final (color, background) = switch (status) {
      AgentAccountStatus.pendingEmail => (
          AppColors.pending,
          AppColors.pendingLight,
        ),
      AgentAccountStatus.pendingReview => (
          AppColors.newRequest,
          AppColors.newRequestLight,
        ),
      AgentAccountStatus.active => (AppColors.success, AppColors.successLight),
      AgentAccountStatus.suspended => (
          AppColors.textSecondary,
          AppColors.neutralBadge,
        ),
      AgentAccountStatus.rejected => (AppColors.error, AppColors.errorLight),
    };
    return DotBadge(
      label: agentStatusLabel(context.l10n, status),
      color: color,
      background: background,
    );
  }
}

class HotelStatusBadge extends StatelessWidget {
  const HotelStatusBadge({required this.status, super.key});

  final HotelListingStatus status;

  @override
  Widget build(BuildContext context) {
    final (color, background) = switch (status) {
      HotelListingStatus.newSubmission => (
          AppColors.newRequest,
          AppColors.newRequestLight,
        ),
      HotelListingStatus.underReview => (
          AppColors.pending,
          AppColors.pendingLight,
        ),
      HotelListingStatus.approved => (
          AppColors.success,
          AppColors.successLight
        ),
      HotelListingStatus.rejected => (AppColors.error, AppColors.errorLight),
      HotelListingStatus.archived => (
          AppColors.textSecondary,
          AppColors.neutralBadge,
        ),
    };
    return DotBadge(
      label: hotelStatusLabel(context.l10n, status),
      color: color,
      background: background,
    );
  }
}
