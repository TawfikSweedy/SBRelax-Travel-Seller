import 'package:equatable/equatable.dart';
import 'package:sb_relax_and_travel_seller/features/profile/domain/entities/notification_preferences.dart';

abstract class NotificationSettingsEvent extends Equatable {
  const NotificationSettingsEvent();

  @override
  List<Object?> get props => const <Object?>[];
}

class NotificationTopicToggled extends NotificationSettingsEvent {
  const NotificationTopicToggled(this.topic, {required this.enabled});

  final NotificationTopic topic;
  final bool enabled;

  @override
  List<Object?> get props => <Object?>[topic, enabled];
}
