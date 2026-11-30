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
  static const Color vertRaja = Color(0xFF006B3F);

  File? _fichierSysteme;
  String _statut = 'Aucun fichier système chargé pour le moment.';

  /// Écrit img.png dans le dossier système de l'appareil puis le lit via File
  Future<void> _creerEtChargerFichierSysteme() async {
    if (kIsWeb) {
      setState(() {
        _statut = 'Image.file n\'est pas supporté sur Flutter Web (dart:io).';
      });
      return;
    }

    try {
      // 1. Lecture des octets de l'asset du Raja
      final byteData = await rootBundle.load('assets/images/img.png');
      final bytes = byteData.buffer.asUint8List();

      // 2. Création d'un vrai fichier dans le répertoire système
      final dossierTemp = Directory.systemTemp;
      final fichier = File('${dossierTemp.path}/raja_casablanca_systeme.png');
      await fichier.writeAsBytes(bytes, flush: true);

      // 3. Mise à jour de l'état avec l'objet File
      setState(() {
        _fichierSysteme = fichier;
        _statut = 'Fichier enregistré dans :\n${fichier.path}';
      });
    } catch (e) {
      setState(() {
        _statut = 'Erreur lors de l\'accès au fichier : $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Image.file - Dossier Système'),
        backgroundColor: vertRaja,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: vertRaja),
              ),
              child: Text(
                _statut,
                style: const TextStyle(fontSize: 13, fontFamily: 'monospace'),
              ),
            ),
            const SizedBox(height: 20),

            // Zone d'affichage de Image.file
            Expanded(
              child: Center(
                child: _fichierSysteme != null
                    ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Constructeur Image.file (Chapitre 5, p. 95)
                    Image.file(
                      _fichierSysteme!,
                      width: 190,
                      height: 190,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Image chargée depuis dart:io File !',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: vertRaja,
                      ),
                    ),
                  ],
                )
                    : const Icon(
                  Icons.folder_open,
                  size: 90,
                  color: Colors.grey,
                ),
              ),
            ),

            ElevatedButton.icon(
              onPressed: _creerEtChargerFichierSysteme,
              icon: const Icon(Icons.save_alt),
              label: const Text('Générer et lire via Image.file'),
              style: ElevatedButton.styleFrom(
                backgroundColor: vertRaja,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}