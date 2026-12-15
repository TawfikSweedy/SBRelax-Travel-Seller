import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sb_relax_and_travel_seller/core/constants/app_colors.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/domain/entities/tourist_place_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/bloc/tourist_trips_state.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/tourist_place_card.dart';
import 'package:sb_relax_and_travel_seller/features/manager_tourist_trips/presentation/widgets/tourist_trips_formatters.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/review_card_parts.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/selectable_pill_chip.dart';
import 'package:sb_relax_and_travel_seller/shared/widgets/stat_count_tile.dart';

/// Gray one-line intro under the tabs.
class TripsTabSubtitle extends StatelessWidget {
  const TripsTabSubtitle(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 12.sp,
        color: AppColors.textSecondary,
        height: 1.2,
      ),
    );
  }
}

/// Wrapped row of [SelectablePillChip]s.
class TripsChipWrap extends StatelessWidget {
  const TripsChipWrap({required this.chips, super.key});

  final List<SelectablePillChip> chips;

  @override
  Widget build(BuildContext context) {
    return Wrap(spacing: 8.w, runSpacing: 8.h, children: chips);
  }
}

/// "Tourist Places & Trips": stats, filters and the directory.
class TouristPlacesTabBody extends StatelessWidget {
  const TouristPlacesTabBody({
    required this.state,
    required this.onCountryChanged,
    required this.onCategoryChanged,
    required this.onFilterChanged,
    required this.onActiveChanged,
    required this.onView,
    required this.onDelete,
    super.key,
  });

  final TouristTripsState state;
  final ValueChanged<String?> onCountryChanged;
  final ValueChanged<TouristPlaceCategory?> onCategoryChanged;
  final ValueChanged<PlaceFilter> onFilterChanged;
  final void Function(TouristPlaceEntity place, bool isActive) onActiveChanged;
  final ValueChanged<TouristPlaceEntity> onView;
  final ValueChanged<TouristPlaceEntity> onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final overview = state.places!;
    final visible = state.visiblePlaces;
    final gap = SizedBox(height: 16.h);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        TripsTabSubtitle(l10n.touristPlacesSubtitle),
        gap,
        StatCountTileRow(
          start: StatCountTile(
            label: l10n.statTotalPlaces,
            value: overview.places.length,
            color: AppColors.secondary,
          ),
          end: StatCountTile(
            label: l10n.statActiveCountries,
            value: overview.countries.length,
            color: AppColors.primary,
          ),
        ),
        SizedBox(height: 8.h),
        StatCountTileRow(
          start: StatCountTile(
            label: l10n.statFeaturedSpots,
            value: overview.featuredCount,
            color: AppColors.featured,
          ),
          end: StatCountTile(
            label: l10n.statFreeEntry,
            value: overview.freeEntryCount,
            color: AppColors.textSecondary,
          ),
        ),
        gap,
        Text(
          l10n.countryCategoriesTitle,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
            height: 1.2,
          ),
        ),
        SizedBox(height: 2.h),
        TripsTabSubtitle(l10n.countryCategoriesHint),
        gap,
        TripsChipWrap(
          chips: <SelectablePillChip>[
            SelectablePillChip(
              label: l10n.allCountriesCount(overview.places.length),
              isSelected: state.country == null,
              onTap: () => onCountryChanged(null),
            ),
            for (final country in overview.countries)
              SelectablePillChip(
                label: l10n.countryWithCount(
                  country,
                  overview.placesIn(country),
                ),
                isSelected: state.country == country,
                onTap: () => onCountryChanged(country),
              ),
          ],
        ),
        gap,
        TripsChipWrap(
          chips: <SelectablePillChip>[
            SelectablePillChip(
              label: l10n.allCategoriesChip,
              isSelected: state.category == null,
              onTap: () => onCategoryChanged(null),
            ),
            for (final category in TouristPlaceCategory.values)
              SelectablePillChip(
                label: placeCategoryLabel(l10n, category),
                isSelected: state.category == category,
                onTap: () => onCategoryChanged(category),
              ),
          ],
        ),
        gap,
        TitleCountRow(
          title: l10n.placesDirectoryTitle,
          count: l10n.placesCount(visible.length),
        ),
        gap,
        TripsChipWrap(
          chips: <SelectablePillChip>[
            for (final (filter, label) in <(PlaceFilter, String)>[
              (PlaceFilter.all, l10n.filterAll),
              (PlaceFilter.active, l10n.statusActive),
              (PlaceFilter.featured, l10n.featuredChip),
              (PlaceFilter.inactive, l10n.statusInactive),
            ])
              SelectablePillChip(
                label: label,
                isSelected: state.placeFilter == filter,
                onTap: () => onFilterChanged(filter),
              ),
          ],
        ),
        if (visible.isEmpty)
          const NothingToReviewText()
        else
          for (final place in visible) ...<Widget>[
            gap,
            TouristPlaceCard(
              place: place,
              isBusy: state.busyIds.contains(place.id),
              onActiveChanged: (isActive) => onActiveChanged(place, isActive),
              onView: () => onView(place),
              onDelete: () => onDelete(place),
            ),
          ],
      ],
    );
  }
}
