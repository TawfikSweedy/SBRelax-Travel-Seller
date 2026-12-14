import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/listing/listing_card.dart';

/// "$95 / Day". The card uses navy + gray, the details page one accent color.
class CarPriceText extends StatelessWidget {
  const CarPriceText({
    required this.price,
    super.key,
    this.large = false,
  });

  final num price;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final amountColor = large ? AppColors.priceAccent : AppColors.secondary;
    final suffixColor = large ? AppColors.priceAccent : AppColors.textSecondary;

    return Text.rich(
      TextSpan(
        style: const TextStyle(fontWeight: FontWeight.w600, height: 1.2),
        children: <InlineSpan>[
          TextSpan(
            text: '\$${formatListingPrice(price)}',
            style:
                TextStyle(fontSize: (large ? 18 : 16).sp, color: amountColor),
          ),
          TextSpan(
            text: context.l10n.perDaySuffix,
            style: TextStyle(
              fontSize: (large ? 18 : 12).sp,
              fontWeight: large ? FontWeight.w600 : FontWeight.w400,
              color: suffixColor,
            ),
          ),
        ],
      ),
    );
  }
}
