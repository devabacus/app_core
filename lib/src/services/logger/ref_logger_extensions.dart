// manifest: startProject
import 'package:app_core/src/providers/logger_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'logger_service.dart';

extension RefExtensions on Ref {
  LoggerService get logger => read(loggerServiceProvider);
}

extension WidgetRefExtensions on WidgetRef {
  LoggerService get logger => read(loggerServiceProvider);
}
