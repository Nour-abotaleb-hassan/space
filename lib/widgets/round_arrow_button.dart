import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class RoundArrowButton extends StatelessWidget {
  const RoundArrowButton({
    super.key,
    required this.icon,
    required this.onPressed,
  });

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.red,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onPressed,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(icon, color: AppColors.white, size: 22),
        ),
      ),
    );
  }
}
