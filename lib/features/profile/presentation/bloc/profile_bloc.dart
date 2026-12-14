import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/usecases/profile_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_event.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  ProfileBloc({
    required GetProfileUseCase getProfileUseCase,
    required UpdateContactUseCase updateContactUseCase,
    required VerifyEmailChangeUseCase verifyEmailChangeUseCase,
    required ResendEmailChangeCodeUseCase resendEmailChangeCodeUseCase,
    required ChangePasswordUseCase changePasswordUseCase,
    required SendContactMessageUseCase sendContactMessageUseCase,
    required SignOutUseCase signOutUseCase,
  })  : _getProfile = getProfileUseCase,
        _updateContact = updateContactUseCase,
        _verifyEmail = verifyEmailChangeUseCase,
        _resendCode = resendEmailChangeCodeUseCase,
        _changePassword = changePasswordUseCase,
        _sendContactMessage = sendContactMessageUseCase,
        _signOut = signOutUseCase,
        super(const ProfileState()) {
    on<LoadProfile>(_onLoad, transformer: droppable());
    on<RefreshProfile>(_onLoad, transformer: droppable());
    on<SaveContactRequested>(_onSaveContact, transformer: droppable());
    on<VerifyEmailRequested>(_onVerifyEmail, transformer: droppable());
    on<ResendEmailCodeRequested>(_onResendCode, transformer: droppable());
    on<EmailChangeCancelled>(
      (event, emit) => emit(state.copyWith(pendingEmail: () => null)),
    );
    on<ChangePasswordRequested>(_onChangePassword, transformer: droppable());
    on<ContactMessageSubmitted>(_onContactMessage, transformer: droppable());
    on<SignOutRequested>(_onSignOut, transformer: droppable());
  }

  final GetProfileUseCase _getProfile;
  final UpdateContactUseCase _updateContact;
  final VerifyEmailChangeUseCase _verifyEmail;
  final ResendEmailChangeCodeUseCase _resendCode;
  final ChangePasswordUseCase _changePassword;
  final SendContactMessageUseCase _sendContactMessage;
  final SignOutUseCase _signOut;

  Future<void> _onLoad(ProfileEvent event, Emitter<ProfileState> emit) async {
    if (state.profile == null) {
      emit(state.copyWith(status: ProfileLoadStatus.loading));
    }
    final result = await _getProfile();
    switch (result) {
      case Success(:final data):
        emit(state.copyWith(status: ProfileLoadStatus.loaded, profile: data));
      case Error(:final failure):
        emit(
          state.profile == null
              ? state.copyWith(
                  status: ProfileLoadStatus.failure,
                  error: failure.message,
                )
              : state.copyWith(error: failure.message),
        );
    }
  }

  Future<void> _onSaveContact(
    SaveContactRequested event,
    Emitter<ProfileState> emit,
  ) async {
    if (state.isSaving) return;
    emit(state.copyWith(isSaving: true));
    final result = await _updateContact(
      email: event.email.trim(),
      phone: event.phone,
    );
    switch (result) {
      case Success(:final data):
        emit(
          state.copyWith(
            isSaving: false,
            profile: data.profile,
            pendingEmail: () => data.pendingEmail,
            feedback: data.needsEmailVerification
                ? null
                : ProfileFeedback.contactSaved,
          ),
        );
      case Error(:final failure):
        emit(state.copyWith(isSaving: false, error: failure.message));
    }
  }

  Future<void> _onVerifyEmail(
    VerifyEmailRequested event,
    Emitter<ProfileState> emit,
  ) async {
    final email = state.pendingEmail;
    if (email == null || state.isSaving) return;
    emit(state.copyWith(isSaving: true));
    final result = await _verifyEmail(email: email, code: event.code);
    switch (result) {
      case Success(:final data):
        emit(
          state.copyWith(
            isSaving: false,
            profile: data,
            pendingEmail: () => null,
            feedback: ProfileFeedback.emailVerified,
          ),
        );
      case Error(:final failure):
        emit(state.copyWith(isSaving: false, verifyError: failure.message));
    }
  }

  Future<void> _onResendCode(
    ResendEmailCodeRequested event,
    Emitter<ProfileState> emit,
  ) async {
    final email = state.pendingEmail;
    if (email == null) return;
    final result = await _resendCode(email: email);
    switch (result) {
      case Success():
        emit(state.copyWith(feedback: ProfileFeedback.codeResent));
      case Error(:final failure):
        emit(state.copyWith(verifyError: failure.message));
    }
  }

  Future<void> _onChangePassword(
    ChangePasswordRequested event,
    Emitter<ProfileState> emit,
  ) async {
    if (state.isSaving) return;
    emit(state.copyWith(isSaving: true));
    final result = await _changePassword(
      currentPassword: event.currentPassword,
      newPassword: event.newPassword,
    );
    switch (result) {
      case Success():
        emit(
          state.copyWith(
            isSaving: false,
            feedback: ProfileFeedback.passwordChanged,
          ),
        );
      case Error(:final failure):
        emit(state.copyWith(isSaving: false, error: failure.message));
    }
  }

  Future<void> _onContactMessage(
    ContactMessageSubmitted event,
    Emitter<ProfileState> emit,
  ) async {
    if (state.isSaving) return;
    emit(state.copyWith(isSaving: true));
    final result = await _sendContactMessage(event.message);
    switch (result) {
      case Success():
        emit(
          state.copyWith(
            isSaving: false,
            feedback: ProfileFeedback.messageSent,
          ),
        );
      case Error(:final failure):
        emit(state.copyWith(isSaving: false, error: failure.message));
    }
  }

  /// Always ends with [ProfileFeedback.signedOut]: local data is cleared
  /// even when the server call fails.
  Future<void> _onSignOut(
    SignOutRequested event,
    Emitter<ProfileState> emit,
  ) async {
    await _signOut();
    emit(state.copyWith(feedback: ProfileFeedback.signedOut));
  }
}
