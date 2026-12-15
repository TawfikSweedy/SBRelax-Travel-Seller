import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_target_country/domain/entities/target_country_entity.dart';

enum TargetCountriesStatus { initial, loading, loaded, failure }

class TargetCountryState extends Equatable {
  const TargetCountryState({
    this.status = TargetCountriesStatus.initial,
    this.countries = const <TargetCountryEntity>[],
    this.selectedCode,
    this.errorMessage,
  });

  final TargetCountriesStatus status;
  final List<TargetCountryEntity> countries;

  /// `null` is "All countries".
  final String? selectedCode;
  final String? errorMessage;

  TargetCountryEntity? get selected {
    for (final c in countries) {
      if (c.code == selectedCode) return c;
    }
    return null;
  }

  TargetCountryState copyWith({
    TargetCountriesStatus? status,
    List<TargetCountryEntity>? countries,
    String? Function()? selectedCode,
    String? Function()? errorMessage,
  }) =>
      TargetCountryState(
        status: status ?? this.status,
        countries: countries ?? this.countries,
        selectedCode: selectedCode != null ? selectedCode() : this.selectedCode,
        errorMessage: errorMessage != null ? errorMessage() : this.errorMessage,
      );

  @override
  List<Object?> get props =>
      <Object?>[status, countries, selectedCode, errorMessage];
}
