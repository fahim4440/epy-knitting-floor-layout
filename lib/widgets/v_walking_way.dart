import 'package:flutter/material.dart';

import '../utils/colors.dart';
import '../utils/constrains.dart';

class VWalkingWay extends StatelessWidget {
  const VWalkingWay({super.key});

  static const _color = AppColors.border;
  static const _sz = 12.0;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: Constrains.vCorW,
      decoration: BoxDecoration(
        border: Border.symmetric(
          vertical: BorderSide(
            color: AppColors.border.withValues(alpha: 0.35),
            width: 1,
          ),
        ),
      ),
      child: Center(
        child: RotatedBox(
          quarterTurns: 3,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.arrow_forward_rounded, color: _color, size: _sz),
              SizedBox(width: 5),
              Icon(Icons.arrow_forward_rounded, color: _color, size: _sz),
              SizedBox(width: 5),
              Icon(Icons.arrow_forward_rounded, color: _color, size: _sz),
            ],
          ),
        ),
      ),
    );
  }
}