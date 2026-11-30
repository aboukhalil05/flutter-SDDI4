import 'package:flutter/material.dart';

class TestImageAsset extends StatelessWidget {
  const TestImageAsset({super.key});

  // Couleur officielle Vert Raja
  static const Color vertRaja = Color(0xFF006B3F);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Image.asset - Raja Casablanca'),
        backgroundColor: vertRaja,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Carte principale avec le logo local du Raja
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: vertRaja, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: vertRaja.withValues(alpha: 0.15),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.star, color: Colors.amber, size: 22),
                      Icon(Icons.star, color: Colors.amber, size: 26),
                      Icon(Icons.star, color: Colors.amber, size: 22),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Constructeur Image.asset (Chapitre 5, p. 95-96)
                  Image.asset(
                    'assets/images/img.png',
                    width: 160,
                    height: 160,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Column(
                        children: [
                          Icon(Icons.broken_image, size: 60, color: Colors.red),
                          SizedBox(height: 8),
                          Text(
                            'Vérifiez assets/images/img.png dans pubspec.yaml',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.red),
                          ),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 16),
                  const Text(
                    'RAJA CLUB ATHLETIC',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: vertRaja,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Dima Raja • Fondé en 1949 • Casablanca',
                    style: TextStyle(
                      color: Colors.black54,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            const Text(
              'Comparaison des modes d\'affichage (BoxFit) :',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 10),

            // Démonstration de BoxFit.contain vs BoxFit.cover
            Row(
              children: [
                Expanded(
                  child: _buildFitCard('BoxFit.contain', BoxFit.contain),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildFitCard('BoxFit.cover', BoxFit.cover),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFitCard(String label, BoxFit fitMode) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Container(
              color: vertRaja.withValues(alpha: 0.08),
              height: 100,
              width: double.infinity,
              child: Image.asset('assets/images/img.png', fit: fitMode),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
          ),
        ],
      ),
    );
  }
}