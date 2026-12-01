import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

class TestImageMemory extends StatefulWidget {
  const TestImageMemory({super.key});

  @override
  State<TestImageMemory> createState() => _TestImageMemoryState();
}

class _TestImageMemoryState extends State<TestImageMemory> {
  static const Color primaryGreen = Color(0xFF00C853);
  static const Color secondaryYellow = Color(0xFFFFD600);
  static const Color accentBlue = Color(0xFF2962FF);
  static const Color bgWhite = Color(0xFFF5F7FA);
  static const Color darkText = Color(0xFF1A1A1A);

  Uint8List? _bytesEnMemoire;
  String _apercuOctets = '';

  Future<void> _chargerDansLaMemoire() async {
    final ByteData data = await rootBundle.load('assets/images/img.png');
    final Uint8List bytes = data.buffer.asUint8List();

    final premiersOctets = bytes.take(8).toList();

    setState(() {
      _bytesEnMemoire = bytes;
      _apercuOctets = 'Taille RAM : ${bytes.lengthInBytes} octets\n'
          '(${(bytes.lengthInBytes / 1024).toStringAsFixed(1)} Ko)\n'
          'Header Uint8List : $premiersOctets...';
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
      backgroundColor: bgWhite,
      appBar: AppBar(
        title: const Text('Image.memory', style: TextStyle(fontWeight: FontWeight.w900, color: darkText)),
        backgroundColor: secondaryYellow,
        foregroundColor: darkText,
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
            Row(
              children: [
                const Icon(Icons.memory_rounded, color: primaryGreen, size: 28),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Décodage binaire en RAM',
                    style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: darkText.withValues(alpha: 0.8)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Console mémoire RAM
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: _apercuOctets.isNotEmpty ? 100 : 0,
              margin: EdgeInsets.only(bottom: _apercuOctets.isNotEmpty ? 20 : 0),
              padding: EdgeInsets.all(_apercuOctets.isNotEmpty ? 16 : 0),
              decoration: BoxDecoration(
                color: Colors.black87,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: primaryGreen, width: 1.5),
                boxShadow: [
                  BoxShadow(color: primaryGreen.withValues(alpha: 0.2), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: SingleChildScrollView(
                child: Text(
                  _apercuOctets,
                  style: const TextStyle(
                    color: Colors.greenAccent,
                    fontFamily: 'monospace',
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ),
            ),

            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 15, offset: const Offset(0, 5)),
                  ],
                ),
                child: Center(
                  child: _bytesEnMemoire != null
                      ? Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: const LinearGradient(
                                  colors: [primaryGreen, accentBlue],
                                ),
                                boxShadow: [
                                  BoxShadow(color: primaryGreen.withValues(alpha: 0.3), blurRadius: 20, spreadRadius: 5),
                                ],
                              ),
                              child: ClipOval(
                                child: Image.memory(
                                  _bytesEnMemoire!,
                                  width: 160,
                                  height: 160,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            const Text(
                              'Généré depuis Uint8List !',
                              style: TextStyle(fontWeight: FontWeight.w900, color: primaryGreen, fontSize: 18),
                            ),
                          ],
                        )
                      : Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(24),
                              decoration: BoxDecoration(color: Colors.grey.shade100, shape: BoxShape.circle),
                              child: const Icon(Icons.blur_on_rounded, size: 80, color: Colors.grey),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Mémoire vide (Uint8List == null)',
                              style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Boutons d'action
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: ElevatedButton.icon(
                    onPressed: _chargerDansLaMemoire,
                    icon: const Icon(Icons.bolt_rounded),
                    label: const Text('CHARGER', style: TextStyle(fontWeight: FontWeight.w900)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryGreen,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      elevation: 8,
                      shadowColor: primaryGreen.withValues(alpha: 0.5),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 1,
                  child: OutlinedButton(
                    onPressed: _bytesEnMemoire == null ? null : _viderLaMemoire,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.redAccent,
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      side: BorderSide(color: _bytesEnMemoire == null ? Colors.grey.shade300 : Colors.redAccent, width: 2),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                    child: const Icon(Icons.delete_sweep_rounded, size: 28),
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
