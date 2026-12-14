import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/entities/auth_session_entity.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/entities/user_entity.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/usecases/forgot_password_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/usecases/resend_otp_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/usecases/reset_password_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/usecases/sign_in_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/usecases/sign_up_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/usecases/verify_otp_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/auth/domain/usecases/verify_reset_code_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/auth/presentation/bloc/auth_event.dart';
import 'package:sb_relax_and_travel_seller/features/auth/presentation/bloc/auth_state.dart';

class MockSignInUseCase extends Mock implements SignInUseCase {}

class MockSignUpUseCase extends Mock implements SignUpUseCase {}

class MockVerifyOtpUseCase extends Mock implements VerifyOtpUseCase {}

class MockResendOtpUseCase extends Mock implements ResendOtpUseCase {}

class MockForgotPasswordUseCase extends Mock implements ForgotPasswordUseCase {}

class MockVerifyResetCodeUseCase extends Mock
    implements VerifyResetCodeUseCase {}

class MockResetPasswordUseCase extends Mock implements ResetPasswordUseCase {}

void main() {
  late MockSignInUseCase signInUseCase;
  late MockSignUpUseCase signUpUseCase;
  late MockVerifyOtpUseCase verifyOtpUseCase;
  late MockResendOtpUseCase resendOtpUseCase;
  late MockForgotPasswordUseCase forgotPasswordUseCase;
  late MockVerifyResetCodeUseCase verifyResetCodeUseCase;
  late MockResetPasswordUseCase resetPasswordUseCase;

  const session = AuthSessionEntity(
    accessToken: 'access-123',
    refreshToken: 'refresh-456',
    user: UserEntity(
      id: '1',
      firstName: 'Yousef',
      lastName: 'Ali',
      email: 'yousef@example.com',
      role: 'agent',
    ),
  );

  setUp(() {
    signInUseCase = MockSignInUseCase();
    signUpUseCase = MockSignUpUseCase();
    verifyOtpUseCase = MockVerifyOtpUseCase();
    resendOtpUseCase = MockResendOtpUseCase();
    forgotPasswordUseCase = MockForgotPasswordUseCase();
    verifyResetCodeUseCase = MockVerifyResetCodeUseCase();
    resetPasswordUseCase = MockResetPasswordUseCase();
  });

  AuthBloc buildBloc() => AuthBloc(
        signInUseCase: signInUseCase,
        signUpUseCase: signUpUseCase,
        verifyOtpUseCase: verifyOtpUseCase,
        resendOtpUseCase: resendOtpUseCase,
        forgotPasswordUseCase: forgotPasswordUseCase,
        verifyResetCodeUseCase: verifyResetCodeUseCase,
        resetPasswordUseCase: resetPasswordUseCase,
      );

  group('AuthBloc', () {
    blocTest<AuthBloc, AuthState>(
      'emits [AuthLoading, AuthAuthenticated] when SignInSubmitted succeeds',
      build: () {
        when(
          () => signInUseCase(
            email: 'yousef@example.com',
            password: 'password',
            role: 'agent',
          ),
        ).thenAnswer((_) async => const Success<AuthSessionEntity>(session));
        return buildBloc();
      },
      act: (bloc) => bloc.add(
        const SignInSubmitted(
          email: 'yousef@example.com',
          password: 'password',
          role: 'agent',
        ),
      ),
      expect: () => const <AuthState>[
        AuthLoading(),
        AuthAuthenticated(session),
      ],
    );

    blocTest<AuthBloc, AuthState>(
      'emits [AuthLoading, AuthError] when SignInSubmitted fails',
      build: () {
        when(
          () => signInUseCase(
            email: 'yousef@example.com',
            password: 'wrong',
            role: 'agent',
          ),
        ).thenAnswer(
          (_) async => const Error<AuthSessionEntity>(
            ServerFailure(message: 'Invalid credentials'),
          ),
        );
        return buildBloc();
      },
      act: (bloc) => bloc.add(
        const SignInSubmitted(
          email: 'yousef@example.com',
          password: 'wrong',
          role: 'agent',
        ),
      ),
      expect: () => const <AuthState>[
        AuthLoading(),
        AuthError(message: 'Invalid credentials'),
      ],
    );
  });
}
