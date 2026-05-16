import 'package:flutter/material.dart';

class SaveQuoteButton extends StatelessWidget {
  final VoidCallback onTap;

  const SaveQuoteButton({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 55,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(
            colors: [
              Color(0xFF7C3AED),
              Color(0xFF2563EB),
            ],
          ),
        ),
        child: const Text(
          "SAVE QUOTE",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}