import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../entities/user_info_entity.dart';

part 'auth_providers.g.dart';

@riverpod
Stream<UserInfoEntity?> userInfoStream(ref) {
  throw UnimplementedError('userInfoStreamProvider must be overridden');
}

@riverpod
UserInfoEntity? currentUser(Ref ref) {
  final asyncUserInfo = ref.watch(userInfoStreamProvider);

  // Используем .when для безопасного извлечения данных.
  // Это более надежный способ, который работает всегда.
  return asyncUserInfo.when(
    data: (userInfo) => userInfo, // Если есть данные, возвращаем их
    loading: () => null,           // Если идет загрузка, возвращаем null
    error: (err, stack) => null,   // Если ошибка, возвращаем null
  );
}

@riverpod
bool isAuthenticated(ref) {
  return ref.watch(currentUserProvider) != null;
}

// Провайдеры для данных сессии, которые будут переопределены в основном приложении
@riverpod
String? currentCustomerId(ref) {
  throw UnimplementedError('currentCustomerIdProvider must be overridden');
}