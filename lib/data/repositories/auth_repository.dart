import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:runio/data/utils/cast_zone.dart';
import 'package:runio/domain/entities/login_body.dart';
import 'package:runio/domain/entities/register_body.dart';
import 'package:runio/domain/entities/session_entity.dart';
import 'package:runio/core/errors/incorrect_login_body_exception.dart';
import 'package:runio/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {

  final Dio _dio;

  AuthRepositoryImpl({Dio? dio}) : _dio = dio ?? GetIt.I.get();

  @override
  Future<SessionEntity> login(LoginBody body) async {
    return dioExceptionZone(() async {
      try {
        final response = await _dio.post("auth/login/", data: body.toJson());
        return SessionEntity.fromJson(response.data);
      } on DioException catch (e) {
        if (e.response?.statusCode == 401) {
          throw IncorrectLoginBodyException();
        }
        rethrow;
      }
    });
  }

  @override
  Future<void> logout(String token) async {
    await _dio.post("auth/logout/", data: token);
  }

  @override
  Future<SessionEntity> register(RegisterBody body) async {
    return dioExceptionZone(() async {
      final response = await _dio.post("auth/register/", data: body.toJson());
      return SessionEntity.fromJson(response.data);
    });
  }

  @override
  Future<SessionEntity> refresh(String refreshToken) async {
    final response = await _dio.post("auth/refresh/", data: {
      "refresh": refreshToken
    });
    return SessionEntity.fromJson(response.data);
  }
}