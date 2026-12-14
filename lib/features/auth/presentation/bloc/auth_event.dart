import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

class SignInSubmitted extends AuthEvent {
  const SignInSubmitted({
    required this.email,
    required this.password,
    required this.role,
  });

  final String email;
  final String password;
  final String role;

  @override
  List<Object?> get props => <Object?>[email, password, role];
}

class SignUpSubmitted extends AuthEvent {
  const SignUpSubmitted({
    required this.firstName,
    required this.lastName,
    required this.companyName,
    required this.phone,
    required this.email,
    required this.password,
    required this.role,
  });

  final String firstName;
  final String lastName;
  final String companyName;
  final String phone;
  final String email;
  final String password;
  final String role;

  @override
  List<Object?> get props => <Object?>[
        firstName,
        lastName,
        companyName,
        phone,
        email,
        password,
        role,
      ];
}

class VerifyOtpSubmitted extends AuthEvent {
  const VerifyOtpSubmitted({
    required this.email,
    required this.code,
  });

  final String email;
  final String code;

  @override
  List<Object?> get props => <Object?>[email, code];
}

class ResendOtpRequested extends AuthEvent {
  const ResendOtpRequested({required this.email});

  final String email;

  @override
  List<Object?> get props => <Object?>[email];
}

class ForgotPasswordSubmitted extends AuthEvent {
  const ForgotPasswordSubmitted({required this.email});

  final String email;

  @override
  List<Object?> get props => <Object?>[email];
}

class VerifyResetCodeSubmitted extends AuthEvent {
  const VerifyResetCodeSubmitted({
    required this.email,
    required this.code,
  });

  final String email;
  final String code;

  @override
  List<Object?> get props => <Object?>[email, code];
}

class ResetPasswordSubmitted extends AuthEvent {
  const ResetPasswordSubmitted({
    required this.email,
    required this.code,
    required this.newPassword,
  });

  final String email;
  final String code;
  final String newPassword;

  @override
  List<Object?> get props => <Object?>[email, code, newPassword];
}

class ClearAuthError extends AuthEvent {
  const ClearAuthError();
}
