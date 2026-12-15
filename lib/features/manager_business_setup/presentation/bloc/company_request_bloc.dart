import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/domain/usecases/business_setup_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/company_request_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/company_request_state.dart';

/// "Manage Company Request": workflow status, advisor notes and emailing
/// a file to the customer.
class CompanyRequestBloc
    extends Bloc<CompanyRequestEvent, CompanyRequestState> {
  CompanyRequestBloc({
    required GetCompanyRequestUseCase getRequest,
    required SaveCompanyRequestStatusUseCase saveStatus,
    required SendCompanyRequestAttachmentUseCase sendAttachment,
  })  : _getRequest = getRequest,
        _saveStatus = saveStatus,
        _sendAttachment = sendAttachment,
        super(const CompanyRequestState()) {
    on<LoadCompanyRequest>(_onLoad, transformer: droppable());
    on<CompanyStatusSelected>(
      (event, emit) => emit(
        state.copyWith(
          selectedStatus: event.status,
          saveStatus: ActionStatus.idle,
        ),
      ),
    );
    on<AdvisorNotesChanged>(
      (event, emit) => emit(
        state.copyWith(
          advisorNotes: event.notes,
          saveStatus: ActionStatus.idle,
        ),
      ),
    );
    on<CompanyStatusSaveRequested>(_onSave, transformer: droppable());
    on<EmailAttachmentPicked>(_onAttachmentPicked);
    on<EmailAttachmentRemoved>(
      (event, emit) => emit(
        state.copyWith(attachment: () => null, attachmentError: () => null),
      ),
    );
    on<EmailSubjectChanged>(
      (event, emit) => emit(
        state.copyWith(
          emailSubject: event.subject,
          sendStatus: ActionStatus.idle,
        ),
      ),
    );
    on<EmailMessageChanged>(
      (event, emit) => emit(
        state.copyWith(
          emailMessage: event.message,
          sendStatus: ActionStatus.idle,
        ),
      ),
    );
    on<EmailAttachmentSendRequested>(_onSend, transformer: droppable());
  }

  final GetCompanyRequestUseCase _getRequest;
  final SaveCompanyRequestStatusUseCase _saveStatus;
  final SendCompanyRequestAttachmentUseCase _sendAttachment;

  Future<void> _onLoad(
    LoadCompanyRequest event,
    Emitter<CompanyRequestState> emit,
  ) async {
    emit(state.copyWith(status: CompanyRequestStatus.loading));
    final result = await _getRequest(event.id);
    result.fold(
      (failure) => emit(
        state.copyWith(
          status: CompanyRequestStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (details) => emit(
        state.copyWith(
          status: CompanyRequestStatus.loaded,
          details: details,
          selectedStatus: details.status,
          advisorNotes: details.advisorNotes,
        ),
      ),
    );
  }

  Future<void> _onSave(
    CompanyStatusSaveRequested event,
    Emitter<CompanyRequestState> emit,
  ) async {
    final details = state.details;
    final selected = state.selectedStatus;
    if (details == null || selected == null) return;
    emit(state.copyWith(saveStatus: ActionStatus.inProgress));
    final result = await _saveStatus(
      id: details.id,
      status: selected,
      advisorNotes: state.advisorNotes.trim(),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          saveStatus: ActionStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      (_) => emit(state.copyWith(saveStatus: ActionStatus.success)),
    );
  }

  void _onAttachmentPicked(
    EmailAttachmentPicked event,
    Emitter<CompanyRequestState> emit,
  ) {
    final file = event.attachment;
    final error = !file.hasAllowedType
        ? AttachmentError.unsupportedType
        : file.isTooLarge
            ? AttachmentError.tooLarge
            : null;
    emit(
      state.copyWith(
        attachment: () => error == null ? file : null,
        attachmentError: () => error,
        sendStatus: ActionStatus.idle,
      ),
    );
  }

  Future<void> _onSend(
    EmailAttachmentSendRequested event,
    Emitter<CompanyRequestState> emit,
  ) async {
    final details = state.details;
    if (details == null) return;
    final attachment = state.attachment;
    if (attachment == null) {
      emit(state.copyWith(attachmentError: () => AttachmentError.missing));
      return;
    }
    emit(state.copyWith(sendStatus: ActionStatus.inProgress));
    final result = await _sendAttachment(
      id: details.id,
      attachment: attachment,
      subject: state.emailSubject.trim(),
      message: state.emailMessage.trim(),
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          sendStatus: ActionStatus.failure,
          errorMessage: failure.message,
        ),
      ),
      // The form starts over once the file is on its way.
      (_) => emit(
        state.copyWith(
          sendStatus: ActionStatus.success,
          attachment: () => null,
          attachmentError: () => null,
          emailSubject: '',
          emailMessage: '',
        ),
      ),
    );
  }
}
