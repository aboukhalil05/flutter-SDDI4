import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

class TestImageFile extends StatefulWidget {
  const TestImageFile({super.key});

  @override
  State<TestImageFile> createState() => _TestImageFileState();
}

class _TestImageFileState extends State<TestImageFile> {
  static const Color primaryGreen = Color(0xFF00C853);
  static const Color accentBlue = Color(0xFF2962FF);
  static const Color bgWhite = Color(0xFFF5F7FA);
  static const Color darkText = Color(0xFF1A1A1A);

  File? _fichierSysteme;
  String _statut = 'Prêt à générer un fichier local.';

  Future<void> _creerEtChargerFichierSysteme() async {
    if (kIsWeb) {
      setState(() {
        _statut = 'Image.file n\'est pas supporté sur Flutter Web (dart:io).';
      });
      return;
    }

    try {
      final byteData = await rootBundle.load('assets/images/img.png');
      final bytes = byteData.buffer.asUint8List();

      final dossierTemp = Directory.systemTemp;
      final fichier = File('${dossierTemp.path}/raja_casablanca_systeme.png');
      await fichier.writeAsBytes(bytes, flush: true);

      setState(() {
        _fichierSysteme = fichier;
        _statut = 'Fichier sauvegardé !\n${fichier.path}';
      });
    } catch (e) {
      setState(() {
        _statut = 'Erreur d\'accès au fichier : $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgWhite,
      appBar: AppBar(
        title: const Text('Image.file', style: TextStyle(fontWeight: FontWeight.w900)),
        backgroundColor: accentBlue,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Console status
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: darkText,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: darkText.withValues(alpha: 0.2),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.terminal_rounded, color: primaryGreen),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      _statut,
                      style: const TextStyle(
                        fontSize: 13,
                        fontFamily: 'monospace',
                        color: Colors.greenAccent,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // Zone d'affichage
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: accentBlue.withValues(alpha: 0.2), width: 2),
                ),
                child: Center(
                  child: _fichierSysteme != null
                      ? Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: accentBlue.withValues(alpha: 0.1),
                              ),
                              child: ClipOval(
                                child: Image.file(
                                  _fichierSysteme!,
                                  width: 160,
                                  height: 160,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            const Text(
                              'Chargé depuis dart:io',
                              style: TextStyle(
                                fontWeight: FontWeight.w900,
                                color: accentBlue,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        )
                      : Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.snippet_folder_rounded,
                                size: 80,
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Dossier système vide',
                              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
                            ),
                          ],
                        ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Bouton Action
            ElevatedButton.icon(
              onPressed: _creerEtChargerFichierSysteme,
              icon: const Icon(Icons.rocket_launch_rounded),
              label: const Text('GÉNÉRER & LIRE', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
              style: ElevatedButton.styleFrom(
                backgroundColor: accentBlue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 20),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                elevation: 10,
                shadowColor: accentBlue.withValues(alpha: 0.5),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
