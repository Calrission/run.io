import 'package:get_it/get_it.dart';
import 'package:runio/domain/entities/session_entity.dart';
import 'package:runio/domain/storages/session_storage.dart';

class GetAuthSessionUseCase {
  final SessionStorage _storage;

  GetAuthSessionUseCase({SessionStorage? storage}): _storage = storage ?? GetIt.I.get();

  Future<SessionEntity?> call() async {
    return _storage.getSession();
  }
}