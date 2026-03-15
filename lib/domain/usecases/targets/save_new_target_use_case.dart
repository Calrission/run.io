import 'package:get_it/get_it.dart';
import 'package:runio/domain/entities/target_entity.dart';
import 'package:runio/domain/repositories/targets_repository.dart';

class SaveNewTargetUseCase {
  final TargetsRepository _repository;

  SaveNewTargetUseCase({TargetsRepository? repository}):
    _repository = repository ?? GetIt.I.get();

  Future<void> call(TargetEntity targetEntity) async {
    await _repository.addTarget(targetEntity);
  }
}