import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/features/manager_roles_permissions/domain/entities/admin_entities.dart';
import 'package:sb_relax_and_travel_seller/l10n/app_localizations.dart';

/// "09 Dec 2026"; a dash when unknown.
String formatAdminDate(DateTime? date, String locale) =>
    date == null ? '—' : DateFormat('dd MMM yyyy', locale).format(date);

String adminRoleLabel(AppLocalizations l10n, AdminRole role) => switch (role) {
      AdminRole.superAdmin => l10n.superAdminRole,
      AdminRole.admin => l10n.roleAdmin,
      AdminRole.user => l10n.roleUser,
    };

Color adminRoleColor(AdminRole role) => switch (role) {
      AdminRole.superAdmin => AppColors.newRequest,
      AdminRole.admin => AppColors.primary,
      AdminRole.user => AppColors.textSecondary,
    };

String accessLevelLabel(AppLocalizations l10n, AccessLevel level) =>
    switch (level) {
      AccessLevel.none => l10n.accessNone,
      AccessLevel.read => l10n.accessRead,
      AccessLevel.write => l10n.accessWrite,
    };

/// Fill of the picked segment, and the text of the page's access tag.
Color accessLevelColor(AccessLevel level) => switch (level) {
      AccessLevel.none => AppColors.error,
      AccessLevel.read => AppColors.pending,
      AccessLevel.write => AppColors.success,
    };

Color accessLevelTint(AccessLevel level) => switch (level) {
      AccessLevel.none => AppColors.error.withValues(alpha: 0.1),
      AccessLevel.read => AppColors.pendingLight,
      AccessLevel.write => AppColors.successLight,
    };

/// Known modules are translated; others keep the API's name.
String moduleLabel(AppLocalizations l10n, ModulePermissionEntity module) =>
    switch (module.key) {
      'dashboard_analytics' => l10n.moduleDashboardAnalytics,
      'flight_bookings' => l10n.moduleFlightBookings,
      'e_visas' => l10n.moduleEVisas,
      'business_setup' => l10n.moduleBusinessSetup,
      'hotel_listings' => l10n.moduleHotelListings,
      'car_listings' => l10n.moduleCarListings,
      'tourist_trips' => l10n.moduleTouristTrips,
      'messages' => l10n.moduleMessages,
      'newsletter' => l10n.moduleNewsletter,
      'audit_logs' => l10n.moduleAuditLogs,
      'roles_permissions' => l10n.moduleRolesPermissions,
      _ => module.name.isEmpty ? module.key : module.name,
    };
