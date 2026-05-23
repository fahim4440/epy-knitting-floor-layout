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
  final String id;
  final String brand;
  final String model;
  final int yearOfOrigin;
  final String diameter;
  final int gauge;
  final double needleNumber;
  final String origin;
  final MachineStatus status;

  const Machine({
    required this.id,
    required this.brand,
    required this.model,
    required this.yearOfOrigin,
    required this.diameter,
    required this.gauge,
    required this.status,
    required this.needleNumber,
    required this.origin,
  });
}