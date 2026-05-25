import 'package:epyllion_knitting_layout/models/machine.dart';
import 'package:excel/excel.dart';
import 'package:flutter/services.dart';

class Respository {
  Future<List<Machine>> getMachineFromExcel(String floorName) async {
    final byteData = await rootBundle.load('assets/excels/floor_data.xlsx');

    final bytes = byteData.buffer.asUint8List(
      byteData.offsetInBytes,
      byteData.lengthInBytes,
    );

    List<Machine> machines = [];

    var excel = Excel.decodeBytes(bytes);

    // 2. Check if the sheet exists in the workbook
    if (excel.tables.containsKey(floorName)) {
      var sheet = excel.tables[floorName];

      // 3. Extract data from this sheet only
      if (sheet != null) {
        for (var row in sheet.rows.skip(1)) {
          // skip header row if needed
          try {
            final machine = Machine(
              id: 1,
              machineNumber: int.parse(row[0]!.value.toString()),
              machineStatus: row[1]!.value.toString().toLowerCase() == 'running' ? MachineStatus.running : MachineStatus.idle,
              machineBrand: row[2]!.value.toString(),
              machineType: row[3]!.value.toString(),
              machineTakeDownType: row[4]!.value.toString(),
              machineDia: int.parse(row[5]!.value.toString()),
              machineGauge: int.parse(row[6]!.value.toString()),
              installationYear: int.parse(row[7]!.value.toString()),
              cylinderNeedleNumber: row[8]!.value.toString(),
              dialNeedleNumber: row[9]!.value.toString(),
              sinkerNumber: row[10]!.value.toString(),
            );

            machines.add(machine);
          } catch (e) {
            print('Error parsing row: $e');
          }
        }
      }
    } else {
      print('Error: Sheet "$floorName" not found.');
      print('Available sheets: ${excel.tables.keys.toList()}');
    }

    return machines;
  }
}
