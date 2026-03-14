import 'package:flutter/material.dart';
import 'package:runio/presentation/helpers/error_cast_string_helper.dart';
import 'package:runio/presentation/theme/app_theme_extension.dart';
import 'package:runio/presentation/theme/text_styles.dart';

class ErrorPlaceholderWidget extends StatelessWidget {

  final Object error;

  const ErrorPlaceholderWidget({super.key, required this.error});

  @override
  Widget build(BuildContext context) {
    final errorText = ErrorCastStringHelper.cast(error);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.error),
        Text(errorText, style: TS.text.use(context.palette.text))
      ],
    );
  }
}