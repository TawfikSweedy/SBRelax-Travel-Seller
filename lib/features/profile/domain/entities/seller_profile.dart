import 'package:equatable/equatable.dart';

/// The signed-in seller's account details.
class SellerProfile extends Equatable {
  const SellerProfile({
    required this.fullName,
    required this.email,
    required this.phone,
    required this.companyName,
    required this.role,
    required this.isVerifiedPartner,
    this.memberSince,
  });

  final String fullName;
  final String email;
  final String phone;
  final String companyName;

  /// `agent` or `manager`.
  final String role;
  final bool isVerifiedPartner;
  final DateTime? memberSince;

  /// First letter of the name, for the avatar.
  String get initial {
    final name = fullName.trim();
    if (name.isEmpty) return '?';
    return String.fromCharCode(name.runes.first).toUpperCase();
  }

  SellerProfile copyWith({String? email, String? phone}) {
    return SellerProfile(
      fullName: fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      companyName: companyName,
      role: role,
      isVerifiedPartner: isVerifiedPartner,
      memberSince: memberSince,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        fullName,
        email,
        phone,
        companyName,
        role,
        isVerifiedPartner,
        memberSince,
      ];
}

/// What happened after saving the contact details.
class ProfileUpdateResult extends Equatable {
  const ProfileUpdateResult({
    required this.profile,
    this.pendingEmail,
  });

  /// The profile as saved. The email stays the old one until it is verified.
  final SellerProfile profile;

  /// Set when the new email must be confirmed with a code.
  final String? pendingEmail;

  bool get needsEmailVerification => pendingEmail != null;

  @override
  List<Object?> get props => <Object?>[profile, pendingEmail];
}
