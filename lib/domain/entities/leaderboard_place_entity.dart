import 'package:freezed_annotation/freezed_annotation.dart';

part 'leaderboard_place_entity.freezed.dart';
part 'leaderboard_place_entity.g.dart';

@Freezed()
abstract class LeaderboardPlaceEntity with _$LeaderboardPlaceEntity {
  @JsonSerializable(fieldRename: FieldRename.snake)
  const factory LeaderboardPlaceEntity({
    required String userId,
    required String email,
    required String username,
    required int totalArea,
    required int totalDistance,
    required int totalRuns,
    required int rank,
  }) = _LeaderboardPlaceEntity;

  factory LeaderboardPlaceEntity.fromJson(Map<String, dynamic> json) =>
      _$LeaderboardPlaceEntityFromJson(json);
}