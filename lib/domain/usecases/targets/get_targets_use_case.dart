import 'package:get_it/get_it.dart';
import 'package:runio/domain/entities/target_entity.dart';
import 'package:runio/domain/repositories/targets_repository.dart';

class GetTargetsUseCase {
  final TargetsRepository _repository;

  GetTargetsUseCase({TargetsRepository? repository}):
    _repository = repository ?? GetIt.I.get();

  Future<List<TargetEntity>> call(){
    return _repository.fetchTargetsEntity();
  }
}