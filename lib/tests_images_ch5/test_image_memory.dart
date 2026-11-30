import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

class TestImageMemory extends StatefulWidget {
  const TestImageMemory({super.key});

  @override
  State<TestImageMemory> createState() => _TestImageMemoryState();
}

class _TestImageMemoryState extends State<TestImageMemory> {
  static const Color vertRaja = Color(0xFF006B3F);

  // Tableau d'octets en mémoire vive (RAM)
  Uint8List? _bytesEnMemoire;
  String _apercuOctets = '';

  Future<void> _chargerDansLaMemoire() async {
    // Chargement des données binaires brutes (ByteData -> Uint8List)
    final ByteData data = await rootBundle.load('assets/images/img.png');
    final Uint8List bytes = data.buffer.asUint8List();

    // Extraction des 8 premiers octets pour illustrer le contenu en RAM
    final premiersOctets = bytes.take(8).toList();

    setState(() {
      _bytesEnMemoire = bytes;
      _apercuOctets = 'Taille en RAM : ${bytes.lengthInBytes} octets '
          '(${(bytes.lengthInBytes / 1024).toStringAsFixed(1)} Ko)\n'
          'En-tête binaire (Uint8List) : $premiersOctets...';
    });
  }

  void _viderLaMemoire() {
    setState(() {
      _bytesEnMemoire = null;
      _apercuOctets = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Image.memory - Mémoire RAM'),
        backgroundColor: vertRaja,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Décodage d\'une image depuis un Uint8List en mémoire :',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 12),

            if (_apercuOctets.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.black87,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  _apercuOctets,
                  style: const TextStyle(
                    color: Colors.greenAccent,
                    fontFamily: 'monospace',
                    fontSize: 12,
                  ),
                ),
              ),

            Expanded(
              child: Center(
                child: _bytesEnMemoire != null
                    ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Constructeur Image.memory (Chapitre 5, p. 95)
                    Image.memory(
                      _bytesEnMemoire!,
                      width: 190,
                      height: 190,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Raja CA affiché depuis Uint8List !',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: vertRaja,
                      ),
                    ),
                  ],
                )
                    : const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.memory, size: 80, color: Colors.grey),
                    SizedBox(height: 8),
                    Text(
                      'Mémoire vide (Uint8List == null)',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _chargerDansLaMemoire,
                    icon: const Icon(Icons.memory),
                    label: const Text('Charger en RAM'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: vertRaja,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                OutlinedButton.icon(
                  onPressed: _bytesEnMemoire == null ? null : _viderLaMemoire,
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Libérer'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                      horizontal: 16,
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