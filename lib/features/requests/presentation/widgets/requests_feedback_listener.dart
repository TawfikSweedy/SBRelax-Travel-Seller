import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/core/extensions/context_extensions.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/bloc/requests_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/requests/presentation/bloc/requests_state.dart';

/// Shows a SnackBar after an accept / reject or a failed action.
class RequestsFeedbackListener extends StatelessWidget {
  const RequestsFeedbackListener({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return BlocListener<RequestsBloc, RequestsState>(
      listenWhen: (previous, current) =>
          current.feedback != null || current.actionError != null,
      listener: (context, state) {
        final message = state.actionError ??
            switch (state.feedback) {
              RequestsFeedback.accepted => l10n.requestAcceptedMessage,
              RequestsFeedback.rejected => l10n.requestRejectedMessage,
              null => null,
            };
        if (message == null) return;
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(message)));
      },
      child: child,
    );
  }
}
