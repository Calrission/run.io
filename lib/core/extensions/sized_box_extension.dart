import 'package:flutter/material.dart';

extension SizedBoxExtension on num {
  SizedBox v() => SizedBox(height: toDouble());
  SizedBox h() => SizedBox(width: toDouble());
}