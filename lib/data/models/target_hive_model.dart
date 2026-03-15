import 'package:runio/domain/entities/target_entity.dart';
import 'package:runio/domain/enum/target_time_type.dart';
import 'package:runio/domain/enum/target_type.dart';
import 'package:hive_ce/hive_ce.dart';

part 'target_hive_model.g.dart';

@HiveType(typeId: 0)
class TargetHiveModel {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final TargetType type;

  @HiveField(2)
  final TargetTimeType timeType;

  @HiveField(3)
  final double value;

  TargetHiveModel({required this.type, required this.timeType, required this.value, required this.id});

  factory TargetHiveModel.fromEntity(TargetEntity entity) {
    return TargetHiveModel(
      type: entity.type,
      timeType: entity.timeType,
      value: entity.value,
      id: entity.id
    );
  }

  TargetEntity toEntity() => TargetEntity(id: id, type: type, timeType: timeType, value: value);
}