import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/entities/auth_session_entity.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => const <Object?>[];
}

class AuthInitial extends AuthState {
  const AuthInitial();
}

class AuthLoading extends AuthState {
  const AuthLoading();
}

class AuthAuthenticated extends AuthState {
  const AuthAuthenticated(this.session);

  final AuthSessionEntity session;

  @override
  List<Object?> get props => <Object?>[session];
}

class AuthSignUpSuccess extends AuthState {
  const AuthSignUpSuccess({required this.email});

  final String email;

  @override
  List<Object?> get props => <Object?>[email];
}

class AuthOtpResent extends AuthState {
  const AuthOtpResent();
}

class AuthForgotPasswordCodeSent extends AuthState {
  const AuthForgotPasswordCodeSent({required this.email});

  final String email;

  @override
  List<Object?> get props => <Object?>[email];
}

class AuthResetCodeVerified extends AuthState {
  const AuthResetCodeVerified({
    required this.email,
    required this.code,
  });

  final String email;
  final String code;

  @override
  List<Object?> get props => <Object?>[email, code];
}

class AuthPasswordResetSuccess extends AuthState {
  const AuthPasswordResetSuccess();
}

class AuthError extends AuthState {
  const AuthError({required this.message});

  final String message;

  @override
  List<Object?> get props => <Object?>[message];
}
