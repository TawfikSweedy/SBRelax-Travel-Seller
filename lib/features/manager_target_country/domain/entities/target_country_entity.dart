import 'package:equatable/equatable.dart';

/// A country the Manager app can be narrowed to.
class TargetCountryEntity extends Equatable {
  const TargetCountryEntity({required this.code, required this.name});

  /// ISO code sent to the API, e.g. "OM".
  final String code;
  final String name;

  @override
  List<Object?> get props => <Object?>[code, name];
}
