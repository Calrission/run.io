import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:runio/data/utils/cast_zone.dart';
import 'package:runio/domain/entities/leaderboard_place_entity.dart';
import 'package:runio/domain/entities/stats_entity.dart';
import 'package:runio/domain/repositories/stats_repository.dart';

class StatsRepositoryImpl extends StatsRepository {

  final Dio _dio;

  StatsRepositoryImpl({Dio? dio}): _dio = dio ?? GetIt.I.get();

  @override
  Future<StatsEntity> fetchStats() {
    return dioExceptionZone(() async {
      final response = await _dio.get("stats", options: Options(
        headers: {
          "Authorization": ""
        }
      ));
      return StatsEntity.fromJson(response.data);
    });
  }

  @override
  Future<List<LeaderboardPlaceEntity>> fetchLeaderboard() {
    return dioExceptionZone(() async {
      final response = await _dio.get("leaderboard", options: Options(
        headers: {
          "Authorization": ""
        }
      ));
      return (response.data as List).map(
        (e) => LeaderboardPlaceEntity.fromJson(e)
      ).toList();
    });
  }
}