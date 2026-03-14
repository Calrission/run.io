import 'package:get_it/get_it.dart';
import 'package:runio/domain/entities/leaderboard_place_entity.dart';
import 'package:runio/domain/repositories/stats_repository.dart';

class GetLeaderboardUseCase {
  final StatsRepository _repository;

  GetLeaderboardUseCase({StatsRepository? repository}):
    _repository = repository ?? GetIt.I.get();
  
  Future<List<LeaderboardPlaceEntity>> call() async {
    return _repository.fetchLeaderboard();
  }
}