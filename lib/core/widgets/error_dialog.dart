import 'package:flutter/material.dart';
import 'package:runio/presentation/helpers/error_cast_string_helper.dart';
import 'package:runio/presentation/theme/app_theme_extension.dart';
import 'package:runio/presentation/theme/text_styles.dart';

class ErrorDialog extends StatelessWidget {
  final Object error;

  const ErrorDialog({super.key, required this.error});

  static void show(BuildContext context, Object error){
    showDialog(
      context: context,
      builder: (context) => ErrorDialog(error: error)
    );
  }

  @override
  Widget build(BuildContext context) {
    final textError = ErrorCastStringHelper.cast(error);
    return AlertDialog(
      backgroundColor: context.palette.background,
      title: Text('Ошибка', style: TS.title.use(context.palette.text)),
      content: Text(textError, style: TS.text.use(context.palette.text)),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text('Ок', style: TS.button.use(context.palette.accent)),
        ),
      ],
    );
  }
}