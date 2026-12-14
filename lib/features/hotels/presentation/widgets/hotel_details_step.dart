import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_assets.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/domain/entities/hotel_catalog.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/add_hotel_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/add_hotel_event.dart';
import 'package:sb_relax_and_travel_seller/features/hotels/presentation/bloc/add_hotel_state.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/wizard/wizard_form_widgets.dart';

/// Step 2: pool / beach questions and the facility checklist.
class HotelDetailsStep extends StatelessWidget {
  const HotelDetailsStep({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final bloc = context.read<AddHotelBloc>();

    return BlocBuilder<AddHotelBloc, AddHotelState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            _SectionTitle(l10n.hotelInfoTitle),
            SizedBox(height: 16.h),
            _QuestionRow(
              label: l10n.poolLabel,
              options: <Widget>[
                FormCheckbox(
                  label: l10n.poolPrivate,
                  value: state.hasFacility(HotelFacilityIds.privatePool),
                  onChanged: () => bloc.add(
                    const AddHotelFacilityToggled(
                      HotelFacilityIds.privatePool,
                    ),
                  ),
                ),
                FormCheckbox(
                  label: l10n.poolOutdoor,
                  value: state.hasFacility(HotelFacilityIds.outdoorPool),
                  onChanged: () => bloc.add(
                    const AddHotelFacilityToggled(
                      HotelFacilityIds.outdoorPool,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            _YesNoRow(
              label: l10n.beachfrontLabel,
              value: state.hasBeachfront,
              onChanged: (value) =>
                  bloc.add(AddHotelBeachfrontChanged(value: value)),
            ),
            SizedBox(height: 16.h),
            _YesNoRow(
              label: l10n.privateBeachLabel,
              value: state.hasPrivateBeach,
              onChanged: (value) =>
                  bloc.add(AddHotelPrivateBeachChanged(value: value)),
            ),
            SizedBox(height: 16.h),
            _SectionTitle(l10n.facilitiesServicesTitle),
            SizedBox(height: 8.h),
            for (final category in HotelCatalog.facilityCategories) ...<Widget>[
              _FacilityCategoryCard(category: category, state: state),
              SizedBox(height: 8.h),
            ],
          ],
        );
      },
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeight.w600,
        color: AppColors.textPrimary,
      ),
    );
  }
}

class _QuestionRow extends StatelessWidget {
  const _QuestionRow({required this.label, required this.options});

  final String label;
  final List<Widget> options;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeight.w600,
              color: AppColors.secondary,
            ),
          ),
        ),
        for (var i = 0; i < options.length; i++) ...<Widget>[
          if (i > 0) SizedBox(width: 8.w),
          options[i],
        ],
      ],
    );
  }
}

class _YesNoRow extends StatelessWidget {
  const _YesNoRow({
    required this.label,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final bool? value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _QuestionRow(
      label: label,
      options: <Widget>[
        FormRadio(
          label: l10n.yesLabel,
          selected: value ?? false,
          onTap: () => onChanged(true),
        ),
        FormRadio(
          label: l10n.noLabel,
          selected: value == false,
          onTap: () => onChanged(false),
        ),
      ],
    );
  }
}

class _FacilityCategoryCard extends StatefulWidget {
  const _FacilityCategoryCard({required this.category, required this.state});

  final FacilityCategory category;
  final AddHotelState state;

  @override
  State<_FacilityCategoryCard> createState() => _FacilityCategoryCardState();
}

class _FacilityCategoryCardState extends State<_FacilityCategoryCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final language = Localizations.localeOf(context).languageCode;
    final bloc = context.read<AddHotelBloc>();
    final items = widget.category.items;
    final selected = items.where((i) => widget.state.hasFacility(i.id)).length;

    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          InkWell(
            onTap: () => setState(() => _expanded = !_expanded),
            borderRadius: BorderRadius.circular(8.r),
            child: Padding(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: 12.w,
                vertical: 8.h,
              ),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Text(
                      widget.category.name.label(language),
                      style: TextStyle(
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                        height: 1.3,
                        color: AppColors.secondary,
                      ),
                    ),
                  ),
                  if (selected > 0) ...<Widget>[
                    Container(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: 7.w,
                        vertical: 1.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Text(
                        '$selected',
                        style: TextStyle(
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                    SizedBox(width: 8.w),
                  ],
                  AnimatedRotation(
                    turns: _expanded ? 0.5 : 0,
                    duration: const Duration(milliseconds: 200),
                    child: SvgPicture.asset(
                      AssetPaths.hotelsChevronIcon,
                      width: 11.w,
                      height: 6.w,
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (_expanded)
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(12.w, 0, 12.w, 12.h),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final columnWidth = (constraints.maxWidth - 8.w) / 2;
                  return Wrap(
                    spacing: 8.w,
                    runSpacing: 10.h,
                    children: <Widget>[
                      for (final item in items)
                        SizedBox(
                          width: columnWidth,
                          child: Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: FormCheckbox(
                              label: item.label(language),
                              value: widget.state.hasFacility(item.id),
                              size: 20,
                              fontSize: 12,
                              labelColor: AppColors.textDark,
                              onChanged: () =>
                                  bloc.add(AddHotelFacilityToggled(item.id)),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}
