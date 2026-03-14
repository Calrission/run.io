import 'package:flutter/material.dart';
import 'package:runio/di/di_container.dart';

class DiContainerWidget extends StatelessWidget {

  final DiContainer container;
  final Widget child;

  const DiContainerWidget({
    super.key,
    required this.container,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    container.inject();
    return child;
  }
}