import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/seller_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/bloc/requests_state.dart';

sealed class RequestsEvent extends Equatable {
  const RequestsEvent();

  @override
  List<Object?> get props => <Object?>[];
}

final class LoadRequests extends RequestsEvent {
  const LoadRequests();
}

/// Pull-to-refresh: keeps what is shown when it fails.
final class RefreshRequests extends RequestsEvent {
  const RefreshRequests();
}

final class RequestsTabChanged extends RequestsEvent {
  const RequestsTabChanged(this.tab);

  final RequestKind tab;

  @override
  List<Object?> get props => <Object?>[tab];
}

final class RequestsSearchChanged extends RequestsEvent {
  const RequestsSearchChanged(this.query);

  final String query;

  @override
  List<Object?> get props => <Object?>[query];
}

/// Status chip of the current tab; null is "All".
final class RequestsStatusFilterChanged extends RequestsEvent {
  const RequestsStatusFilterChanged(this.status);

  final RequestStatus? status;

  @override
  List<Object?> get props => <Object?>[status];
}

final class RequestsSortChanged extends RequestsEvent {
  const RequestsSortChanged(this.sort);

  final RequestsSort sort;

  @override
  List<Object?> get props => <Object?>[sort];
}

final class AcceptRequestSubmitted extends RequestsEvent {
  const AcceptRequestSubmitted(this.request, {this.note});

  final SellerRequest request;
  final String? note;

  @override
  List<Object?> get props => <Object?>[request, note];
}

final class RejectRequestSubmitted extends RequestsEvent {
  const RejectRequestSubmitted(
    this.request, {
    required this.reasonId,
    this.message,
  });

  final SellerRequest request;
  final String reasonId;
  final String? message;

  @override
  List<Object?> get props => <Object?>[request, reasonId, message];
}
