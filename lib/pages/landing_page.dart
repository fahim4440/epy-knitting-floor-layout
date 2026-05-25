import 'dart:ui';

import 'package:epyllion_knitting_layout/pages/efl_floor.dart';
import 'package:flutter/material.dart';

import 'ekl_floor.dart';

class LandingPage extends StatefulWidget {
  const LandingPage({super.key});

  @override
  State<LandingPage> createState() => _LandingPageState();
}

class _LandingPageState extends State<LandingPage> {
  final List<_FloorSection> _sections = const [
    _FloorSection(
      title: 'EFL Floor',
      imageString: 'assets/images/efl.jpg',
      accent: Color(0xFFFE6B8B),
      tint: Color(0xFF4A3F72),
    ),
    _FloorSection(
      title: 'EFL-EXT Floor',
      imageString: 'assets/images/efl-ext.jpg',
      accent: Color(0xFF7A5FFF),
      tint: Color(0xFF1F214B),
    ),
    _FloorSection(
      title: 'EKL Floor',
      imageString: 'assets/images/ekl.jpg',
      accent: Color(0xFF58C5F0),
      tint: Color(0xFF112836),
    ),
    _FloorSection(
      title: 'EFL-2 Floor',
      imageString: 'assets/images/efl-2.jpg',
      accent: Color(0xFFFFA52F),
      tint: Color(0xFF3B2F1F),
    ),
    _FloorSection(
      title: 'ESL-EXT Floor',
      imageString: 'assets/images/esl-ext.jpg',
      accent: Color(0xFF5EEB91),
      tint: Color(0xFF0F3027),
    ),
  ];

  void _openSection(BuildContext context, _FloorSection section) {
    Navigator.of(context).push(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 420),
        reverseTransitionDuration: const Duration(milliseconds: 320),
        pageBuilder: (context, animation, secondaryAnimation) {
          if (section.title == 'EFL Floor') {
            return FadeTransition(opacity: animation, child: EflFloor());
          } else if (section.title == 'EKL Floor') {
            return FadeTransition(opacity: animation, child: EklFloor());
          } else {
            return _FloorDetailPage(section: section);
          }
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final cardWidth = (size.width - 28 * 5 - 16 * 9) / 5;

    return Scaffold(
      body: Container(
        color: const Color(0xFF080A12),
        padding: const EdgeInsets.only(top: 46, bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Explore Floors',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: _sections.map((section) {
                    return _LandingPanel(
                      section: section,
                      width: cardWidth,
                      onTap: () => _openSection(context, section),
                    );
                  }).toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LandingPanel extends StatelessWidget {
  final _FloorSection section;
  final double width;
  final VoidCallback onTap;

  const _LandingPanel({
    required this.section,
    required this.width,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 28, right: 16, bottom: 24),
      child: SizedBox(
        width: width,
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(32),
          child: InkWell(
            borderRadius: BorderRadius.circular(32),
            onTap: onTap,
            child: Stack(
              fit: StackFit.expand,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(32),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ImageFiltered(
                        imageFilter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
                        child: Image.asset(
                          section.imageString,
                          fit: BoxFit.cover,
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              section.tint.withValues(alpha: 0.86),
                              Colors.black.withValues(alpha: 0.36),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(32),
                      border: Border.all(color: Colors.white12),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: section.accent.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          section.title,
                          style: TextStyle(
                            color: section.accent,
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Explore section',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.95),
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Icon(
                              Icons.arrow_forward,
                              color: section.accent,
                              size: 18,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FloorSection {
  final String title;
  final String imageString;
  final Color accent;
  final Color tint;

  const _FloorSection({
    required this.title,
    required this.imageString,
    required this.accent,
    required this.tint,
  });
}

class _FloorDetailPage extends StatelessWidget {
  final _FloorSection section;
  const _FloorDetailPage({required this.section});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
            child: Image.asset(
              'assets/images/knitting_machine.png',
              fit: BoxFit.cover,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  section.tint.withValues(alpha: 0.72),
                  Colors.black.withValues(alpha: 0.36),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(28, 100, 28, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  section.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 42,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 14),
                const Spacer(),
                ElevatedButton.icon(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.chevron_left),
                  label: const Text('Back to landing'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white24,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
