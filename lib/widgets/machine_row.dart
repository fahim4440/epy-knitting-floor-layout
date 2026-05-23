import 'package:epyllion_knitting_layout/utils/constrains.dart';
import 'package:flutter/material.dart';

import '../utils/colors.dart';
import 'machine.dart';

class MachineRow extends StatelessWidget {
  final List<String> ids;
  final double? forceWidth;
  final double? forceHeight;
  const MachineRow({super.key, required this.ids, this.forceWidth, this.forceHeight});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: forceWidth,
      height: forceHeight,
      alignment: forceHeight != null ? Alignment.center : null,
      padding: const EdgeInsets.symmetric(
        horizontal: Constrains.machineRowPadH,
        vertical: Constrains.machineRowPadV,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.4),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: ids.map((id) => MachineWidget(id: id)).toList(),
      ),
    );
  }
}