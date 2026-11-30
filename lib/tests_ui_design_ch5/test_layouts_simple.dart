import 'package:flutter/material.dart';

class TestLayoutsSimple extends StatefulWidget {
  const TestLayoutsSimple({super.key});

  @override
  State<TestLayoutsSimple> createState() => _TestLayoutsSimpleState();
}

class _TestLayoutsSimpleState extends State<TestLayoutsSimple> {
  static const Color vertRaja = Color(0xFF006B3F);
  int _modeSelectionne = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Layouts 1 Enfant (Chapitre 5)'),
        backgroundColor: vertRaja,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Barre de sélection des 4 layouts mono-enfant du cours
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 0, label: Text('Center')),
                ButtonSegment(value: 1, label: Text('Padding')),
                ButtonSegment(value: 2, label: Text('Align')),
                ButtonSegment(value: 3, label: Text('Container')),
              ],
              selected: {_modeSelectionne},
              onSelectionChanged: (set) {
                setState(() => _modeSelectionne = set.first);
              },
            ),
          ),

          // Zone de démonstration encadrée
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(16),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                border: Border.all(color: Colors.grey.shade400, width: 1.5),
                borderRadius: BorderRadius.circular(12),
              ),
              child: _construireLayoutDemo(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _construireLayoutDemo() {
    switch (_modeSelectionne) {
    // 1. Center (Chapitre 5, p. 99-100)
      case 0:
        return const Center(
          child: Text(
            'Ceci est le seul fils du widget Center',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.deepOrangeAccent,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        );

    // 2. Padding avec EdgeInsets (Chapitre 5, p. 101-102)
      case 1:
        return const Padding(
          padding: EdgeInsets.all(24.0),
          child: Text(
            'Ceci est le seul widget fils de Padding (EdgeInsets.all(24))',
            textAlign: TextAlign.left,
            style: TextStyle(
              color: Colors.red,
              fontStyle: FontStyle.italic,
              fontSize: 20,
            ),
          ),
        );

    // 3. Align avec FractionalOffset (Chapitre 5, p. 103)
      case 2:
        return const Align(
          alignment: FractionalOffset(0.15, 0.2),
          child: Chip(
            avatar: Icon(Icons.gps_fixed, color: vertRaja),
            label: Text('FractionalOffset(0.15, 0.2)'),
          ),
        );

    // 4. Container avec BoxDecoration (Chapitre 5, p. 104)
      case 3:
      default:
        return Center(
          child: Container(
            margin: const EdgeInsets.all(20),
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: vertRaja, width: 3),
              boxShadow: [
                BoxShadow(
                  color: vertRaja.withValues(alpha: 0.25),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: const Text(
              'Container + BoxDecoration\n(Bordure, Ombre, Padding & Margin)',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.black,
                letterSpacing: 0.5,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
    }
  }
}