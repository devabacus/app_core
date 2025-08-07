import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_info_entity.freezed.dart';

@freezed
abstract class UserInfoEntity with _$UserInfoEntity {
  const factory UserInfoEntity({
    required int id,
    required String userIdentifier,
    String? email,
    String? fullName,
    // Добавьте другие поля, если они необходимы в UI
  }) = _UserInfoEntity;
}