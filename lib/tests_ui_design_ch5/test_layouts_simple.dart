import 'package:flutter/material.dart';

class TestLayoutsSimple extends StatefulWidget {
  const TestLayoutsSimple({super.key});

  @override
  State<TestLayoutsSimple> createState() => _TestLayoutsSimpleState();
}

class _TestLayoutsSimpleState extends State<TestLayoutsSimple> {
  static const Color primaryGreen = Color(0xFF00C853);
  static const Color accentBlue = Color(0xFF2962FF);
  static const Color secondaryYellow = Color(0xFFFFD600);
  static const Color darkText = Color(0xFF1A1A1A);
  static const Color bgWhite = Color(0xFFF5F7FA);

  int _modeSelectionne = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgWhite,
      appBar: AppBar(
        title: const Text('Layouts Simples', style: TextStyle(fontWeight: FontWeight.w900)),
        backgroundColor: accentBlue,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: SegmentedButton<int>(
                style: SegmentedButton.styleFrom(
                  selectedBackgroundColor: secondaryYellow,
                  selectedForegroundColor: darkText,
                  backgroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  side: BorderSide(color: Colors.grey.shade300),
                ),
                segments: const [
                  ButtonSegment(value: 0, label: Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: Text('Center', style: TextStyle(fontWeight: FontWeight.bold)))),
                  ButtonSegment(value: 1, label: Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: Text('Padding', style: TextStyle(fontWeight: FontWeight.bold)))),
                  ButtonSegment(value: 2, label: Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: Text('Align', style: TextStyle(fontWeight: FontWeight.bold)))),
                  ButtonSegment(value: 3, label: Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: Text('Container', style: TextStyle(fontWeight: FontWeight.bold)))),
                ],
                selected: {_modeSelectionne},
                onSelectionChanged: (set) => setState(() => _modeSelectionne = set.first),
              ),
            ),
          ),

          Expanded(
            child: Container(
              margin: const EdgeInsets.fromLTRB(24, 0, 24, 32),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 20, offset: const Offset(0, 10))],
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.grey.shade200),
                image: const DecorationImage(
                  image: AssetImage('assets/images/img.png'), // Si vous voulez un filigrane léger
                  opacity: 0.05,
                  fit: BoxFit.cover,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Stack(
                  children: [
                    // Grid background pattern
                    Positioned.fill(
                      child: Opacity(
                        opacity: 0.03,
                        child: CustomPaint(
                          painter: GridPainter(),
                        ),
                      ),
                    ),
                    _construireLayoutDemo(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _construireLayoutDemo() {
    switch (_modeSelectionne) {
      case 0:
        return const Center(
          child: ContainerWrapper(
            color: accentBlue,
            child: Text(
              'Ceci est le seul enfant du widget Center.\nIl est parfaitement au milieu.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16, height: 1.5),
            ),
          ),
        );

      case 1:
        return const Padding(
          padding: EdgeInsets.all(40.0),
          child: ContainerWrapper(
            color: primaryGreen,
            child: Text(
              'Enfant avec Padding (EdgeInsets.all(40)).\nIl y a 40px d\'espace de chaque côté.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16, height: 1.5),
            ),
          ),
        );

      case 2:
        return Align(
          alignment: const FractionalOffset(0.2, 0.8),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: secondaryYellow,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [BoxShadow(color: secondaryYellow.withValues(alpha: 0.4), blurRadius: 10, offset: const Offset(0, 5))],
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.gps_fixed_rounded, color: darkText),
                SizedBox(width: 8),
                Text('Align (0.2, 0.8)', style: TextStyle(fontWeight: FontWeight.bold, color: darkText)),
              ],
            ),
          ),
        );

      case 3:
      default:
        return Center(
          child: Container(
            margin: const EdgeInsets.all(24),
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [primaryGreen, accentBlue], begin: Alignment.topLeft, end: Alignment.bottomRight),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white, width: 4),
              boxShadow: [
                BoxShadow(color: primaryGreen.withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 10)),
              ],
            ),
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.widgets_rounded, color: Colors.white, size: 48),
                SizedBox(height: 16),
                Text(
                  'Container + BoxDecoration',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900),
                ),
                SizedBox(height: 8),
                Text(
                  'Gradient, Bordure, Ombre, Padding & Margin combinés !',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70, fontSize: 14),
                ),
              ],
            ),
          ),
        );
    }
  }
}

// Widget utilitaire pour les démos 0 et 1
class ContainerWrapper extends StatelessWidget {
  final Widget child;
  final Color color;

  const ContainerWrapper({super.key, required this.child, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: color.withValues(alpha: 0.3), blurRadius: 10, offset: const Offset(0, 5))],
      ),
      child: child,
    );
  }
}

// Pour dessiner une grille de fond stylée
class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 1;

    for (double i = 0; i < size.width; i += 20) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (double i = 0; i < size.height; i += 20) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
