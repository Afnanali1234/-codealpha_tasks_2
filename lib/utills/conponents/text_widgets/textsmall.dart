import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../constant/appcolor.dart';

class Textsmallwidget extends StatelessWidget {
  final String text;
  final FontWeight fontWeight;
  final double size;
  final double letterSpacing;
  final Color color;

  const Textsmallwidget({
    super.key,
    required this.text,
    this.fontWeight = FontWeight.bold,
    this.size = 25,
    this.letterSpacing = 2,
    this.color = const Color(0xFF7A7581),
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: GoogleFonts.manrope(
        fontSize: size,
        fontWeight: fontWeight,
        letterSpacing: letterSpacing,
        color: color,
      ),
    );
  }
}