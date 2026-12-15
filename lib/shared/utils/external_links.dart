import 'package:flutter/material.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:url_launcher/url_launcher.dart';

/// Opens [uri] outside the app; a SnackBar says when it can't.
Future<void> openExternal(BuildContext context, Uri uri) async {
  final messenger = ScaffoldMessenger.of(context);
  final message = context.l10n.openLinkError;
  var opened = false;
  try {
    opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
  } on Exception {
    opened = false;
  }
  if (!opened) {
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }
}

String _dialable(String phone) => phone.replaceAll(RegExp('[^0-9+]'), '');

/// `tel:` link for [phone], ignoring spaces and dashes.
Uri phoneUri(String phone) => Uri(scheme: 'tel', path: _dialable(phone));

/// WhatsApp chat link for [phone].
Uri whatsAppUri(String phone) =>
    Uri.https('wa.me', '/${_dialable(phone).replaceAll('+', '')}');

/// `mailto:` link for [email], with an optional [subject].
Uri emailUri(String email, {String? subject}) => Uri(
      scheme: 'mailto',
      path: email,
      // Spaces must be %20: mail apps show the `+` of queryParameters.
      query: subject == null ? null : 'subject=${Uri.encodeComponent(subject)}',
    );
