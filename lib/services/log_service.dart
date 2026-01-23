import 'package:logger/logger.dart';

class LogService {
  static final Logger logger = Logger(
    printer: PrettyPrinter(
      methodCount: 1,
      errorMethodCount: 10,
      printEmojis: false,
      // dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
      levelColors: <Level, AnsiColor>{
        Level.debug: const AnsiColor.fg(32), // green
        Level.info: const AnsiColor.fg(34), // blue
        Level.warning: const AnsiColor.fg(33), // yellow
        Level.error: const AnsiColor.fg(214), // orange
        Level.fatal: const AnsiColor.fg(196), // red
      },
    ),
  );

  LogService._();
}

final Logger log = LogService.logger;
