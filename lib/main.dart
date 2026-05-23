import 'package:flutter/material.dart';

import 'pages/efl_floor.dart';
import 'utils/colors.dart';

void main() => runApp(const KnittingFloorApp());

class KnittingFloorApp extends StatelessWidget {
  const KnittingFloorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Knitting Floor',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: AppColors.bg),
      home: const EflFloor(),
    );
  }
}
