import 'package:get_it/get_it.dart';
import 'package:runio/domain/repositories/targets_repository.dart';

class DeleteTargetUseCase {
  final TargetsRepository _repository;

  DeleteTargetUseCase({TargetsRepository? repository}) : _repository = repository ?? GetIt.I.get();

  Future<void> call(String entityId) async {
    await _repository.deleteTarget(entityId);
  }
}