import 'package:runio/domain/enum/target_time_type.dart';
import 'package:runio/domain/enum/target_type.dart';
import 'package:hive_ce/hive_ce.dart';

part 'target_hive_model.g.dart';

@HiveType(typeId: 0)
class TargetHiveModel {
  @HiveField(0)
  final TargetType type;

  @HiveField(1)
  final TargetTimeType timeType;

  @HiveField(2)
  final double value;

  TargetHiveModel({required this.type, required this.timeType, required this.value});
}