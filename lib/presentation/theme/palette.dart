import 'package:flutter/material.dart';

class Palette {
  final Color accent;
  final Color darkAccent;
  final Color text;
  final Color hint;
  final Color subText;
  final Color block;
  final Color textOnAccent;
  final Color background;
  final Color red;

  final Brightness brightness;

  const Palette({
    required this.background,
    required this.text,
    required this.hint,
    required this.subText,
    required this.block,
    required this.accent,
    required this.darkAccent,
    required this.textOnAccent,
    required this.red,
    required this.brightness,
  });

  const Palette.dark(): this(
    background: const Color(0xFF111111),
    text: const Color(0xFFFFFFFF),
    subText: const Color(0xFF5D5D5D),
    block: const Color(0xFF171717),
    accent: const Color(0xFF01879A),
    textOnAccent: const Color(0xFFFFFFFF),
    hint: const Color(0xFF5D5D5D),
    red: const Color(0xFFE55B5B),
    darkAccent: const Color(0xFF003138),
    brightness: Brightness.dark
  );

  Palette lerp(Palette other, double t) {
    return Palette(
      background: Color.lerp(background, other.background, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      text: Color.lerp(text, other.text, t)!,
      textOnAccent: Color.lerp(textOnAccent, other.textOnAccent, t)!,
      block: Color.lerp(block, other.block, t)!,
      hint: Color.lerp(hint, other.hint, t)!,
      subText: Color.lerp(subText, other.subText, t)!,
      darkAccent: Color.lerp(darkAccent, other.darkAccent, t)!,
      red: Color.lerp(red, other.red, t)!,
      brightness: other.brightness
    );
  }
}

