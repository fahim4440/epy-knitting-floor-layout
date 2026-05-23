import 'package:flutter/material.dart';

import '../models/machine.dart';
import '../utils/colors.dart';
import 'status_dot.dart';

class StatusLegend extends StatelessWidget {
  const StatusLegend({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: MachineStatus.values
          .map(
            (s) => Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Row(
                children: [
                  StatusDot(color: s.color),
                  const SizedBox(width: 6),
                  Text(
                    s.label,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
    );
  }
}