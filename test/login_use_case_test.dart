import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http_mock_adapter/http_mock_adapter.dart';
import 'package:mocktail/mocktail.dart';
import 'package:runio/data/repositories/auth_repository.dart';
import 'package:runio/domain/entities/login_body.dart';
import 'package:runio/domain/entities/session_entity.dart';
import 'package:runio/core/errors/incorrect_login_body_exception.dart';
import 'package:runio/domain/usecases/auth/login_use_case.dart';

import 'mock/classes/storages.dart';
import 'utils/res.dart';

void main(){
  final dio = Dio();
  final dioAdapter = DioAdapter(dio: dio);

  final repository = AuthRepositoryImpl(dio: dio);
  final storage = MockSessionStorage();

  final loginUseCase = LoginUseCase(
    repository: repository,
    storage: storage,
  );

  test("success login", () async {
    final dioResponse = await openJsonRes("auth/response_success_login.json");
    dioAdapter.onPost(
      "auth/login/",
      (server) => server.reply(
        200, dioResponse,
        delay: const Duration(milliseconds: 300)
      ),
      data: {
        "email": "test@test.test",
        "password": "test"
      }
    );
    when(() => storage.saveSession(
      SessionEntity(accessToken: "access", refreshToken: "refresh")
    )).thenAnswer((_) async {});
    final session = await loginUseCase(
      LoginBody(email: "test@test.test", password: "test")
    );
    verify(() => storage.saveSession(
      SessionEntity(accessToken: "access", refreshToken: "refresh")
    )).called(1);
    expect(session, SessionEntity(accessToken: "access", refreshToken: "refresh"));
  });

  test("incorrect login", () async {
    final dioResponse = await openJsonRes("auth/response_incorrect_login.json");
    dioAdapter.onPost(
      "auth/login/",
      (server) => server.reply(
        401, dioResponse,
        delay: const Duration(milliseconds: 300)
      ),
      data: {
        "email": "test@test.test",
        "password": "test"
      }
    );
    when(() => storage.saveSession(
      SessionEntity(accessToken: "access", refreshToken: "refresh")
    )).thenAnswer((_) async {});
    expect(
      () async => await loginUseCase(
        LoginBody(email: "test@test.test", password: "test")
      ),
      throwsA(predicate(
        (e) => e is IncorrectLoginBodyException
      ))
    );
    verifyNever(() => storage.saveSession(
      SessionEntity(accessToken: "access", refreshToken: "refresh")
    ));
  });
}