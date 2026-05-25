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

class EklFloor extends StatefulWidget {
  const EklFloor({super.key});

  static List<String> _range(int from, int to) =>
      List.generate(to - from + 1, (i) => (from + i).toString());

  @override
  State<EklFloor> createState() => _EklFloorState();
}

class _EklFloorState extends State<EklFloor> {
  List<Machine> machines = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMachines();
  }

  Future<void> _loadMachines() async {
    try {
      final loadedMachines = await Respository().getMachineFromExcel('ekl');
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
              'EKL KNITTING FLOOR · LIVE LAYOUT',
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
                      const VWalkingWay(),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const HWalkingWay(),
                          MachineRow(
                            ids: const ['21', '22', '23', '24', '25'],
                            machines: machines,
                          ),
                          const HWalkingWay(),
                          MachineRow(
                            ids: const ['11', '12', '13', '14', '15'],
                            machines: machines,
                          ),
                          const HWalkingWay(),
                          MachineRow(
                            ids: const ['1', '2', '3', '4', '5'],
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
                          const HWalkingWay(),
                          MachineRow(
                            ids: const ['26', '27', '28', '29'],
                            machines: machines,
                          ),
                          const HWalkingWay(),
                          MachineRow(
                            ids: const ['16', '17', '18', '19'],
                            machines: machines,
                          ),
                          const HWalkingWay(),
                          MachineRow(
                            ids: const ['6', '7', '8', '9'],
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
                          ZoneBox(
                            width: 82,
                            height: Constrains.machineRowH,
                            label: 'GREY-QC',
                            icon: Icons.engineering,
                          ),
                          MachineRow(
                            ids: const ['20'],
                            forceHeight:
                                Constrains.machineRowH + Constrains.hCorH,
                            machines: machines,
                          ),
                          MachineRow(
                            ids: const ['10'],
                            forceHeight:
                                Constrains.machineRowH + Constrains.hCorH,
                            machines: machines,
                          ),
                          ZoneBox(
                            width: 82,
                            height: Constrains.machineRowH,
                            label: 'KNITTING\nOFFICE',
                            icon: Icons.business_center,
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
