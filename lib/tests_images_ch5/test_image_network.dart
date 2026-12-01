import 'package:flutter/material.dart';

class TestImageNetwork extends StatelessWidget {
  const TestImageNetwork({super.key});

  static const Color primaryGreen = Color(0xFF00C853);
  static const Color secondaryYellow = Color(0xFFFFD600);
  static const Color bgWhite = Color(0xFFF5F7FA);
  static const Color darkText = Color(0xFF1A1A1A);

  // URL fixe
  final String _imageUrl =
      'https://imgs.search.brave.com/D1JV9WYlNJ5-jtAdT0jLzTu6W2_jabg0MusunBNyFpQ/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9pLnBp/bmltZy5jb20vb3Jp/Z2luYWxzLzQ1L2Fm/LzUwLzQ1YWY1MDNm/ZDRhNGY5MTA4YTIz/MTRiYmUyNzNiYTM2/LmpwZw';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgWhite,
      appBar: AppBar(
        title: const Text('Image.network', style: TextStyle(fontWeight: FontWeight.w900, color: darkText)),
        backgroundColor: secondaryYellow,
        foregroundColor: darkText,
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
            Row(
              children: [
                const Icon(Icons.cloud_download_rounded, color: primaryGreen, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Chargement depuis le cloud',
                    style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: darkText.withValues(alpha: 0.8)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Conteneur image stylisé
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: secondaryYellow.withValues(alpha: 0.3),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: SizedBox(
                  height: 300,
                  width: double.infinity,
                  child: Image.network(
                    _imageUrl,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;

                      final double? progress = loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                          : null;

                      return Container(
                        color: bgWhite,
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CircularProgressIndicator(
                                color: primaryGreen,
                                backgroundColor: primaryGreen.withValues(alpha: 0.2),
                                value: progress,
                                strokeWidth: 6,
                              ),
                              const SizedBox(height: 16),
                              Text(
                                progress != null ? '${(progress * 100).toInt()}%' : 'Chargement...',
                                style: const TextStyle(fontWeight: FontWeight.w900, color: primaryGreen),
                              )
                            ],
                          ),
                        ),
                      );
                    },
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.red.shade50,
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(color: Colors.red.shade100, shape: BoxShape.circle),
                              child: const Icon(Icons.wifi_off_rounded, size: 48, color: Colors.red),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Erreur de connexion',
                              style: TextStyle(color: Colors.red, fontWeight: FontWeight.w900, fontSize: 18),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Vérifiez votre accès à Internet pour charger cette image depuis le web.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.red, fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Badge info
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: primaryGreen.withValues(alpha: 0.2)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline_rounded, color: primaryGreen),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Ce widget télécharge l\'image à la volée. Il gère l\'état de chargement et les erreurs automatiquement.',
                      style: TextStyle(color: darkText, fontWeight: FontWeight.w500, height: 1.5),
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
