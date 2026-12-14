import 'dart:io';

import 'package:flutter/material.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';

/// Shows a listing photo on a neutral backdrop.
///
/// URLs load from the network and `assets/` paths from the bundle; any other
/// path is a file picked on this device (e.g. a photo not uploaded yet).
class ListingImage extends StatelessWidget {
  const ListingImage({
    required this.path,
    required this.isLocalAsset,
    super.key,
  });

  final String path;

  /// Hint for paths that don't say where they live.
  final bool isLocalAsset;

  @override
  Widget build(BuildContext context) {
    const empty = SizedBox.expand();
    Widget error(BuildContext _, Object __, StackTrace? ___) => empty;

    final Widget image;
    if (path.isEmpty) {
      image = empty;
    } else if (path.startsWith('http://') || path.startsWith('https://')) {
      image = Image.network(
        path,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: error,
      );
    } else if (path.startsWith('assets/') || (isLocalAsset && !_isFile)) {
      image = Image.asset(
        path,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: error,
      );
    } else {
      image = Image.file(
        File(path),
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: error,
      );
    }

    return ColoredBox(color: AppColors.imagePlaceholder, child: image);
  }

  bool get _isFile => path.startsWith('/') || path.contains(r':\');
}
