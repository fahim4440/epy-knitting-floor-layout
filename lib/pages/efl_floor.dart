import 'package:epyllion_knitting_layout/models/machine.dart';
import 'package:epyllion_knitting_layout/repository/respository.dart';
import 'package:flutter/material.dart';

import '../utils/colors.dart';
import '../utils/constrains.dart';
import '../widgets/h_walking_way.dart';
import '../widgets/machine_row.dart';
import '../widgets/status_legend.dart';
import '../widgets/v_walking_way.dart';
import '../widgets/zone_box.dart';

class EflFloor extends StatefulWidget {
  const EflFloor({super.key});

  static List<String> _range(int from, int to) =>
      List.generate(to - from + 1, (i) => (from + i).toString());

  @override
  State<EflFloor> createState() => _EflFloorState();
}

class _EflFloorState extends State<EflFloor> {
  List<Machine> machines = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMachines();
  }

  Future<void> _loadMachines() async {
    try {
      final loadedMachines = await Respository().getMachineFromExcel('efl');
      setState(() {
        machines = loadedMachines;
        isLoading = false;
      });
    } catch (e) {
      print('Error loading machines: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.bg,
        elevation: 0,
        titleSpacing: 24,
        title: const Row(
          children: [
            Icon(
              Icons.precision_manufacturing,
              color: AppColors.accent,
              size: 22,
            ),
            SizedBox(width: 10),
            Text(
              'EFL KNITTING FLOOR · LIVE LAYOUT',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.w600,
                letterSpacing: 2,
              ),
            ),
          ],
        ),
        actions: const [StatusLegend(), SizedBox(width: 24)],
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : InteractiveViewer(
              constrained: false,
              minScale: 0.2,
              maxScale: 5.0,
              boundaryMargin: const EdgeInsets.all(400),
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          ZoneBox(
                            width: Constrains.leftColW,
                            height: Constrains.machineRowH,
                            label: 'STAIRS',
                            icon: Icons.stairs,
                          ),
                          const HWalkingWay(),
                          ZoneBox(
                            width: Constrains.leftColW,
                            height: Constrains.machineRowH + Constrains.hCorH,
                            label: 'KNITTING\nOFFICE',
                            icon: Icons.business_center,
                          ),
                          MachineRow(
                            ids: const ['18', '19', '20', '21'],
                            machines: machines,
                          ),
                          const HWalkingWay(),
                          MachineRow(
                            ids: const ['31', '32', '33', '34'],
                            machines: machines,
                          ),
                          const HWalkingWay(),
                          MachineRow(
                            ids: const ['44', '45', '46', '47'],
                            machines: machines,
                          ),
                          const HWalkingWay(),
                        ],
                      ),
                      const VWalkingWay(),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          MachineRow(
                            ids: EflFloor._range(1, 8),
                            forceWidth:
                                9 *
                                    (Constrains.mImgSize +
                                        2 * Constrains.mMargH) +
                                2 * Constrains.machineRowPadH,
                            machines: machines,
                          ),
                          const HWalkingWay(),
                          MachineRow(
                            ids: EflFloor._range(9, 17),
                            machines: machines,
                          ),
                          const HWalkingWay(),
                          MachineRow(
                            ids: EflFloor._range(22, 30),
                            machines: machines,
                          ),
                          const HWalkingWay(),
                          MachineRow(
                            ids: EflFloor._range(35, 43),
                            machines: machines,
                          ),
                          const HWalkingWay(),
                          MachineRow(
                            ids: EflFloor._range(48, 56),
                            machines: machines,
                          ),
                          const HWalkingWay(),
                        ],
                      ),
                      const VWalkingWay(),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          MachineRow(
                            ids: const ['65', '66'],
                            forceHeight:
                                Constrains.machineRowH + Constrains.hCorH,
                            machines: machines,
                          ),
                          MachineRow(
                            ids: const ['63', '64'],
                            forceHeight:
                                Constrains.machineRowH + Constrains.hCorH,
                            machines: machines,
                          ),
                          MachineRow(
                            ids: const ['61', '62'],
                            forceHeight:
                                Constrains.machineRowH + Constrains.hCorH,
                            machines: machines,
                          ),
                          MachineRow(
                            ids: const ['59', '60'],
                            forceHeight:
                                Constrains.machineRowH + Constrains.hCorH,
                            machines: machines,
                          ),
                          MachineRow(
                            ids: const ['57', '58'],
                            forceHeight:
                                Constrains.machineRowH + Constrains.hCorH,
                            machines: machines,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
