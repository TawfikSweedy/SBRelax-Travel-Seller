import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';

sealed class EVisasEvent extends Equatable {
  const EVisasEvent();

  @override
  List<Object?> get props => <Object?>[];
}

final class LoadEVisas extends EVisasEvent {
  const LoadEVisas();
}

/// Reloads without hiding the list already on screen.
final class RefreshEVisas extends EVisasEvent {
  const RefreshEVisas();
}

final class EVisasStatusFilterChanged extends EVisasEvent {
  const EVisasStatusFilterChanged(this.status);

  /// `null` shows every status.
  final ApprovalStatus? status;

  @override
  List<Object?> get props => <Object?>[status];
}
