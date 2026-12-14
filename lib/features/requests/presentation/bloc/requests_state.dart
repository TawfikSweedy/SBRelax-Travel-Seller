import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/seller_request.dart';

enum RequestsLoadStatus { initial, loading, loaded, failure }

enum RequestsSort { newest, oldest, highestTotal }

/// One-shot messages after an action.
enum RequestsFeedback { accepted, rejected }

/// Key of a request in [RequestsState.busyKeys].
String requestKey(SellerRequest request) =>
    requestKeyOf(request.kind, request.id);

String requestKeyOf(RequestKind kind, String id) => '${kind.name}:$id';

class RequestsState extends Equatable {
  const RequestsState({
    this.status = RequestsLoadStatus.initial,
    this.hotelRequests = const <SellerRequest>[],
    this.carRequests = const <SellerRequest>[],
    this.tab = RequestKind.hotel,
    this.searchQuery = '',
    this.statusFilters = const <RequestKind, RequestStatus?>{},
    this.sort = RequestsSort.newest,
    this.busyKeys = const <String>{},
    this.feedback,
    this.actionError,
    this.errorMessage,
  });

  final RequestsLoadStatus status;
  final List<SellerRequest> hotelRequests;
  final List<SellerRequest> carRequests;

  /// The tab on screen.
  final RequestKind tab;
  final String searchQuery;

  /// Chip chosen on each tab; missing or null is "All".
  final Map<RequestKind, RequestStatus?> statusFilters;
  final RequestsSort sort;

  /// Requests being accepted / rejected right now.
  final Set<String> busyKeys;
  final RequestsFeedback? feedback;
  final String? actionError;
  final String? errorMessage;

  List<SellerRequest> requestsOf(RequestKind kind) =>
      kind == RequestKind.hotel ? hotelRequests : carRequests;

  RequestStatus? filterOf(RequestKind kind) => statusFilters[kind];

  SellerRequest? byId(RequestKind kind, String id) {
    for (final request in requestsOf(kind)) {
      if (request.id == id) return request;
    }
    return null;
  }

  bool isBusy(SellerRequest request) => busyKeys.contains(requestKey(request));

  /// null counts every request of [kind].
  int countFor(RequestKind kind, RequestStatus? status) => status == null
      ? requestsOf(kind).length
      : requestsOf(kind).where((r) => r.status == status).length;

  /// Requests still waiting for a reply.
  int newCount(RequestKind kind) => countFor(kind, RequestStatus.pending);

  /// Total of confirmed and completed requests.
  num bookedValue(RequestKind kind) => requestsOf(kind)
      .where(
        (r) =>
            r.status == RequestStatus.confirmed ||
            r.status == RequestStatus.completed,
      )
      .fold<num>(0, (sum, r) => sum + r.totalUsd);

  /// What the list of [kind] shows: filtered, searched and sorted.
  List<SellerRequest> visible(RequestKind kind) {
    final filter = filterOf(kind);
    final query = searchQuery.trim().toLowerCase();
    final list = requestsOf(kind).where((r) {
      if (filter != null && r.status != filter) return false;
      if (query.isEmpty) return true;
      return r.customer.name.toLowerCase().contains(query) ||
          r.reference.toLowerCase().contains(query) ||
          r.listingName.toLowerCase().contains(query);
    }).toList();

    switch (sort) {
      case RequestsSort.newest:
        list.sort((a, b) => b.receivedAt.compareTo(a.receivedAt));
      case RequestsSort.oldest:
        list.sort((a, b) => a.receivedAt.compareTo(b.receivedAt));
      case RequestsSort.highestTotal:
        list.sort((a, b) => b.totalUsd.compareTo(a.totalUsd));
    }
    return list;
  }

  RequestsState copyWith({
    RequestsLoadStatus? status,
    List<SellerRequest>? hotelRequests,
    List<SellerRequest>? carRequests,
    RequestKind? tab,
    String? searchQuery,
    Map<RequestKind, RequestStatus?>? statusFilters,
    RequestsSort? sort,
    Set<String>? busyKeys,
    RequestsFeedback? feedback,
    String? actionError,
    String? Function()? errorMessage,
  }) {
    return RequestsState(
      status: status ?? this.status,
      hotelRequests: hotelRequests ?? this.hotelRequests,
      carRequests: carRequests ?? this.carRequests,
      tab: tab ?? this.tab,
      searchQuery: searchQuery ?? this.searchQuery,
      statusFilters: statusFilters ?? this.statusFilters,
      sort: sort ?? this.sort,
      busyKeys: busyKeys ?? this.busyKeys,
      // One-shot: cleared unless passed again.
      feedback: feedback,
      actionError: actionError,
      errorMessage: errorMessage != null ? errorMessage() : this.errorMessage,
    );
  }

  @override
  List<Object?> get props => <Object?>[
        status,
        hotelRequests,
        carRequests,
        tab,
        searchQuery,
        statusFilters,
        sort,
        busyKeys,
        feedback,
        actionError,
        errorMessage,
      ];
}
