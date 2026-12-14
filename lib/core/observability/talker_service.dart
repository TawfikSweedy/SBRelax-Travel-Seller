import 'package:talker_flutter/talker_flutter.dart';

class TalkerService {
  const TalkerService._();

  static final Talker instance = TalkerFlutter.init();

  static void debug(dynamic message) => instance.debug(message);

  static void info(dynamic message) => instance.info(message);

  static void error(
    dynamic message, [
    Object? error,
    StackTrace? stackTrace,
  ]) =>
      instance.error(message, error, stackTrace);

  static void logCustom(TalkerLog log) => instance.logCustom(log);
}
