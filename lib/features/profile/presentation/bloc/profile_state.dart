import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/seller_profile.dart';

enum ProfileLoadStatus { initial, loading, loaded, failure }

/// One-shot results the UI reacts to once.
enum ProfileFeedback {
  contactSaved,
  emailVerified,
  codeResent,
  passwordChanged,
  messageSent,
  signedOut,
}

class ProfileState extends Equatable {
  const ProfileState({
    this.status = ProfileLoadStatus.initial,
    this.profile,
    this.isSaving = false,
    this.pendingEmail,
    this.feedback,
    this.error,
    this.verifyError,
  });

  final ProfileLoadStatus status;
  final SellerProfile? profile;
  final bool isSaving;

  /// The new email waiting for its verification code.
  final String? pendingEmail;
  final ProfileFeedback? feedback;
  final String? error;

  /// Shown inside the verify-email dialog.
  final String? verifyError;

  /// Copies the state; [feedback], [error] and [verifyError] are cleared
  /// unless given, so they fire once.
  ProfileState copyWith({
    ProfileLoadStatus? status,
    SellerProfile? profile,
    bool? isSaving,
    String? Function()? pendingEmail,
    ProfileFeedback? feedback,
    String? error,
    String? verifyError,
  }) {
    return ProfileState(
      status: status ?? this.status,
      profile: profile ?? this.profile,
      isSaving: isSaving ?? this.isSaving,
      pendingEmail: pendingEmail != null ? pendingEmail() : this.pendingEmail,
      feedback: feedback,
      error: error,
      verifyError: verifyError,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        status,
        profile,
        isSaving,
        pendingEmail,
        feedback,
        error,
        verifyError,
      ];
}
