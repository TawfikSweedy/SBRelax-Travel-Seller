import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_flight_bookings/domain/entities/flight_booking_entities.dart';
import 'package:share_plus/share_plus.dart';

/// The bookings as CSV, one row each, with an English header.
String buildFlightBookingsCsv(List<FlightBookingEntity> bookings) {
  String cell(Object? value) {
    final text = value?.toString() ?? '';
    return RegExp(r'[",\n\r]').hasMatch(text)
        ? '"${text.replaceAll('"', '""')}"'
        : text;
  }

  final rows = <List<Object?>>[
    <Object?>[
      'PNR',
      'Status',
      'Customer',
      'Email',
      'E-Ticket',
      'Flight',
      'Origin',
      'Destination',
      'Payment',
      'Amount',
      'Currency',
    ],
    for (final b in bookings)
      <Object?>[
        b.pnr,
        b.status.name.toUpperCase(),
        b.customerName,
        b.customerEmail,
        b.eTicketNumber,
        b.flightNumber,
        b.origin,
        b.destination,
        b.paymentStatus,
        b.totalAmount.toStringAsFixed(2),
        b.currency,
      ],
  ];
  return '${rows.map((row) => row.map(cell).join(',')).join('\r\n')}\r\n';
}

/// Opens the share sheet with the bookings as a .csv file.
Future<void> shareFlightBookingsCsv(
  BuildContext context,
  List<FlightBookingEntity> bookings,
) async {
  final box = context.findRenderObject() as RenderBox?;
  final origin = box == null ? null : box.localToGlobal(Offset.zero) & box.size;
  final date = DateFormat('yyyyMMdd', 'en').format(DateTime.now());
  final name = 'flight_bookings_$date.csv';
  await SharePlus.instance.share(
    ShareParams(
      files: <XFile>[
        XFile.fromData(
          utf8.encode(buildFlightBookingsCsv(bookings)),
          mimeType: 'text/csv',
          name: name,
        ),
      ],
      fileNameOverrides: <String>[name],
      subject: context.l10n.moduleFlightBookings,
      sharePositionOrigin: origin,
    ),
  );
}
