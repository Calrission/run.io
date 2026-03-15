import 'package:get_it/get_it.dart';
import 'package:runio/domain/entities/login_body.dart';
import 'package:runio/domain/entities/session_entity.dart';
import 'package:runio/domain/repositories/auth_repository.dart';
import 'package:runio/domain/storages/session_storage.dart';

class LoginUseCase {
  final AuthRepository _repository;
  final SessionStorage _storage;

  LoginUseCase({AuthRepository? repository, SessionStorage? storage}):
    _repository = repository ?? GetIt.I.get(),
    _storage = storage ?? GetIt.I.get();

  Future<SessionEntity> call(LoginBody loginBody) async {
    final session = await _repository.login(loginBody);
    await _storage.saveSession(session);
    return session;
  }
}