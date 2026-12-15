import 'package:intl/intl.dart';
import 'package:sb_relax_and_travel_seller/l10n/app_localizations.dart';

/// "USD 294,096.81"
String formatUsd(AppLocalizations l10n, num amount) =>
    l10n.usdAmount(NumberFormat('#,##0.00', 'en').format(amount));
