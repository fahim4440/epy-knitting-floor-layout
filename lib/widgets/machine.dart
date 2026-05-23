import 'dart:ui';

import 'package:flutter/material.dart';

import '../models/machine.dart';
import '../utils/constrains.dart';
import 'manage_machine_dialog.dart';

class MachineWidget extends StatefulWidget {
  final String id;
  const MachineWidget({super.key, required this.id});

  @override
  State<MachineWidget> createState() => _MachineWidgetState();
}

class _MachineWidgetState extends State<MachineWidget> {
  bool _hovered = false;

  // ── SAMPLE DATA ──────────────────────────────────────────────────────────────
  final List<Machine> _allMachines = List.generate(66, (i) {
    const brands = ['Mayer & Cie', 'Fukuhara', 'Pailung', 'Terrot', 'Santoni'];
    const models = ['MV4-3.2 II', 'V-LEC4BA', 'KSE-3F', 'I-3P 248'];
    return Machine(
      id: (i + 1).toString().padLeft(2, '0'),
      brand: brands[i % brands.length],
      model: models[i % models.length],
      yearOfOrigin: 2013 + (i % 12),
      diameter: '${28 + (i % 6) * 2}"',
      gauge: 18 + (i % 6) * 4,
      status: MachineStatus.values[i % 3],
      needleNumber: const [
        141.58,
        153.40,
        157.32,
        163.44,
        169.56,
        175.68,
      ][i % 6],
      origin: const {
        'Mayer & Cie': 'Germany',
        'Fukuhara': 'Japan',
        'Pailung': 'Taiwan',
        'Terrot': 'Germany',
        'Santoni': 'Italy',
      }[brands[i % brands.length]]!,
    );
  });

  Machine _machineById(String id) => _allMachines.firstWhere((m) => m.id == id);

  void _showMachineDialog(BuildContext context, Machine machine) {
    // Capture machine center x in global coordinates before dialog opens
    final box = context.findRenderObject()! as RenderBox;
    final machineCenterGlobalX = box
        .localToGlobal(Offset(box.size.width / 2, 0))
        .dx;

    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Machine details',
      barrierColor: Colors.black.withValues(alpha: 0.55),
      transitionDuration: const Duration(milliseconds: 280),
      pageBuilder: (_, anim1, anim2) => const SizedBox.shrink(),
      transitionBuilder: (ctx, anim, secAnim, child) {
        final curved = CurvedAnimation(parent: anim, curve: Curves.elasticOut);
        // Compute tail tip x relative to bubble's left edge
        final screenW = MediaQuery.of(ctx).size.width;
        final bubbleLeft = (screenW - MangaMachineDialog.bubbleW) / 2;
        final tailTipX = (machineCenterGlobalX - bubbleLeft).clamp(
          24.0,
          MangaMachineDialog.bubbleW - 24.0,
        );
        return BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 8 * anim.value,
            sigmaY: 8 * anim.value,
          ),
          child: Opacity(
            opacity: anim.value.clamp(0.0, 1.0),
            child: Transform.scale(
              scale: 0.75 + 0.25 * curved.value,
              child: MangaMachineDialog(machine: machine, tailTipX: tailTipX),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final machine = _machineById(widget.id);
    final c = machine.status.color;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: () => _showMachineDialog(context, machine),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          margin: const EdgeInsets.symmetric(horizontal: Constrains.mMargH),
          transform: Matrix4.translationValues(0.0, _hovered ? -4.0 : 0.0, 0.0),
          decoration: _hovered
              ? BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  boxShadow: [
                    BoxShadow(color: c.withValues(alpha: 0.45), blurRadius: 16),
                  ],
                )
              : null,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // PNG image — the machine visual
              Image.asset(
                'assets/images/knitting_machine.png',
                width: Constrains.mImgSize,
                height: Constrains.mImgSize,
                fit: BoxFit.contain,
                errorBuilder: (_, err, stack) => SizedBox(
                  width: Constrains.mImgSize,
                  height: Constrains.mImgSize,
                  child: Icon(
                    Icons.precision_manufacturing,
                    color: c.withValues(alpha: 0.6),
                    size: 32,
                  ),
                ),
              ),
              // Status color bar
              Container(
                width: Constrains.mImgSize,
                height: 3,
                color: c.withValues(alpha: 0.85),
              ),
              const SizedBox(height: 2),
              // Machine number — color = status
              Text(
                machine.id,
                style: TextStyle(
                  color: c,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.5,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
