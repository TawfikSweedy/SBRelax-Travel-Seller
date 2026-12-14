import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/requests/domain/entities/seller_request.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/bloc/requests_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/bloc/requests_event.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/widgets/request_dialogs.dart';

/// Asks to confirm, then accepts [request]. Needs a [RequestsBloc] above.
Future<void> acceptRequest(BuildContext context, SellerRequest request) async {
  final bloc = context.read<RequestsBloc>();
  final decision = await showAcceptRequestDialog(context, request);
  if (decision == null) return;
  bloc.add(AcceptRequestSubmitted(request, note: decision.note));
}

/// Asks for a reason, then rejects [request]. Needs a [RequestsBloc] above.
Future<void> rejectRequest(BuildContext context, SellerRequest request) async {
  final bloc = context.read<RequestsBloc>();
  final decision = await showRejectRequestDialog(context, request);
  if (decision == null) return;
  bloc.add(
    RejectRequestSubmitted(
      request,
      reasonId: decision.reasonId,
      message: decision.message,
    ),
  );
}
