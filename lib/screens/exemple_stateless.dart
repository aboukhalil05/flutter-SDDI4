import 'package:flutter/material.dart';

class ExempleStateless extends StatelessWidget {
  final String titre;

  const ExempleStateless({
    super.key,
    this.titre = 'Design Stateless',
  });

  // Palette créative
  static const Color primaryGreen = Color(0xFF00C853);
  static const Color secondaryYellow = Color(0xFFFFD600);
  static const Color accentBlue = Color(0xFF2962FF);
  static const Color bgWhite = Color(0xFFF5F7FA);
  static const Color darkText = Color(0xFF1A1A1A);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgWhite,
      appBar: AppBar(
        title: Text(
          titre,
          style: const TextStyle(fontWeight: FontWeight.w900),
        ),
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
          children: [
            // Carte RTL/LTR stylisée
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(30),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [primaryGreen, accentBlue],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: accentBlue.withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Icon(Icons.language, color: Colors.white, size: 48),
                  const SizedBox(height: 20),
                  // RTL
                  const Text(
                    'الشكدالي السلامي',
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      color: secondaryYellow,
                      fontSize: 36,
                      shadows: [Shadow(color: Colors.black26, offset: Offset(0, 2), blurRadius: 4)],
                    ),
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                  ),
                  const SizedBox(height: 16),
                  Container(height: 1, color: Colors.white30),
                  const SizedBox(height: 16),
                  // LTR
                  const Text(
                    'Bonjour les étudiants !',
                    style: TextStyle(
                      fontWeight: FontWeight.w900,
                      color: Colors.white,
                      fontSize: 28,
                      letterSpacing: 1.2,
                    ),
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.ltr,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Bouton / Row d'information
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: secondaryYellow, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: secondaryYellow,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.add_location_alt_rounded, color: darkText, size: 28),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Localisation Active',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w900,
                            color: darkText,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Ceci est un point de localisation fixe.',
                          style: TextStyle(fontSize: 14, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),

            // Note pédagogique créative
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: primaryGreen.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: primaryGreen.withValues(alpha: 0.3)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.lightbulb, color: primaryGreen, size: 24),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Ce widget hérite de StatelessWidget. Son design est éclatant, '
                      'mais son état interne ne change jamais ! Pas de méthode setState() ici.',
                      style: TextStyle(
                        color: darkText,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        height: 1.5,
                      ),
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
}
