import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/contact_message.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/notification_preferences.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/seller_profile.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/repositories/profile_repository.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/usecases/profile_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/notification_settings_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/notification_settings_event.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_event.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_state.dart';

class _Repo extends Mock implements ProfileRepository {}

const _message = ContactMessage(
  name: 'Yousef Hassan',
  email: 'design@test.com',
  message: 'Hello',
);
const _badMessage = ContactMessage(
  name: 'Yousef Hassan',
  email: 'design@test.com',
  message: 'Fails',
);

const _profile = SellerProfile(
  fullName: 'Yousef Hassan',
  email: 'design@test.com',
  phone: '+968 9999 9999',
  companyName: 'Hhunters Travel',
  role: 'agent',
  isVerifiedPartner: true,
);

void main() {
  late _Repo repo;

  setUpAll(() {
    registerFallbackValue(const NotificationPreferences());
  });

  setUp(() => repo = _Repo());

  ProfileBloc build() => ProfileBloc(
        getProfileUseCase: GetProfileUseCase(repo),
        updateContactUseCase: UpdateContactUseCase(repo),
        verifyEmailChangeUseCase: VerifyEmailChangeUseCase(repo),
        resendEmailChangeCodeUseCase: ResendEmailChangeCodeUseCase(repo),
        changePasswordUseCase: ChangePasswordUseCase(repo),
        sendContactMessageUseCase: SendContactMessageUseCase(repo),
        signOutUseCase: SignOutUseCase(repo),
      );

  const loaded = ProfileState(
    status: ProfileLoadStatus.loaded,
    profile: _profile,
  );

  test('initials come from the first letter of the name', () {
    expect(_profile.initial, 'Y');
    expect(_profile.copyWith(phone: '1').initial, 'Y');
  });

  blocTest<ProfileBloc, ProfileState>(
    'load emits loading then the profile',
    setUp: () => when(() => repo.getProfile())
        .thenAnswer((_) async => const Success<SellerProfile>(_profile)),
    build: build,
    act: (bloc) => bloc.add(const LoadProfile()),
    expect: () => <ProfileState>[
      const ProfileState(status: ProfileLoadStatus.loading),
      loaded,
    ],
  );

  blocTest<ProfileBloc, ProfileState>(
    'load failure without data shows the failure state',
    setUp: () => when(() => repo.getProfile()).thenAnswer(
      (_) async => const Error<SellerProfile>(NetworkFailure(message: 'x')),
    ),
    build: build,
    act: (bloc) => bloc.add(const LoadProfile()),
    expect: () => <ProfileState>[
      const ProfileState(status: ProfileLoadStatus.loading),
      const ProfileState(status: ProfileLoadStatus.failure, error: 'x'),
    ],
  );

  blocTest<ProfileBloc, ProfileState>(
    'saving only the phone updates the profile and reports it',
    setUp: () => when(
      () => repo.updateContact(email: any(named: 'email'), phone: '+1 555'),
    ).thenAnswer(
      (_) async => Success<ProfileUpdateResult>(
        ProfileUpdateResult(profile: _profile.copyWith(phone: '+1 555')),
      ),
    ),
    build: build,
    seed: () => loaded,
    act: (bloc) => bloc.add(
      const SaveContactRequested(email: ' design@test.com ', phone: '+1 555'),
    ),
    expect: () => <ProfileState>[
      loaded.copyWith(isSaving: true),
      loaded.copyWith(
        profile: _profile.copyWith(phone: '+1 555'),
        feedback: ProfileFeedback.contactSaved,
      ),
    ],
    verify: (_) => verify(
      () => repo.updateContact(email: 'design@test.com', phone: '+1 555'),
    ).called(1),
  );

  blocTest<ProfileBloc, ProfileState>(
    'a new email waits for verification instead of being saved',
    setUp: () => when(
      () => repo.updateContact(
        email: any(named: 'email'),
        phone: any(named: 'phone'),
      ),
    ).thenAnswer(
      (_) async => const Success<ProfileUpdateResult>(
        ProfileUpdateResult(profile: _profile, pendingEmail: 'new@test.com'),
      ),
    ),
    build: build,
    seed: () => loaded,
    act: (bloc) => bloc.add(
      SaveContactRequested(email: 'new@test.com', phone: _profile.phone),
    ),
    expect: () => <ProfileState>[
      loaded.copyWith(isSaving: true),
      loaded.copyWith(pendingEmail: () => 'new@test.com'),
    ],
  );

  blocTest<ProfileBloc, ProfileState>(
    'a correct code applies the new email and clears the pending one',
    setUp: () => when(
      () => repo.verifyEmailChange(email: 'new@test.com', code: '1234'),
    ).thenAnswer(
      (_) async =>
          Success<SellerProfile>(_profile.copyWith(email: 'new@test.com')),
    ),
    build: build,
    seed: () => loaded.copyWith(pendingEmail: () => 'new@test.com'),
    act: (bloc) => bloc.add(const VerifyEmailRequested('1234')),
    expect: () => <ProfileState>[
      loaded.copyWith(pendingEmail: () => 'new@test.com', isSaving: true),
      loaded.copyWith(
        profile: _profile.copyWith(email: 'new@test.com'),
        feedback: ProfileFeedback.emailVerified,
      ),
    ],
  );

  blocTest<ProfileBloc, ProfileState>(
    'a wrong code keeps the dialog open with an error',
    setUp: () => when(
      () => repo.verifyEmailChange(
        email: any(named: 'email'),
        code: any(named: 'code'),
      ),
    ).thenAnswer(
      (_) async =>
          const Error<SellerProfile>(ServerFailure(message: 'Invalid code')),
    ),
    build: build,
    seed: () => loaded.copyWith(pendingEmail: () => 'new@test.com'),
    act: (bloc) => bloc.add(const VerifyEmailRequested('0000')),
    expect: () => <ProfileState>[
      loaded.copyWith(pendingEmail: () => 'new@test.com', isSaving: true),
      loaded.copyWith(
        pendingEmail: () => 'new@test.com',
        verifyError: 'Invalid code',
      ),
    ],
  );

  blocTest<ProfileBloc, ProfileState>(
    'cancelling drops the pending email',
    build: build,
    seed: () => loaded.copyWith(pendingEmail: () => 'new@test.com'),
    act: (bloc) => bloc.add(const EmailChangeCancelled()),
    expect: () => <ProfileState>[loaded],
  );

  blocTest<ProfileBloc, ProfileState>(
    'changing the password reports success or the server error',
    setUp: () {
      when(
        () => repo.changePassword(currentPassword: 'ok', newPassword: 'new1'),
      ).thenAnswer((_) async => const Success<void>(null));
      when(
        () => repo.changePassword(currentPassword: 'bad', newPassword: 'new1'),
      ).thenAnswer(
        (_) async => const Error<void>(ServerFailure(message: 'Wrong')),
      );
    },
    build: build,
    seed: () => loaded,
    act: (bloc) async {
      bloc.add(
        const ChangePasswordRequested(
          currentPassword: 'ok',
          newPassword: 'new1',
        ),
      );
      await Future<void>.delayed(Duration.zero);
      bloc.add(
        const ChangePasswordRequested(
          currentPassword: 'bad',
          newPassword: 'new1',
        ),
      );
    },
    expect: () => <ProfileState>[
      loaded.copyWith(isSaving: true),
      loaded.copyWith(feedback: ProfileFeedback.passwordChanged),
      loaded.copyWith(isSaving: true),
      loaded.copyWith(error: 'Wrong'),
    ],
  );

  blocTest<ProfileBloc, ProfileState>(
    'sending a contact message reports success or the server error',
    setUp: () {
      when(() => repo.sendContactMessage(_message))
          .thenAnswer((_) async => const Success<void>(null));
      when(() => repo.sendContactMessage(_badMessage)).thenAnswer(
        (_) async => const Error<void>(ServerFailure(message: 'Down')),
      );
    },
    build: build,
    seed: () => loaded,
    act: (bloc) async {
      bloc.add(const ContactMessageSubmitted(_message));
      await Future<void>.delayed(Duration.zero);
      bloc.add(const ContactMessageSubmitted(_badMessage));
    },
    expect: () => <ProfileState>[
      loaded.copyWith(isSaving: true),
      loaded.copyWith(feedback: ProfileFeedback.messageSent),
      loaded.copyWith(isSaving: true),
      loaded.copyWith(error: 'Down'),
    ],
  );

  blocTest<ProfileBloc, ProfileState>(
    'signing out clears the session and reports it',
    setUp: () => when(() => repo.signOut()).thenAnswer((_) async {}),
    build: build,
    seed: () => loaded,
    act: (bloc) => bloc.add(const SignOutRequested()),
    expect: () => <ProfileState>[
      loaded.copyWith(feedback: ProfileFeedback.signedOut),
    ],
    verify: (_) => verify(() => repo.signOut()).called(1),
  );

  group('NotificationSettingsBloc', () {
    blocTest<NotificationSettingsBloc, NotificationPreferences>(
      'starts from the saved choice and saves each toggle',
      setUp: () {
        when(() => repo.getNotificationPreferences()).thenReturn(
          const NotificationPreferences(<NotificationTopic>{
            NotificationTopic.news,
          }),
        );
        when(() => repo.saveNotificationPreferences(any()))
            .thenAnswer((_) async {});
      },
      build: () => NotificationSettingsBloc(
        NotificationPreferencesUseCase(repo),
      ),
      act: (bloc) {
        expect(bloc.state.isEnabled(NotificationTopic.news), isFalse);
        bloc
          ..add(
            const NotificationTopicToggled(
              NotificationTopic.news,
              enabled: true,
            ),
          )
          ..add(
            const NotificationTopicToggled(
              NotificationTopic.rentalRequests,
              enabled: false,
            ),
          );
      },
      expect: () => const <NotificationPreferences>[
        NotificationPreferences(),
        NotificationPreferences(<NotificationTopic>{
          NotificationTopic.rentalRequests,
        }),
      ],
      verify: (_) =>
          verify(() => repo.saveNotificationPreferences(any())).called(2),
    );
  });
}
