import 'package:flutter/material.dart';

import '../utils/colors.dart';

enum MachineStatus {
  running('Running', AppColors.running),
  idle('Idle', AppColors.idle),
  maintenance('Maintenance', AppColors.maintenance);

  final String label;
  final Color color;
  const MachineStatus(this.label, this.color);
}

class Machine {
  final int id;
  final int machineNumber;
  final MachineStatus machineStatus;
  final String machineBrand;
  final String machineType;
  final String machineTakeDownType;
  final int machineDia;
  final int machineGauge;
  final int installationYear;
  final String cylinderNeedleNumber;
  final String? dialNeedleNumber;
  final String? sinkerNumber;

  const Machine({
    required this.id,
    required this.machineNumber,
    required this.machineStatus,
    required this.machineBrand,
    required this.machineType,
    required this.machineTakeDownType,
    required this.machineDia,
    required this.machineGauge,
    required this.installationYear,
    required this.cylinderNeedleNumber,
    this.dialNeedleNumber,
    this.sinkerNumber
  });
}
