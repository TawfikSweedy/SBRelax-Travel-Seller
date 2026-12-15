import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/domain/entities/business_setup_entities.dart';

enum CompanyRequestStatus { initial, loading, loaded, failure }

/// Progress of one action on the page (saving or emailing).
enum ActionStatus { idle, inProgress, success, failure }

enum AttachmentError { missing, tooLarge, unsupportedType }

class CompanyRequestState extends Equatable {
  const CompanyRequestState({
    this.status = CompanyRequestStatus.initial,
    this.details,
    this.selectedStatus,
    this.advisorNotes = '',
    this.saveStatus = ActionStatus.idle,
    this.attachment,
    this.attachmentError,
    this.emailSubject = '',
    this.emailMessage = '',
    this.sendStatus = ActionStatus.idle,
    this.errorMessage,
  });

  final CompanyRequestStatus status;
  final CompanyRequestDetailsEntity? details;
  final ApprovalStatus? selectedStatus;
  final String advisorNotes;
  final ActionStatus saveStatus;
  final EmailAttachment? attachment;
  final AttachmentError? attachmentError;
  final String emailSubject;
  final String emailMessage;
  final ActionStatus sendStatus;
  final String? errorMessage;

  bool get isSaving => saveStatus == ActionStatus.inProgress;

  bool get isSending => sendStatus == ActionStatus.inProgress;

  CompanyRequestState copyWith({
    CompanyRequestStatus? status,
    CompanyRequestDetailsEntity? details,
    ApprovalStatus? selectedStatus,
    String? advisorNotes,
    ActionStatus? saveStatus,
    EmailAttachment? Function()? attachment,
    AttachmentError? Function()? attachmentError,
    String? emailSubject,
    String? emailMessage,
    ActionStatus? sendStatus,
    String? errorMessage,
  }) =>
      CompanyRequestState(
        status: status ?? this.status,
        details: details ?? this.details,
        selectedStatus: selectedStatus ?? this.selectedStatus,
        advisorNotes: advisorNotes ?? this.advisorNotes,
        saveStatus: saveStatus ?? this.saveStatus,
        attachment: attachment != null ? attachment() : this.attachment,
        attachmentError:
            attachmentError != null ? attachmentError() : this.attachmentError,
        emailSubject: emailSubject ?? this.emailSubject,
        emailMessage: emailMessage ?? this.emailMessage,
        sendStatus: sendStatus ?? this.sendStatus,
        errorMessage: errorMessage ?? this.errorMessage,
      );

  @override
  List<Object?> get props => <Object?>[
        status,
        details,
        selectedStatus,
        advisorNotes,
        saveStatus,
        attachment,
        attachmentError,
        emailSubject,
        emailMessage,
        sendStatus,
        errorMessage,
      ];
}
