import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/contact_message.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

/// Shows the loader only the first time; later loads refresh in place.
class LoadProfile extends ProfileEvent {
  const LoadProfile();
}

class RefreshProfile extends ProfileEvent {
  const RefreshProfile();
}

class SaveContactRequested extends ProfileEvent {
  const SaveContactRequested({required this.email, required this.phone});

  final String email;
  final String phone;

  @override
  List<Object?> get props => <Object?>[email, phone];
}

class VerifyEmailRequested extends ProfileEvent {
  const VerifyEmailRequested(this.code);

  final String code;

  @override
  List<Object?> get props => <Object?>[code];
}

class ResendEmailCodeRequested extends ProfileEvent {
  const ResendEmailCodeRequested();
}

/// Drops the unverified email; the old one stays.
class EmailChangeCancelled extends ProfileEvent {
  const EmailChangeCancelled();
}

class ChangePasswordRequested extends ProfileEvent {
  const ChangePasswordRequested({
    required this.currentPassword,
    required this.newPassword,
  });

  final String currentPassword;
  final String newPassword;

  @override
  List<Object?> get props => <Object?>[currentPassword, newPassword];
}

class ContactMessageSubmitted extends ProfileEvent {
  const ContactMessageSubmitted(this.message);

  final ContactMessage message;

  @override
  List<Object?> get props => <Object?>[message];
}

class SignOutRequested extends ProfileEvent {
  const SignOutRequested();
}
