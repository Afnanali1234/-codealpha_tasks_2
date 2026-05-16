import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../constant/appcolor.dart';
class Textwidget extends StatelessWidget {
  final String text;
  final FontWeight fontWeight;
  final double size;
  final Color color;
  final double letterSpacing;
  final TextAlign textAlign;
  const Textwidget({super.key,required this.text,
    this.fontWeight=FontWeight.bold,
    this.size = 30,
    this.color = Colors.white,
    this.letterSpacing = 2,
  this.textAlign=TextAlign.center});

  @override
  Widget build(BuildContext context) {
    return Text(text, style: GoogleFonts.manrope(fontSize:size,
        fontWeight: fontWeight,letterSpacing: letterSpacing,color:color));
  }
}
