import 'package:app_2/utills/constant/appcolor.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Buttonwidget extends StatefulWidget {
  final String text;
  final VoidCallback optap;
  final IconData? icon;

  const Buttonwidget({
    super.key,
    required this.text,
    required this.optap,
    this.icon,
  });

  @override
  State<Buttonwidget> createState() => _ButtonwidgetState();
}

class _ButtonwidgetState extends State<Buttonwidget> {
  bool isHovering = false;
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => isHovering = true),
      onExit: (_) => setState(() => isHovering = false),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.optap,
          borderRadius: BorderRadius.circular(14),
          onHighlightChanged: (value) {
            setState(() => isPressed = value);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 262,
            height: 56,
            alignment: Alignment.center,

            // press effect
            transform: Matrix4.identity()
              ..scale(isPressed ? 0.96 : 1.0),

            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.primary,
                  AppColors.secondary,
                ],
              ),
              borderRadius: BorderRadius.circular(14),
              boxShadow: isHovering
                  ? [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.4),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ]
                  : [],
            ),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (widget.icon != null) ...[
                  Icon(
                    widget.icon,
                    color: AppColors.white,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                ],

                Text(
                  widget.text,
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.white,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}