import 'package:flutter/material.dart';

import '../models/machine.dart';
import 'bubble_painter.dart';
import 'manage_details_row.dart';
import 'manage_status_badge.dart';

class MangaMachineDialog extends StatelessWidget {
  final Machine machine;
  final double tailTipX;
  const MangaMachineDialog({
    super.key,
    required this.machine,
    required this.tailTipX,
  });

  static const double _tailH = 34;
  static const double bubbleW = 600;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material(
        color: Colors.transparent,
        child: CustomPaint(
          painter: BubblePainter(tailTipX: tailTipX),
          child: SizedBox(
            width: bubbleW,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 22, 24, 22 + _tailH),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 110,
                        height: 110,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEEECDA),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.black, width: 2),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: Image.asset(
                            'assets/images/knitting_machine.png',
                            fit: BoxFit.contain,
                            errorBuilder: (_, err, stack) => const Icon(
                              Icons.precision_manufacturing,
                              color: Colors.black45,
                              size: 56,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                'MACHINE #${machine.machineNumber}',
                                style: const TextStyle(
                                  color: Color(0xFFFFFDE7),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 2,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              machine.machineBrand,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                                height: 1.1,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              machine.machineType,
                              style: const TextStyle(
                                color: Color(0xFF555555),
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 10),
                            MangaStatusBadge(status: machine.machineStatus),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(height: 2, color: Colors.black),
                  const SizedBox(height: 12),
                  MangaDetailRow(
                    label: 'Installation Year',
                    value: machine.installationYear.toString(),
                  ),
                  MangaDetailRow(
                    label: 'Diameter',
                    value: machine.machineDia.toString(),
                  ),
                  MangaDetailRow(
                    label: 'Gauge',
                    value: '${machine.machineGauge} G',
                  ),
                  MangaDetailRow(
                    label: 'Cylinder Needle Number',
                    value: machine.cylinderNeedleNumber,
                  ),
                  MangaDetailRow(
                    label: machine.machineType == 'SJ' ? 'Sinker Number' : machine.machineType == 'Fleece' ? 'Sinker Number' : 'Dial Needle Number',
                    value: machine.machineType == 'SJ' ? machine.sinkerNumber.toString() : machine.machineType == 'Fleece' ? machine.sinkerNumber.toString() : machine.dialNeedleNumber.toString(),
                  ),
                  MangaDetailRow(
                    label: 'Take Down Type',
                    value: machine.machineTakeDownType,
                  ),
                  const SizedBox(height: 4),
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'CLOSE ✕',
                          style: TextStyle(
                            color: Color(0xFFFFFDE7),
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
