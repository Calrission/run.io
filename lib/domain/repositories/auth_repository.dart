import 'package:runio/domain/entities/login_body.dart';
import 'package:runio/domain/entities/register_body.dart';
import 'package:runio/domain/entities/session_entity.dart';

abstract class AuthRepository {
  Future<SessionEntity> login(LoginBody body);
  Future<SessionEntity> refresh(String refreshToken);
  Future<SessionEntity> register(RegisterBody body);
  Future<void> logout(String token);
}