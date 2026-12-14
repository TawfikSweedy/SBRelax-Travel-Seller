import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/usecases/forgot_password_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/usecases/resend_otp_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/usecases/sign_up_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/usecases/verify_reset_code_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/auth/presentation/bloc/auth_event.dart';
import 'package:sb_relax_and_travel_seller/features/auth/presentation/bloc/auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required SignInUseCase signInUseCase,
    required SignUpUseCase signUpUseCase,
    required VerifyOtpUseCase verifyOtpUseCase,
    required ResendOtpUseCase resendOtpUseCase,
    required ForgotPasswordUseCase forgotPasswordUseCase,
    required VerifyResetCodeUseCase verifyResetCodeUseCase,
    required ResetPasswordUseCase resetPasswordUseCase,
  })  : _signInUseCase = signInUseCase,
        _signUpUseCase = signUpUseCase,
        _verifyOtpUseCase = verifyOtpUseCase,
        _resendOtpUseCase = resendOtpUseCase,
        _forgotPasswordUseCase = forgotPasswordUseCase,
        _verifyResetCodeUseCase = verifyResetCodeUseCase,
        _resetPasswordUseCase = resetPasswordUseCase,
        super(const AuthInitial()) {
    on<SignInSubmitted>(_onSignInSubmitted, transformer: droppable());
    on<SignUpSubmitted>(_onSignUpSubmitted, transformer: droppable());
    on<VerifyOtpSubmitted>(_onVerifyOtpSubmitted, transformer: droppable());
    on<ResendOtpRequested>(_onResendOtpRequested, transformer: droppable());
    on<ForgotPasswordSubmitted>(
      _onForgotPasswordSubmitted,
      transformer: droppable(),
    );
    on<VerifyResetCodeSubmitted>(
      _onVerifyResetCodeSubmitted,
      transformer: droppable(),
    );
    on<ResetPasswordSubmitted>(
      _onResetPasswordSubmitted,
      transformer: droppable(),
    );
    on<ClearAuthError>((_, emit) => emit(const AuthInitial()));
  }

  final SignInUseCase _signInUseCase;
  final SignUpUseCase _signUpUseCase;
  final VerifyOtpUseCase _verifyOtpUseCase;
  final ResendOtpUseCase _resendOtpUseCase;
  final ForgotPasswordUseCase _forgotPasswordUseCase;
  final VerifyResetCodeUseCase _verifyResetCodeUseCase;
  final ResetPasswordUseCase _resetPasswordUseCase;

  Future<void> _onSignInSubmitted(
    SignInSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _signInUseCase(
      email: event.email,
      password: event.password,
      role: event.role,
    );
    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (session) => emit(AuthAuthenticated(session)),
    );
  }

  Future<void> _onSignUpSubmitted(
    SignUpSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _signUpUseCase(
      firstName: event.firstName,
      lastName: event.lastName,
      companyName: event.companyName,
      phone: event.phone,
      email: event.email,
      password: event.password,
      role: event.role,
    );
    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (_) => emit(AuthSignUpSuccess(email: event.email)),
    );
  }

  Future<void> _onVerifyOtpSubmitted(
    VerifyOtpSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _verifyOtpUseCase(
      email: event.email,
      code: event.code,
    );
    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (session) => emit(AuthAuthenticated(session)),
    );
  }

  Future<void> _onResendOtpRequested(
    ResendOtpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _resendOtpUseCase(email: event.email);
    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (_) => emit(const AuthOtpResent()),
    );
  }

  Future<void> _onForgotPasswordSubmitted(
    ForgotPasswordSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _forgotPasswordUseCase(email: event.email);
    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (_) => emit(AuthForgotPasswordCodeSent(email: event.email)),
    );
  }

  Future<void> _onVerifyResetCodeSubmitted(
    VerifyResetCodeSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _verifyResetCodeUseCase(
      email: event.email,
      code: event.code,
    );
    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (_) => emit(AuthResetCodeVerified(email: event.email, code: event.code)),
    );
  }

  Future<void> _onResetPasswordSubmitted(
    ResetPasswordSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    final result = await _resetPasswordUseCase(
      email: event.email,
      code: event.code,
      newPassword: event.newPassword,
    );
    result.fold(
      (failure) => emit(AuthError(message: failure.message)),
      (_) => emit(const AuthPasswordResetSuccess()),
    );
  }
}
