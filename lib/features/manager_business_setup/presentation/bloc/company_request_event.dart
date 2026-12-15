import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/domain/entities/business_setup_entities.dart';

sealed class CompanyRequestEvent extends Equatable {
  const CompanyRequestEvent();

  @override
  List<Object?> get props => <Object?>[];
}

final class LoadCompanyRequest extends CompanyRequestEvent {
  const LoadCompanyRequest(this.id);

  final String id;

  @override
  List<Object?> get props => <Object?>[id];
}

final class CompanyStatusSelected extends CompanyRequestEvent {
  const CompanyStatusSelected(this.status);

  final ApprovalStatus status;

  @override
  List<Object?> get props => <Object?>[status];
}

final class AdvisorNotesChanged extends CompanyRequestEvent {
  const AdvisorNotesChanged(this.notes);

  final String notes;

  @override
  List<Object?> get props => <Object?>[notes];
}

final class CompanyStatusSaveRequested extends CompanyRequestEvent {
  const CompanyStatusSaveRequested();
}

final class EmailAttachmentPicked extends CompanyRequestEvent {
  const EmailAttachmentPicked(this.attachment);

  final EmailAttachment attachment;

  @override
  List<Object?> get props => <Object?>[attachment];
}

final class EmailAttachmentRemoved extends CompanyRequestEvent {
  const EmailAttachmentRemoved();
}

final class EmailSubjectChanged extends CompanyRequestEvent {
  const EmailSubjectChanged(this.subject);

  final String subject;

  @override
  List<Object?> get props => <Object?>[subject];
}

final class EmailMessageChanged extends CompanyRequestEvent {
  const EmailMessageChanged(this.message);

  final String message;

  @override
  List<Object?> get props => <Object?>[message];
}

final class EmailAttachmentSendRequested extends CompanyRequestEvent {
  const EmailAttachmentSendRequested();
}
