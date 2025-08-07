library app_core;

// Абстракции данных
export 'src/data/local/database_types.dart';
export 'src/data/local/i_database_service.dart';
export 'src/data/local/i_sync_metadata_local_datasource.dart';

// Логика аутентификации (абстракции)
export 'src/auth/domain/entities/user_info_entity.dart';
export 'src/auth/domain/providers/auth_providers.dart';

// Логика синхронизации
export 'src/sync/base_sync_repository.dart';
export 'src/sync/sync_registry.dart';
export 'src/sync/sync_controller.dart';

// Сервисы
export 'src/services/logger/logger_service.dart';
export 'src/services/logger/ref_logger_extensions.dart';

// Провайдеры
export 'src/providers/logger_provider.dart';