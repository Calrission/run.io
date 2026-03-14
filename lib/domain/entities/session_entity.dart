import 'package:freezed_annotation/freezed_annotation.dart';

part 'session_entity.freezed.dart';
part 'session_entity.g.dart';


@freezed
abstract class SessionEntity with _$SessionEntity {

  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory SessionEntity({
    @JsonKey(name: "access")
    required String accessToken,
    @JsonKey(name: "refresh")
    required String refreshToken,
  }) = _SessionEntity;

  factory SessionEntity.fromJson(Map<String, dynamic> json) =>
      _$SessionEntityFromJson(json);
}
