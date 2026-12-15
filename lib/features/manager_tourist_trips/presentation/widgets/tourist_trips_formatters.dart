import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat, NumberFormat;
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tour_inquiry_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tourist_place_entities.dart';
import 'package:sb_relax_and_travel_seller/l10n/app_localizations.dart';

/// "$12"; cents only when there are any.
String formatTourSymbolPrice(num amount, String currency) =>
    NumberFormat.simpleCurrency(
      locale: 'en',
      name: currency,
      decimalDigits: amount % 1 == 0 ? 0 : 2,
    ).format(amount);

/// "$12 USD".
String formatTourPrice(num amount, String currency) =>
    '${formatTourSymbolPrice(amount, currency)} $currency';

/// "$12 USD", or "Free" for free entry.
String formatPlacePrice(AppLocalizations l10n, TouristPlaceEntity place) =>
    place.isFree
        ? l10n.freeEntryValue
        : formatTourPrice(place.ticketPrice, place.currency);

/// "Dec 9, 2026, 01:55 AM"; "—" when there's no date.
String formatInquiryDateTime(BuildContext context, DateTime? date) =>
    date == null
        ? '—'
        : DateFormat(
            'MMM d, y, hh:mm a',
            Localizations.localeOf(context).toLanguageTag(),
          ).format(date);

/// "2026-12-22"; "—" when there's no date.
String formatTourDay(DateTime? date) =>
    date == null ? '—' : DateFormat('yyyy-MM-dd', 'en').format(date);

String placeCategoryLabel(
  AppLocalizations l10n,
  TouristPlaceCategory category,
) =>
    switch (category) {
      TouristPlaceCategory.mainAttraction => l10n.categoryMainAttraction,
      TouristPlaceCategory.historical => l10n.categoryHistorical,
      TouristPlaceCategory.nature => l10n.categoryNature,
    };

/// Short caps tag, e.g. "HISTORICAL".
String placeCategoryTag(AppLocalizations l10n, TouristPlaceCategory category) =>
    switch (category) {
      TouristPlaceCategory.mainAttraction => l10n.categoryMainAttractionTag,
      TouristPlaceCategory.historical => l10n.categoryHistoricalTag,
      TouristPlaceCategory.nature => l10n.categoryNatureTag,
    };

String inquiryStatusLabel(AppLocalizations l10n, TourInquiryStatus status) =>
    switch (status) {
      TourInquiryStatus.pending => l10n.pendingLabel,
      TourInquiryStatus.confirmed => l10n.requestStatusConfirmed,
      TourInquiryStatus.completed => l10n.requestStatusCompleted,
      TourInquiryStatus.cancelled => l10n.requestStatusCancelled,
    };

Color inquiryStatusColor(TourInquiryStatus status) => switch (status) {
      TourInquiryStatus.pending => AppColors.pending,
      TourInquiryStatus.confirmed => AppColors.success,
      TourInquiryStatus.completed => AppColors.primary,
      TourInquiryStatus.cancelled => AppColors.error,
    };

String travellerTypeLabel(AppLocalizations l10n, TravellerType type) =>
    switch (type) {
      TravellerType.adult => l10n.travellerAdult,
      TravellerType.child => l10n.travellerChild,
      TravellerType.infant => l10n.travellerInfant,
    };
