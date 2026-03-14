import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_body.freezed.dart';
part 'login_body.g.dart';

@freezed
abstract class LoginBody with _$LoginBody {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory LoginBody({
    required String email,
    required String password,
  }) = _LoginBody;

  factory LoginBody.fromJson(Map<String, dynamic> json) =>
      _$LoginBodyFromJson(json);
}