import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import '../main.dart';

class TestImageMemory extends StatefulWidget {
  const TestImageMemory({super.key});

  @override
  State<TestImageMemory> createState() => _TestImageMemoryState();
}

class _TestImageMemoryState extends State<TestImageMemory> {
  Uint8List? _bytesEnMemoire;
  String _infoRam = '';

  Future<void> _chargerEnMemoire() async {
    final ByteData data = await rootBundle.load('assets/images/img.png');
    final Uint8List bytes = data.buffer.asUint8List();
    setState(() {
      _bytesEnMemoire = bytes;
      _infoRam = 'Taille en RAM : ${bytes.lengthInBytes} octets\n'
          'En-tête binaire : ${bytes.take(8).toList()}...';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Image.memory — Mémoire RAM')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (_infoRam.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: RajaColors.vertFonce,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  _infoRam,
                  style: const TextStyle(
                    color: RajaColors.orEtoiles,
                    fontFamily: 'monospace',
                    fontSize: 12,
                  ),
                ),
              ),
            Expanded(
              child: Center(
                child: _bytesEnMemoire != null
                    ? Image.memory(_bytesEnMemoire!, width: 190, height: 190)
                    : const Icon(Icons.memory, size: 80, color: Colors.grey),
              ),
            ),
            ElevatedButton.icon(
              onPressed: _chargerEnMemoire,
              icon: const Icon(Icons.memory),
              label: const Text('Décoder l\'écusson depuis la RAM (Uint8List)'),
            ),
          ],
        ),
      ),
    );
  }
}