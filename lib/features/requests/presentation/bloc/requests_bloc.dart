import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/core/error/result.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/seller_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/usecases/get_requests_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/usecases/respond_to_request_usecase.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/bloc/requests_event.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/bloc/requests_state.dart';

/// Hotel booking and car rental requests: both tabs of the Requests page.
class RequestsBloc extends Bloc<RequestsEvent, RequestsState> {
  RequestsBloc({
    required GetRequestsUseCase getRequestsUseCase,
    required AcceptRequestUseCase acceptRequestUseCase,
    required RejectRequestUseCase rejectRequestUseCase,
  })  : _getRequests = getRequestsUseCase,
        _accept = acceptRequestUseCase,
        _reject = rejectRequestUseCase,
        super(const RequestsState()) {
    on<LoadRequests>(_onLoad, transformer: droppable());
    on<RefreshRequests>(
      (event, emit) => _fetch(emit),
      transformer: droppable(),
    );
    on<RequestsTabChanged>(
      (event, emit) => emit(state.copyWith(tab: event.tab)),
    );
    on<RequestsSearchChanged>(
      (event, emit) => emit(state.copyWith(searchQuery: event.query)),
    );
    on<RequestsStatusFilterChanged>(
      (event, emit) => emit(
        state.copyWith(
          statusFilters: <RequestKind, RequestStatus?>{
            ...state.statusFilters,
            state.tab: event.status,
          },
        ),
      ),
    );
    on<RequestsSortChanged>(
      (event, emit) => emit(state.copyWith(sort: event.sort)),
    );
    on<AcceptRequestSubmitted>(
      (event, emit) => _respond(
        emit,
        event.request,
        call: () => _accept(event.request, note: event.note),
        newStatus: RequestStatus.confirmed,
        feedback: RequestsFeedback.accepted,
      ),
    );
    on<RejectRequestSubmitted>(
      (event, emit) => _respond(
        emit,
        event.request,
        call: () => _reject(
          event.request,
          reasonId: event.reasonId,
          message: event.message,
        ),
        newStatus: RequestStatus.rejected,
        feedback: RequestsFeedback.rejected,
      ),
    );
  }

  final GetRequestsUseCase _getRequests;
  final AcceptRequestUseCase _accept;
  final RejectRequestUseCase _reject;

  Future<void> _onLoad(LoadRequests event, Emitter<RequestsState> emit) async {
    emit(state.copyWith(status: RequestsLoadStatus.loading));
    await _fetch(emit);
  }

  Future<void> _fetch(Emitter<RequestsState> emit) async {
    final results = await Future.wait(<Future<Result<List<SellerRequest>>>>[
      _getRequests(RequestKind.hotel),
      _getRequests(RequestKind.car),
    ]);
    final hotel = results[0];
    final car = results[1];

    if (hotel case Error<List<SellerRequest>>(:final failure)) {
      _fail(emit, failure.message);
      return;
    }
    if (car case Error<List<SellerRequest>>(:final failure)) {
      _fail(emit, failure.message);
      return;
    }
    emit(
      state.copyWith(
        status: RequestsLoadStatus.loaded,
        hotelRequests: (hotel as Success<List<SellerRequest>>).data,
        carRequests: (car as Success<List<SellerRequest>>).data,
        errorMessage: () => null,
      ),
    );
  }

  void _fail(Emitter<RequestsState> emit, String message) {
    if (state.status == RequestsLoadStatus.loaded) {
      // Keep the lists; just say the refresh failed.
      emit(state.copyWith(actionError: message));
      return;
    }
    emit(
      state.copyWith(
        status: RequestsLoadStatus.failure,
        errorMessage: () => message,
      ),
    );
  }

  Future<void> _respond(
    Emitter<RequestsState> emit,
    SellerRequest request, {
    required Future<Result<void>> Function() call,
    required RequestStatus newStatus,
    required RequestsFeedback feedback,
  }) async {
    final key = requestKey(request);
    if (state.busyKeys.contains(key)) return;
    emit(state.copyWith(busyKeys: <String>{...state.busyKeys, key}));

    final result = await call();
    final busy = <String>{...state.busyKeys}..remove(key);
    switch (result) {
      case Success<void>():
        final kind = request.kind;
        final updated = state
            .requestsOf(kind)
            .map((r) => r.id == request.id ? r.withStatus(newStatus) : r)
            .toList();
        emit(
          state.copyWith(
            busyKeys: busy,
            hotelRequests: kind == RequestKind.hotel ? updated : null,
            carRequests: kind == RequestKind.car ? updated : null,
            feedback: feedback,
          ),
        );
      case Error<void>(:final failure):
        emit(state.copyWith(busyKeys: busy, actionError: failure.message));
    }
  }
}
