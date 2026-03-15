import 'package:get_it/get_it.dart';
import 'package:runio/domain/entities/target_entity.dart';
import 'package:runio/domain/repositories/targets_repository.dart';

class UpdateProgressTargetUseCase {
  final TargetsRepository _repository;

  UpdateProgressTargetUseCase({TargetsRepository? repository}):
    _repository = repository ?? GetIt.I.get();

  Future<TargetEntity> call(TargetEntity entity, double newValue) async {
    final updatedEntity = entity.copyWith(value: newValue);
    await _repository.updateTarget(updatedEntity);
    return updatedEntity;
  }
}