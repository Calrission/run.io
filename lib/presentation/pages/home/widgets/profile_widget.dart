import 'package:flutter/material.dart';
import 'package:runio/core/extensions/sized_box_extension.dart';
import 'package:runio/domain/entities/user_entity.dart';
import 'package:runio/presentation/theme/app_theme_extension.dart';
import 'package:runio/presentation/theme/text_styles.dart';

class ProfileWidget extends StatelessWidget {

  final UserEntity userEntity;

  const ProfileWidget({super.key, required this.userEntity});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        vertical: 12,
        horizontal: 16
      ),
      decoration: BoxDecoration(
        color: context.palette.block,
        borderRadius: BorderRadius.circular(14)
      ),
      child: Row(
        spacing: 12,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: 60,
              height: 60,
              color: Colors.grey,
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Привет, ${userEntity.username}", style: TS.username.use(context.palette.text),
                ),
                4.v(),
                Text(
                  "Захвачено ${userEntity.totalArea} км²", style: TS.label.use(context.palette.subText),
                ),
                Text(
                  "Пробегал ${userEntity.totalDistance} км", style: TS.label.use(context.palette.subText),
                ),
              ],
            ),
          ),
          Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: context.palette.accent
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.directions_run, color: context.palette.text, size: 26),
                2.v(),
                Text("Бежать", style: TS.smallIconButton.use(context.palette.text))
              ],
            ),
          ),
        ],
      ),
    );
  }
}