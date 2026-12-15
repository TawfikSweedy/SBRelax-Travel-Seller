import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_home/presentation/widgets/usd_format.dart';

/// Today's / this month's profit and total sales.
class ProfitSummary extends StatelessWidget {
  const ProfitSummary({
    required this.todayProfitUsd,
    required this.monthProfitUsd,
    required this.totalSalesUsd,
    super.key,
  });

  final double todayProfitUsd;
  final double monthProfitUsd;
  final double totalSalesUsd;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: _AmountCard(
                label: l10n.todaysProfitLabel,
                value: formatUsd(l10n, todayProfitUsd),
              ),
            ),
            SizedBox(width: 8.w),
            Expanded(
              child: _AmountCard(
                label: l10n.monthProfitLabel,
                value: formatUsd(l10n, monthProfitUsd),
              ),
            ),
          ],
        ),
        SizedBox(height: 8.h),
        _AmountCard(
          label: l10n.totalSalesLabel,
          value: formatUsd(l10n, totalSalesUsd),
          valueColor: AppColors.primary,
        ),
      ],
    );
  }
}

class _AmountCard extends StatelessWidget {
  const _AmountCard({
    required this.label,
    required this.value,
    this.valueColor = AppColors.textPrimary,
  });

  final String label;
  final String value;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsetsDirectional.all(12.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 10.sp,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
              height: 1.2,
            ),
          ),
          SizedBox(height: 4.h),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: valueColor,
                height: 1.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
