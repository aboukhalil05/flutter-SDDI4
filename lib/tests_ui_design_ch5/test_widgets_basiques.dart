import 'package:flutter/material.dart';

class TestWidgetsBasiques extends StatelessWidget {
  const TestWidgetsBasiques({super.key});

  static const Color primaryGreen = Color(0xFF00C853);
  static const Color secondaryYellow = Color(0xFFFFD600);
  static const Color accentBlue = Color(0xFF2962FF);
  static const Color darkText = Color(0xFF1A1A1A);
  static const Color bgWhite = Color(0xFFF5F7FA);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgWhite,
      appBar: AppBar(
        title: const Text('Widgets Basiques', style: TextStyle(fontWeight: FontWeight.w900)),
        backgroundColor: accentBlue,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Text RTL / LTR
            Row(
              children: [
                const Icon(Icons.text_format_rounded, color: accentBlue),
                const SizedBox(width: 8),
                Text(
                  'Widget Text & Direction',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: darkText.withValues(alpha: 0.8)),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: accentBlue.withValues(alpha: 0.1),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
                border: Border.all(color: accentBlue.withValues(alpha: 0.2)),
              ),
              child: Column(
                children: [
                  const Text(
                    'نادي الرجاء الرياضي العالمي',
                    textDirection: TextDirection.rtl,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w900,
                      color: primaryGreen,
                      shadows: [Shadow(color: Colors.black12, offset: Offset(0, 2), blurRadius: 4)],
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Divider(color: Colors.black12, thickness: 1.5),
                  ),
                  const Text(
                    'Raja Club Athletic',
                    textDirection: TextDirection.ltr,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.5,
                      color: darkText,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: bgWhite,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Text(
                      'Ce texte illustre les propriétés maxLines et overflow : '
                      'lorsqu\'un paragraphe dépasse deux lignes, Flutter coupe '
                      'proprement la fin avec des points de suspension.',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                        fontSize: 14,
                        fontStyle: FontStyle.italic,
                        color: darkText.withValues(alpha: 0.7),
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // 2. Widget Icon
            Row(
              children: [
                const Icon(Icons.star_half_rounded, color: secondaryYellow),
                const SizedBox(width: 8),
                Text(
                  'Widget Icon & IconData',
                  style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: darkText.withValues(alpha: 0.8)),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: secondaryYellow.withValues(alpha: 0.15),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
                border: Border.all(color: secondaryYellow.withValues(alpha: 0.3), width: 2),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildIconItem(Icons.sports_soccer, primaryGreen, 'Football'),
                      _buildIconItem(Icons.emoji_events, secondaryYellow, 'Trophées'),
                      _buildIconItem(Icons.stadium, accentBlue, 'Stade'),
                      _buildIconItem(Icons.favorite, Colors.redAccent, 'Supporters'),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Divider(color: Colors.black12, thickness: 1.5),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: primaryGreen.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add_location_alt_rounded, color: primaryGreen, size: 28),
                        SizedBox(width: 12),
                        Flexible(
                          child: Text(
                            'Complexe Mohammed V',
                            style: TextStyle(fontWeight: FontWeight.w800, color: darkText, fontSize: 15),
                          ),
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
    );
  }

  Widget _buildIconItem(IconData icon, Color color, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 32, color: color),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: darkText.withValues(alpha: 0.7)),
        ),
      ],
    );
  }
}
