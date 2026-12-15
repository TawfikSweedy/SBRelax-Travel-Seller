import 'package:equatable/equatable.dart';

enum AgentAccountStatus {
  /// Registered but hasn't verified their email yet.
  pendingEmail,

  /// Email verified, waiting for an admin.
  pendingReview,
  active,
  suspended,
  rejected,
}

enum AgentDecision { approve, suspend, returnUnderReview, reject }

/// An agent (hotel owner) account that registered on the seller app.
class AgentAccountEntity extends Equatable {
  const AgentAccountEntity({
    required this.id,
    required this.name,
    required this.companyName,
    required this.email,
    required this.phone,
    required this.emailVerified,
    required this.registeredAt,
    required this.status,
    this.adminNotes = '',
  });

  final String id;
  final String name;
  final String companyName;
  final String email;
  final String phone;
  final bool emailVerified;
  final DateTime registeredAt;
  final AgentAccountStatus status;
  final String adminNotes;

  bool get isAwaitingReview =>
      status == AgentAccountStatus.pendingEmail ||
      status == AgentAccountStatus.pendingReview;

  @override
  List<Object?> get props => <Object?>[
        id,
        name,
        companyName,
        email,
        phone,
        emailVerified,
        registeredAt,
        status,
        adminNotes,
      ];
}

/// Agent Accounts tab: counts plus the accounts waiting for review.
class AgentAccountsOverviewEntity extends Equatable {
  const AgentAccountsOverviewEntity({
    required this.newApplications,
    required this.approvedActive,
    required this.rejected,
    required this.total,
    required this.pendingAccounts,
  });

  final int newApplications;
  final int approvedActive;
  final int rejected;
  final int total;
  final List<AgentAccountEntity> pendingAccounts;

  @override
  List<Object?> get props => <Object?>[
        newApplications,
        approvedActive,
        rejected,
        total,
        pendingAccounts,
      ];
}
