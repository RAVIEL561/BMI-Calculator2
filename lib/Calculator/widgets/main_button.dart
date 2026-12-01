import 'package:flutter/material.dart';
import 'package:app2/core/colors.dart';

class MainButton extends StatefulWidget {
  final VoidCallback? onPressed;

  const MainButton({super.key, this.onPressed});

  @override
  State<MainButton> createState() => _MainButtonState();
}

class _MainButtonState extends State<MainButton> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(6),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(16)),
          backgroundColor: AppColors.primaryColor,
          minimumSize: const Size(double.infinity, 60),
        ),
        onPressed: widget.onPressed ?? () {
        },
        child: const Text(
          "calculate",
          style: TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}