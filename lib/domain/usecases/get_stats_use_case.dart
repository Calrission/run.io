import 'package:get_it/get_it.dart';
import 'package:runio/domain/entities/stats_entity.dart';
import 'package:runio/domain/repositories/stats_repository.dart';

class GetStatsUseCase {
  final StatsRepository _repository;

  GetStatsUseCase({StatsRepository? repository}):
    _repository = repository ?? GetIt.I.get();

  Future<StatsEntity> call() async {
    return _repository.fetchStats();
  }
}