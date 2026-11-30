import 'package:flutter/material.dart';

class TestWidgetsBasiques extends StatelessWidget {
  const TestWidgetsBasiques({super.key});

  static const Color vertRaja = Color(0xFF006B3F);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widgets Basiques (Text & Icon)'),
        backgroundColor: vertRaja,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Widget Text avec directions RTL et LTR (Chapitre 5, p. 94)
            const Text(
              '1. Widget Text & Direction du texte :',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Text(
                      'نادي الرجاء الرياضي العالمي',
                      textDirection: TextDirection.rtl,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: vertRaja,
                      ),
                    ),
                    const Divider(height: 24),
                    const Text(
                      'Raja Club Athletic - Casablanca',
                      textDirection: TextDirection.ltr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.1,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Ce texte illustre les propriétés maxLines et overflow : '
                          'lorsqu\'un paragraphe dépasse deux lignes, Flutter coupe '
                          'proprement la fin avec des points de suspension.',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 2. Widget Icon et IconData (Chapitre 5, p. 97)
            const Text(
              '2. Widget Icon (Classe IconData) :',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 8),
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Icon(Icons.sports_soccer, size: 40, color: vertRaja),
                            SizedBox(height: 4),
                            Text('Football', style: TextStyle(fontSize: 12)),
                          ],
                        ),
                        Column(
                          children: [
                            Icon(Icons.emoji_events, size: 40, color: Colors.amber),
                            SizedBox(height: 4),
                            Text('Trophées', style: TextStyle(fontSize: 12)),
                          ],
                        ),
                        Column(
                          children: [
                            Icon(Icons.stadium, size: 40, color: Colors.blueGrey),
                            SizedBox(height: 4),
                            Text('Stade', style: TextStyle(fontSize: 12)),
                          ],
                        ),
                        Column(
                          children: [
                            Icon(Icons.favorite, size: 40, color: Colors.red),
                            SizedBox(height: 4),
                            Text('Supporters', style: TextStyle(fontSize: 12)),
                          ],
                        ),
                      ],
                    ),
                    const Divider(height: 24),
                    // Exemple direct du cours (p. 97)
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_location_rounded, color: vertRaja),
                        SizedBox(width: 8),
                        Text('Complexe Mohammed V - Casablanca'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}