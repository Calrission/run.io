import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_entity.freezed.dart';
part 'user_entity.g.dart';

@Freezed()
abstract class UserEntity with _$UserEntity {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory UserEntity({
    required String id,
    required String username,
    required String email,
    required String totalDuration,
    required int totalDistance,
    required int totalArea,
    required String createdAt,
  }) = _UserEntity;

  factory UserEntity.fromJson(Map<String, dynamic> json) =>
      _$UserEntityFromJson(json);
}