import 'package:get_it/get_it.dart';
import 'package:runio/domain/repositories/auth_repository.dart';
import 'package:runio/domain/storages/session_storage.dart';

class LogoutUseCase {
  final AuthRepository _repository;
  final SessionStorage _storage;

  LogoutUseCase({AuthRepository? repository, SessionStorage? storage}):
    _repository = repository ?? GetIt.I.get(),
    _storage = storage ?? GetIt.I.get();

  Future<void> call() async {
    final session = await _storage.getSession();
    if (session == null){
      return;
    }
    await _storage.clearSession();
    await _repository.logout(session.refreshToken);
  }
}