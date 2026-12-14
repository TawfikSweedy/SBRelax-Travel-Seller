import 'package:flutter/material.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_buttons.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/svg_icon.dart';

/// The design's 24px back chevron; flips in right-to-left layouts.
class AppBackButton extends StatelessWidget {
  const AppBackButton({
    super.key,
    this.onPressed,
    this.color = AppColors.black,
  });

  final VoidCallback? onPressed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onPressed ?? () => Navigator.of(context).maybePop(),
      icon: DirectionalIcon(
        child: SvgIcon(AssetPaths.back24, size: 24, color: color),
      ),
      tooltip: MaterialLocalizations.of(context).backButtonTooltip,
    );
  }
}
