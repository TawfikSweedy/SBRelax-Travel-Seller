import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';

sealed class BusinessSetupsEvent extends Equatable {
  const BusinessSetupsEvent();

  @override
  List<Object?> get props => <Object?>[];
}

final class LoadBusinessSetups extends BusinessSetupsEvent {
  const LoadBusinessSetups();
}

/// Reloads without hiding the list already on screen.
final class RefreshBusinessSetups extends BusinessSetupsEvent {
  const RefreshBusinessSetups();
}

final class BusinessSetupsStatusFilterChanged extends BusinessSetupsEvent {
  const BusinessSetupsStatusFilterChanged(this.status);

  /// `null` shows every status.
  final ApprovalStatus? status;

  @override
  List<Object?> get props => <Object?>[status];
}
