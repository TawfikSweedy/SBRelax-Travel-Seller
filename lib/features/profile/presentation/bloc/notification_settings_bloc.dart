import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/notification_preferences.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/usecases/profile_usecases.dart';
import 'package:sb_relax_and_travel_seller/features/profile/presentation/bloc/notification_settings_event.dart';

/// Starts from the saved choices and saves every toggle.
class NotificationSettingsBloc
    extends Bloc<NotificationSettingsEvent, NotificationPreferences> {
  NotificationSettingsBloc(this._useCase) : super(_useCase.load()) {
    on<NotificationTopicToggled>(_onToggled);
  }

  final NotificationPreferencesUseCase _useCase;

  Future<void> _onToggled(
    NotificationTopicToggled event,
    Emitter<NotificationPreferences> emit,
  ) async {
    final next = state.toggled(event.topic, enabled: event.enabled);
    emit(next);
    await _useCase.save(next);
  }
}
