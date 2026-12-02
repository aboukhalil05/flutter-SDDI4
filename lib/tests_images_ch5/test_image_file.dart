import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../main.dart';

class TestImageFile extends StatefulWidget {
  const TestImageFile({super.key});

  @override
  State<TestImageFile> createState() => _TestImageFileState();
}

class _TestImageFileState extends State<TestImageFile> {
  File? _imageSelectionnee;
  final ImagePicker _picker = ImagePicker();

  /// Importe une image depuis la galerie ou l'appareil photo du mobile/émulateur
  Future<void> _importerImage(ImageSource source) async {
    final XFile? fichierChoisi = await _picker.pickImage(source: source);
    if (fichierChoisi != null) {
      setState(() {
        _imageSelectionnee = File(fichierChoisi.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Image.file — Galerie Mobile')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: RajaColors.vertRaja, width: 2),
                ),
                child: _imageSelectionnee != null
                    ? ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  // Constructeur Image.file (Chapitre 5, p. 95)
                  child: Image.file(
                    _imageSelectionnee!,
                    fit: BoxFit.contain,
                  ),
                )
                    : const Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_photo_alternate_outlined,
                      size: 80,
                      color: RajaColors.vertRaja,
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Aucune photo importée',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 6),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24),
                      child: Text(
                        'Choisissez une photo du Raja depuis votre galerie '
                            'ou prenez une photo avec la caméra.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.black54, fontSize: 13),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => _importerImage(ImageSource.gallery),
                    icon: const Icon(Icons.photo_library),
                    label: const Text('Galerie'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _importerImage(ImageSource.camera),
                    icon: const Icon(Icons.camera_alt, color: RajaColors.vertRaja),
                    label: const Text(
                      'Caméra',
                      style: TextStyle(color: RajaColors.vertRaja),
                    ),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      side: const BorderSide(color: RajaColors.vertRaja, width: 1.5),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}