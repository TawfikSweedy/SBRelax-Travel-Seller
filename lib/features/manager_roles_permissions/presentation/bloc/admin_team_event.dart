import 'package:equatable/equatable.dart';

sealed class AdminTeamEvent extends Equatable {
  const AdminTeamEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

final class LoadAdminTeam extends AdminTeamEvent {
  const LoadAdminTeam();
}

/// Pull-to-refresh, and after saving someone's permissions: keeps the
/// list on screen.
final class RefreshAdminTeam extends AdminTeamEvent {
  const RefreshAdminTeam();
}
