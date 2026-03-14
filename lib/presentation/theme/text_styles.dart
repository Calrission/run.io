import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract class TS {
  static TextStyle title = GoogleFonts.inter(
    fontSize: 24,
    fontWeight: FontWeight.w600
  );

  static TextStyle subTitle = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.normal
  );

  static TextStyle button = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w500
  );

  static TextStyle label = GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.normal
  );

  static TextStyle text = GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.normal
  );

  static TextStyle username = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w500
  );

  static TextStyle smallIconButton = GoogleFonts.inter(
    fontSize: 10,
    fontWeight: FontWeight.bold
  );

  static TextStyle titleBloc = GoogleFonts.inter(
    fontSize: 18,
    fontWeight: FontWeight.w500
  );

  static TextStyle titleEvent = GoogleFonts.inter(
    fontSize: 18,
    fontWeight: FontWeight.w900
  );

  static TextStyle errorTitle = GoogleFonts.inter(
    fontSize: 24,
    fontWeight: FontWeight.bold
  );

  static TextStyle titleBlock = GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w800
  );
}

extension InContext on TextStyle {
  TextStyle use(Color color) => copyWith(color: color);
}