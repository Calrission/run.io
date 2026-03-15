import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:dio/dio.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';
import 'package:mocktail/mocktail.dart';
import 'package:runio/core/errors/register_validation_exception.dart';
import 'package:runio/core/errors/server_exception.dart';
import 'package:runio/data/repositories/auth_repository.dart';
import 'package:runio/domain/entities/register_body.dart';
import 'package:runio/domain/entities/session_entity.dart';
import 'package:runio/domain/usecases/auth/register_use_case.dart';

import 'mock/classes/storages.dart';
import 'utils/res.dart';


void main(){
  final dio = Dio();
  final dioAdapter = DioAdapter(dio: dio);

  final repository = AuthRepositoryImpl(dio: dio);
  final storage = MockSessionStorage();
  final registerUseCase = RegisterUseCase(
    repository: repository,
    storage: storage,
  );

  test("success register", () async {
    final dioResponse = await openJsonRes("auth/response_success_register.json");
    dioAdapter.onPost(
      "auth/register/",
        (server) => server.reply(
        200, dioResponse,
        delay: const Duration(milliseconds: 300)
      ),
      data: {
        "email": "test@test.test",
        "username": "string",
        "password": "12345678!aA",
      }
    );
    when(() => storage.saveSession(
      SessionEntity(accessToken: "access", refreshToken: "refresh")
    )).thenAnswer((_) async {});
    final session = await registerUseCase(
      RegisterBody(email: "test@test.test", password: "12345678!aA", username: "string", passwordConfirm: "12345678!aA")
    );
    verify(() => storage.saveSession(
      SessionEntity(accessToken: "access", refreshToken: "refresh")
    )).called(1);
    expect(session, SessionEntity(accessToken: "access", refreshToken: "refresh"));
  });

  test("invalid register - user already exist", () async {
    final dioResponse = await openJsonRes("auth/response_user_already_exist_register.json");
    dioAdapter.onPost(
      "auth/register/",
        (server) => server.reply(
        400, dioResponse,
        delay: const Duration(milliseconds: 300)
      ),
      data: {
        "email": "test@test.test",
        "username": "string",
        "password": "12345678!aA",
      }
    );
    when(() => storage.saveSession(
      SessionEntity(accessToken: "access", refreshToken: "refresh")
    )).thenAnswer((_) async {});
    expect(
      () async => await registerUseCase(
        RegisterBody(email: "test@test.test", password: "12345678!aA", username: "string", passwordConfirm: "12345678!aA")
      ),
      throwsA(predicate(
        (e) => e is ServerException &&
          listEquals(e.errorMessages, ["Пользователь с таким email уже существует."]) &&
          e.originException is DioException
      ))
    );
    verifyNever(() => storage.saveSession(
      SessionEntity(accessToken: "access", refreshToken: "refresh")
    ));
  });

  test("invalid register - short password exception", () async {
    expect(
      () async => await registerUseCase(
        RegisterBody(email: "test@test.test", password: "1234567", username: "string", passwordConfirm: "12345678!aA")
      ),
      throwsA(predicate((e) => e is ShortPasswordException))
    );
    verifyNever(() => storage.saveSession(
      SessionEntity(accessToken: "access", refreshToken: "refresh")
    ));
  });

  test("invalid register - does not contain special characters exception", () async {
    expect(
      () async => await registerUseCase(
        RegisterBody(email: "test@test.test", password: "12345678", username: "string", passwordConfirm: "12345678!aA")
      ),
      throwsA(predicate((e) => e is DoesNotContainSpecialException))
    );
    verifyNever(() => storage.saveSession(
      SessionEntity(accessToken: "access", refreshToken: "refresh")
    ));
  });

  test("invalid register - does not contain big and small letters exception", () async {
    expect(
      () async => await registerUseCase(
        RegisterBody(email: "test@test.test", password: "12345678!a", username: "string", passwordConfirm: "12345678!aA")
      ),
      throwsA(predicate((e) => e is DoesNotContainBigAndSmallException))
    );
    verifyNever(() => storage.saveSession(
      SessionEntity(accessToken: "access", refreshToken: "refresh")
    ));
  });

  test("invalid register - short username exception", () async {
    expect(
      () async => await registerUseCase(
        RegisterBody(email: "test@test.test", password: "12345678!aA", username: "12", passwordConfirm: "12345678!aA")
      ),
      throwsA(predicate((e) => e is ShortUsernameException))
    );
    verifyNever(() => storage.saveSession(
      SessionEntity(accessToken: "access", refreshToken: "refresh")
    ));
  });

  test("invalid register - not valid email exception", () async {
    expect(
      () async => await registerUseCase(
        RegisterBody(email: "testtest.test", password: "12345678!aA", username: "string", passwordConfirm: "12345678!aA")
      ),
      throwsA(predicate((e) => e is NotValidEmailException))
    );
    verifyNever(() => storage.saveSession(
      SessionEntity(accessToken: "access", refreshToken: "refresh")
    ));
  });
}