import 'package:flutter/material.dart';
import 'package:runio/presentation/theme/app_theme_extension.dart';
import 'package:runio/presentation/theme/text_styles.dart';

class InputField extends StatefulWidget {

  final String? hint;
  final String label;
  final bool enable;
  final bool enableObscure;
  final TextEditingController? controller;

  const InputField({
    super.key,
    required this.label,
    this.enable = true,
    this.hint,
    this.controller,
    this.enableObscure = false
  });

  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {

  bool visibleText = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(widget.label, style: TS.label.use(context.palette.text)),
        TextField(
          controller: widget.controller,
          enabled: widget.enable,
          style: TS.text.use(context.palette.text),
          obscureText: visibleText && widget.enableObscure,
          decoration: InputDecoration(
            filled: true,
            contentPadding: EdgeInsetsGeometry.symmetric(
              horizontal: 14,
              vertical: 12
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Colors.transparent
              )
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Colors.transparent
              )
            ),
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: Colors.transparent
              )
            ),
            suffixIcon: (widget.enableObscure) ? GestureDetector(
              onTap: (){
                setState(() {
                  visibleText = !visibleText;
                });
              },
              child: Icon(
                (visibleText) ? Icons.visibility_off : Icons.visibility,
                size: 17,
                color: context.palette.hint,
              ),
            ) : null,
            fillColor: context.palette.block,
            hintText: widget.hint,
            hintStyle: TS.text.use(context.palette.hint),
            border: InputBorder.none
          ),
        ),
      ],
    );
  }
}