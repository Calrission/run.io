import 'package:flutter/material.dart';
import 'package:runio/presentation/theme/app_theme_extension.dart';
import 'package:runio/presentation/theme/text_styles.dart';

class TargetsWidget extends StatelessWidget {
  const TargetsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        vertical: 12,
        horizontal: 16
      ),
      decoration: BoxDecoration(
        color: context.palette.block,
        borderRadius: BorderRadius.circular(14)
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Твоя цель", style: TS.titleBloc.use(context.palette.text)),
              IconButton(
                onPressed: (){

                },
                icon: Icon(Icons.edit),
              )
            ],
          ),
        ],
      ),
    );
  }
}