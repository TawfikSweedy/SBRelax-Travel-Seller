import 'package:equatable/equatable.dart';

enum NotificationTopic { bookingRequests, rentalRequests, listingReviews, news }

/// Which push notifications the seller wants. All on by default.
class NotificationPreferences extends Equatable {
  const NotificationPreferences([this.disabled = const <NotificationTopic>{}]);

  final Set<NotificationTopic> disabled;

  bool isEnabled(NotificationTopic topic) => !disabled.contains(topic);

  NotificationPreferences toggled(
    NotificationTopic topic, {
    required bool enabled,
  }) {
    final next = Set<NotificationTopic>.of(disabled);
    if (enabled) {
      next.remove(topic);
    } else {
      next.add(topic);
    }
    return NotificationPreferences(next);
  }

  @override
  List<Object?> get props => <Object?>[disabled];
}
