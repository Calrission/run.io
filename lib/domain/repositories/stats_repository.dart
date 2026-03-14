import 'package:runio/domain/entities/leaderboard_place_entity.dart';
import 'package:runio/domain/entities/stats_entity.dart';

abstract class StatsRepository {
  Future<StatsEntity> fetchStats();
  Future<List<LeaderboardPlaceEntity>> fetchLeaderboard();
}