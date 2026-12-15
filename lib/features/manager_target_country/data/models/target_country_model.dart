import 'package:sb_relax_and_travel_seller/features/manager_target_country/domain/entities/target_country_entity.dart';

class TargetCountryModel extends TargetCountryEntity {
  const TargetCountryModel({required super.code, required super.name});

  factory TargetCountryModel.fromJson(Map<String, dynamic> json) {
    final code = (json['code'] ?? json['iso'] ?? '').toString().toUpperCase();
    final name = (json['name'] ?? '').toString();
    return TargetCountryModel(code: code, name: name.isEmpty ? code : name);
  }
}

/// Accepts a bare list or `{countries: [...]}`; drops rows without a code.
List<TargetCountryModel> targetCountriesFromJson(dynamic data) {
  final list = data is Map<String, dynamic> ? data['countries'] : data;
  if (list is! List) return const <TargetCountryModel>[];
  return list
      .whereType<Map<String, dynamic>>()
      .map(TargetCountryModel.fromJson)
      .where((c) => c.code.isNotEmpty)
      .toList();
}
