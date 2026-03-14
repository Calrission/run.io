import 'dart:io';
import 'package:hive_ce/hive.dart';
import 'package:runio/hive_registrar.g.dart';

class HiveHelper {
  static void setup(){
    final path = Directory.current.path;
    Hive
      ..init(path)
      ..registerAdapters();
  }
}