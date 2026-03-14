import 'package:flutter/cupertino.dart';
import 'package:runio/di/app_di_container.dart';
import 'package:runio/presentation/app.dart';

void main(){
  final container = AppDiContainer();
  container.inject();
  runApp(MyApp());
}