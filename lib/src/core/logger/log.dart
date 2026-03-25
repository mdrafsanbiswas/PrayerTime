import 'package:logger/logger.dart';

final class Log {
  const Log._();

  static final Logger _logger = Logger();

  static void info(String message) {
    _logger.i(message);
  }

  static void error(Object error, [StackTrace? stackTrace]) {
    _logger.e(error.toString(), error: error, stackTrace: stackTrace);
  }
}
