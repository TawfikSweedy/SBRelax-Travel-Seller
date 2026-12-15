import 'package:equatable/equatable.dart';

sealed class TargetCountryEvent extends Equatable {
  const TargetCountryEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

final class LoadTargetCountries extends TargetCountryEvent {
  const LoadTargetCountries();
}

/// `null` goes back to every country.
final class TargetCountrySelected extends TargetCountryEvent {
  const TargetCountrySelected(this.code);

  final String? code;

  @override
  List<Object?> get props => <Object?>[code];
}
