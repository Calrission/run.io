import 'package:freezed_annotation/freezed_annotation.dart';

part 'register_body.freezed.dart';
part 'register_body.g.dart';

@freezed
abstract class RegisterBody with _$RegisterBody {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory RegisterBody({
    required String username,
    required String email,
    required String password,
    required String passwordConfirm,
  }) = _RegisterBody;

  factory RegisterBody.fromJson(Map<String, dynamic> json) =>
      _$RegisterBodyFromJson(json);
}
