import 'package:flutter/material.dart';

import '../utils/colors.dart';
import '../utils/constrains.dart';

class HWalkingWay extends StatelessWidget {
  const HWalkingWay({super.key});

  static const _color = AppColors.border;
  static const _sz = 12.0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: Constrains.hCorH,
      child: Center(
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
    );
  }
}