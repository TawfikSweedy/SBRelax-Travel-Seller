import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sb_relax_and_travel_seller/core/error/failures.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/manager_approvals/domain/entities/approval_application_entity.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/domain/entities/business_setup_entities.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/domain/usecases/business_setup_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/company_request_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/company_request_event.dart';
import 'package:sb_relax_and_travel_seller/features/manager_business_setup/presentation/bloc/company_request_state.dart';

class _MockGet extends Mock implements GetCompanyRequestUseCase {}

class _MockSave extends Mock implements SaveCompanyRequestStatusUseCase {}

class _MockSend extends Mock implements SendCompanyRequestAttachmentUseCase {}

const _pdf = EmailAttachment(path: '/tmp/a.pdf', name: 'a.pdf', sizeBytes: 10);

void main() {
  late _MockGet getRequest;
  late _MockSave saveStatus;
  late _MockSend sendAttachment;

  const details = CompanyRequestDetailsEntity(
    id: 'bs-1',
    reference: '2C286CCC',
    status: ApprovalStatus.submitted,
    dynamicFields: <FormFieldEntry>[],
    proposedNames: <String>['Nasser Trading'],
    country: 'Tanzania',
    legalEntity: 'LLC',
    packageName: 'CUSTOM',
    registeredAddress: 'Virtual Registered Address',
    currency: 'USD',
    totalCapital: 2000,
    shareValue: 1,
    sharesCount: 2000,
    basePrice: 600,
    discount: 0,
    finalTotal: 600,
    partners: <CompanyPartnerEntity>[],
    documents: <CompanyDocumentEntity>[],
    advisorNotes: 'old',
  );

  const loaded = CompanyRequestState(
    status: CompanyRequestStatus.loaded,
    details: details,
    selectedStatus: ApprovalStatus.submitted,
    advisorNotes: 'old',
  );

  setUpAll(() => registerFallbackValue(_pdf));

  setUp(() {
    getRequest = _MockGet();
    saveStatus = _MockSave();
    sendAttachment = _MockSend();
  });

  CompanyRequestBloc build() => CompanyRequestBloc(
        getRequest: getRequest,
        saveStatus: saveStatus,
        sendAttachment: sendAttachment,
      );

  blocTest<CompanyRequestBloc, CompanyRequestState>(
    'load preselects the saved status and notes',
    setUp: () => when(() => getRequest('bs-1'))
        .thenAnswer((_) async => const Success(details)),
    build: build,
    act: (bloc) => bloc.add(const LoadCompanyRequest('bs-1')),
    expect: () => <CompanyRequestState>[
      const CompanyRequestState(status: CompanyRequestStatus.loading),
      loaded,
    ],
  );

  blocTest<CompanyRequestBloc, CompanyRequestState>(
    'save sends the chosen status and trimmed notes',
    setUp: () => when(
      () => saveStatus(
        id: 'bs-1',
        status: ApprovalStatus.approved,
        advisorNotes: 'done',
      ),
    ).thenAnswer((_) async => const Success<void>(null)),
    build: build,
    seed: () => loaded,
    act: (bloc) => bloc
      ..add(const CompanyStatusSelected(ApprovalStatus.approved))
      ..add(const AdvisorNotesChanged(' done '))
      ..add(const CompanyStatusSaveRequested()),
    skip: 2,
    expect: () => <CompanyRequestState>[
      loaded.copyWith(
        selectedStatus: ApprovalStatus.approved,
        advisorNotes: ' done ',
        saveStatus: ActionStatus.inProgress,
      ),
      loaded.copyWith(
        selectedStatus: ApprovalStatus.approved,
        advisorNotes: ' done ',
        saveStatus: ActionStatus.success,
      ),
    ],
  );

  blocTest<CompanyRequestBloc, CompanyRequestState>(
    'picking a file that is too large or the wrong type is refused',
    build: build,
    seed: () => loaded,
    act: (bloc) => bloc
      ..add(
        const EmailAttachmentPicked(
          EmailAttachment(
            path: '/x',
            name: 'big.png',
            sizeBytes: EmailAttachment.maxBytes + 1,
          ),
        ),
      )
      ..add(
        const EmailAttachmentPicked(
          EmailAttachment(path: '/x', name: 'a.zip', sizeBytes: 1),
        ),
      ),
    expect: () => <CompanyRequestState>[
      loaded.copyWith(attachmentError: () => AttachmentError.tooLarge),
      loaded.copyWith(attachmentError: () => AttachmentError.unsupportedType),
    ],
  );

  blocTest<CompanyRequestBloc, CompanyRequestState>(
    'sending without a file asks for one',
    build: build,
    seed: () => loaded,
    act: (bloc) => bloc.add(const EmailAttachmentSendRequested()),
    expect: () => <CompanyRequestState>[
      loaded.copyWith(attachmentError: () => AttachmentError.missing),
    ],
    verify: (_) => verifyNever(
      () => sendAttachment(
        id: any(named: 'id'),
        attachment: any(named: 'attachment'),
        subject: any(named: 'subject'),
        message: any(named: 'message'),
      ),
    ),
  );

  blocTest<CompanyRequestBloc, CompanyRequestState>(
    'a sent file clears the email form',
    setUp: () => when(
      () => sendAttachment(
        id: 'bs-1',
        attachment: _pdf,
        subject: 'Deed',
        message: '',
      ),
    ).thenAnswer((_) async => const Success<void>(null)),
    build: build,
    seed: () => loaded.copyWith(attachment: () => _pdf, emailSubject: 'Deed '),
    act: (bloc) => bloc.add(const EmailAttachmentSendRequested()),
    expect: () => <CompanyRequestState>[
      loaded.copyWith(
        attachment: () => _pdf,
        emailSubject: 'Deed ',
        sendStatus: ActionStatus.inProgress,
      ),
      loaded.copyWith(sendStatus: ActionStatus.success),
    ],
  );

  blocTest<CompanyRequestBloc, CompanyRequestState>(
    'a failed send keeps the file and reports the error',
    setUp: () => when(
      () => sendAttachment(
        id: any(named: 'id'),
        attachment: any(named: 'attachment'),
        subject: any(named: 'subject'),
        message: any(named: 'message'),
      ),
    ).thenAnswer((_) async => const Error(NetworkFailure(message: 'offline'))),
    build: build,
    seed: () => loaded.copyWith(attachment: () => _pdf),
    act: (bloc) => bloc.add(const EmailAttachmentSendRequested()),
    skip: 1,
    expect: () => <CompanyRequestState>[
      loaded.copyWith(
        attachment: () => _pdf,
        sendStatus: ActionStatus.failure,
        errorMessage: 'offline',
      ),
    ],
  );
}
