import 'dart:ui';
import 'package:flutter/material.dart';

void main() => runApp(const KnittingFloorApp());

// ── THEME ────────────────────────────────────────────────────────────────────
class AppColors {
  static const bg = Color(0xFF0A0E1A);
  static const surface = Color(0xFF131826);
  static const surfaceLight = Color(0xFF1C2333);
  static const border = Color(0xFF2A3245);
  static const accent = Color(0xFF00E5FF);
  static const running = Color(0xFF00E676);
  static const idle = Color(0xFFFFAB00);
  static const maintenance = Color(0xFFFF5252);
  static const textPrimary = Color(0xFFF5F7FA);
  static const textSecondary = Color(0xFF8B95A7);
}

// ── ENTITIES ─────────────────────────────────────────────────────────────────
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
    needleNumber: const [141.58, 153.40, 157.32, 163.44, 169.56, 175.68][i % 6],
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

// ── LAYOUT CONSTANTS ─────────────────────────────────────────────────────────
// Machine image size
const double _mImgSize = 56.0;
// Space below image: status bar (3) + gap (2) + label text (~13) = 18
const double _mLabelArea = 18.0;
// Total machine widget height
const double _mTotalH = _mImgSize + _mLabelArea; // 74
// Horizontal margin per side
const double _mMargH = 4.0;
// Bay padding
const double _bayPadH = 8.0;
const double _bayPadV = 8.0;
// bayH = _mTotalH + 2*_bayPadV = 90
const double _bayH = _mTotalH + 2 * _bayPadV;
// leftColW = 4 × (_mImgSize + 2*_mMargH) + 2*_bayPadH = 272
const double _leftColW = 4 * (_mImgSize + 2 * _mMargH) + 2 * _bayPadH;
// Corridor sizes
const double _hCorH = 28.0;
const double _vCorW = 44.0;

// ── APP ───────────────────────────────────────────────────────────────────────
class KnittingFloorApp extends StatelessWidget {
  const KnittingFloorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Knitting Floor',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(scaffoldBackgroundColor: AppColors.bg),
      home: const FloorLayoutPage(),
    );
  }
}

// ── FLOOR LAYOUT PAGE ─────────────────────────────────────────────────────────
class FloorLayoutPage extends StatelessWidget {
  const FloorLayoutPage({super.key});

  static List<String> _range(int from, int to) => List.generate(
    to - from + 1,
    (i) => (from + i).toString().padLeft(2, '0'),
  );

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
        actions: const [_StatusLegend(), SizedBox(width: 24)],
      ),
      body: InteractiveViewer(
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
                // ── LEFT COLUMN ──────────────────────────────────────────
                // Stairs + Knitting Office + 3 machine rows, each separated
                // by a horizontal aisle label
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _ZoneBox(
                      width: _leftColW,
                      height: _bayH,
                      label: 'STAIRS',
                      icon: Icons.stairs,
                    ),
                    const _HAisle(),
                    _ZoneBox(
                      width: _leftColW,
                      height: _bayH + _hCorH,
                      label: 'KNITTING\nOFFICE',
                      icon: Icons.business_center,
                    ),
                    _Bay(ids: const ['18', '19', '20', '21']),
                    const _HAisle(),
                    _Bay(ids: const ['31', '32', '33', '34']),
                    const _HAisle(),
                    _Bay(ids: const ['44', '45', '46', '47']),
                    const _HAisle(),
                  ],
                ),
                // ── VERTICAL AISLE ───────────────────────────────────────
                const _VAisle(),
                // ── MIDDLE COLUMN ────────────────────────────────────────
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _Bay(
                      ids: _range(1, 8),
                      forceWidth: 9 * (_mImgSize + 2 * _mMargH) + 2 * _bayPadH,
                    ),
                    const _HAisle(),
                    _Bay(ids: _range(9, 17)),
                    const _HAisle(),
                    _Bay(ids: _range(22, 30)),
                    const _HAisle(),
                    _Bay(ids: _range(35, 43)),
                    const _HAisle(),
                    _Bay(ids: _range(48, 56)),
                    const _HAisle(),
                  ],
                ),
                // ── VERTICAL AISLE ───────────────────────────────────────
                const _VAisle(),
                // ── RIGHT COLUMN ─────────────────────────────────────────
                // No aisle markers — each bay absorbs the aisle height
                Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Bay(ids: const ['65', '66'], forceHeight: _bayH + _hCorH),
                    _Bay(ids: const ['63', '64'], forceHeight: _bayH + _hCorH),
                    _Bay(ids: const ['61', '62'], forceHeight: _bayH + _hCorH),
                    _Bay(ids: const ['59', '60'], forceHeight: _bayH + _hCorH),
                    _Bay(ids: const ['57', '58'], forceHeight: _bayH + _hCorH),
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

// ── BAY ───────────────────────────────────────────────────────────────────────
class _Bay extends StatelessWidget {
  final List<String> ids;
  final double? forceWidth;
  final double? forceHeight;
  const _Bay({required this.ids, this.forceWidth, this.forceHeight});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: forceWidth,
      height: forceHeight,
      alignment: forceHeight != null ? Alignment.center : null,
      padding: const EdgeInsets.symmetric(
        horizontal: _bayPadH,
        vertical: _bayPadV,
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

// ── ZONE BOX (Stairs / Knitting Office) ──────────────────────────────────────
class _ZoneBox extends StatelessWidget {
  final double width;
  final double height;
  final String label;
  final IconData? icon;

  const _ZoneBox({
    required this.width,
    required this.height,
    required this.label,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border, width: 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (icon != null) ...[
            Icon(icon, color: AppColors.textSecondary, size: 14),
            const SizedBox(height: 3),
          ],
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 9,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// ── HORIZONTAL AISLE ─────────────────────────────────────────────────────────
class _HAisle extends StatelessWidget {
  const _HAisle();

  static const _color = AppColors.border;
  static const _sz = 12.0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _hCorH,
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.arrow_forward_rounded, color: _color, size: _sz),
            SizedBox(width: 5),
            Icon(Icons.arrow_forward_rounded, color: _color, size: _sz),
            SizedBox(width: 5),
            Icon(Icons.arrow_forward_rounded, color: _color, size: _sz),
          ],
        ),
      ),
    );
  }
}

// ── VERTICAL AISLE ────────────────────────────────────────────────────────────
class _VAisle extends StatelessWidget {
  const _VAisle();

  static const _color = AppColors.border;
  static const _sz = 12.0;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: _vCorW,
      decoration: BoxDecoration(
        border: Border.symmetric(
          vertical: BorderSide(
            color: AppColors.border.withValues(alpha: 0.35),
            width: 1,
          ),
        ),
      ),
      child: Center(
        child: RotatedBox(
          quarterTurns: 3,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Icon(Icons.arrow_forward_rounded, color: _color, size: _sz),
              SizedBox(width: 5),
              Icon(Icons.arrow_forward_rounded, color: _color, size: _sz),
              SizedBox(width: 5),
              Icon(Icons.arrow_forward_rounded, color: _color, size: _sz),
            ],
          ),
        ),
      ),
    );
  }
}

// ── MACHINE WIDGET ────────────────────────────────────────────────────────────
// No card view — just the machine number colored by status, centered.
class MachineWidget extends StatefulWidget {
  final String id;
  const MachineWidget({super.key, required this.id});

  @override
  State<MachineWidget> createState() => _MachineWidgetState();
}

class _MachineWidgetState extends State<MachineWidget> {
  bool _hovered = false;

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
          margin: const EdgeInsets.symmetric(horizontal: _mMargH),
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
                width: _mImgSize,
                height: _mImgSize,
                fit: BoxFit.contain,
                errorBuilder: (_, err, stack) => SizedBox(
                  width: _mImgSize,
                  height: _mImgSize,
                  child: Icon(
                    Icons.precision_manufacturing,
                    color: c.withValues(alpha: 0.6),
                    size: 32,
                  ),
                ),
              ),
              // Status color bar
              Container(
                width: _mImgSize,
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

// ── STATUS DOT ────────────────────────────────────────────────────────────────
class _StatusDot extends StatelessWidget {
  final Color color;
  const _StatusDot({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.7), blurRadius: 6),
        ],
      ),
    );
  }
}

// ── MANGA SPEECH BUBBLE DIALOG ────────────────────────────────────────────────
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

// ── MANGA BUBBLE PAINTER ──────────────────────────────────────────────────────
class _BubblePainter extends CustomPainter {
  final double tailTipX;
  const _BubblePainter({required this.tailTipX});

  static const double _r = 18;
  static const double _tailH = 34;
  static const double _tailHalfW = 30.0;

  @override
  void paint(Canvas canvas, Size size) {
    final bodyH = size.height - _tailH;
    final tipX = tailTipX.clamp(24.0, size.width - 24.0);
    final tailLeft = (tipX - _tailHalfW).clamp(8.0, size.width - 68.0);
    final tailRight = tailLeft + _tailHalfW * 2;

    final fill = Paint()
      ..color = const Color(0xFFFFFDE7)
      ..style = PaintingStyle.fill;

    final stroke = Paint()
      ..color = Colors.black
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeJoin = StrokeJoin.round
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(_r, 0)
      ..lineTo(size.width - _r, 0)
      ..arcToPoint(
        Offset(size.width, _r),
        radius: const Radius.circular(_r),
        clockwise: true,
      )
      ..lineTo(size.width, bodyH - _r)
      ..arcToPoint(
        Offset(size.width - _r, bodyH),
        radius: const Radius.circular(_r),
        clockwise: true,
      )
      ..lineTo(tailRight, bodyH)
      ..lineTo(tipX, size.height)
      ..lineTo(tailLeft, bodyH)
      ..lineTo(_r, bodyH)
      ..arcToPoint(
        Offset(0, bodyH - _r),
        radius: const Radius.circular(_r),
        clockwise: true,
      )
      ..lineTo(0, _r)
      ..arcToPoint(
        Offset(_r, 0),
        radius: const Radius.circular(_r),
        clockwise: true,
      )
      ..close();

    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);
  }

  @override
  bool shouldRepaint(_BubblePainter old) => old.tailTipX != tailTipX;
}

// ── MANGA MACHINE DIALOG ──────────────────────────────────────────────────────
class MangaMachineDialog extends StatelessWidget {
  final Machine machine;
  final double tailTipX;
  const MangaMachineDialog({
    super.key,
    required this.machine,
    required this.tailTipX,
  });

  static const double _tailH = 34;
  static const double bubbleW = 460;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material(
        color: Colors.transparent,
        child: CustomPaint(
          painter: _BubblePainter(tailTipX: tailTipX),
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
                                'MACHINE #${machine.id}',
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
                              machine.brand,
                              style: const TextStyle(
                                color: Colors.black,
                                fontSize: 22,
                                fontWeight: FontWeight.w900,
                                height: 1.1,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              machine.model,
                              style: const TextStyle(
                                color: Color(0xFF555555),
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 10),
                            _MangaStatusBadge(status: machine.status),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(height: 2, color: Colors.black),
                  const SizedBox(height: 12),
                  _MangaDetailRow(
                    label: 'Installation Year',
                    value: machine.yearOfOrigin.toString(),
                  ),
                  _MangaDetailRow(
                    label: 'Origin',
                    value: machine.origin.toString(),
                  ),
                  _MangaDetailRow(label: 'Diameter', value: machine.diameter),
                  _MangaDetailRow(label: 'Gauge', value: '${machine.gauge} G'),
                  _MangaDetailRow(
                    label: 'Needle Number',
                    value: machine.needleNumber.toStringAsFixed(2),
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

class _MangaStatusBadge extends StatelessWidget {
  final MachineStatus status;
  const _MangaStatusBadge({required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: status.color,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: Colors.black, width: 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: const BoxDecoration(
              color: Colors.black,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            '${status.label.toUpperCase()}!',
            style: const TextStyle(
              color: Colors.black,
              fontSize: 11,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}

class _MangaDetailRow extends StatelessWidget {
  final String label;
  final String value;
  const _MangaDetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              color: Color(0xFF666666),
              fontSize: 11,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.5,
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 10),
              height: 1.5,
              color: Colors.black.withValues(alpha: 0.2),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 14,
              fontWeight: FontWeight.w900,
            ),
          ),
        ],
      ),
    );
  }
}

// ── STATUS LEGEND ─────────────────────────────────────────────────────────────
class _StatusLegend extends StatelessWidget {
  const _StatusLegend();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: MachineStatus.values
          .map(
            (s) => Padding(
              padding: const EdgeInsets.only(left: 16),
              child: Row(
                children: [
                  _StatusDot(color: s.color),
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
