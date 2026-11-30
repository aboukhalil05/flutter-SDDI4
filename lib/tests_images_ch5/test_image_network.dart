import 'package:flutter/material.dart';

class TestImageNetwork extends StatefulWidget {
  const TestImageNetwork({super.key});

  @override
  State<TestImageNetwork> createState() => _TestImageNetworkState();
}

class _TestImageNetworkState extends State<TestImageNetwork> {
  static const Color vertRaja = Color(0xFF006B3F);

  // URL par défaut (Stade Mohammed V - Casablanca sur Wikimedia Commons)
  String _imageUrl =
      'https://imgs.search.brave.com/VvdfgND_ExhQOvs442yvjjTTnQJh60TC2Eh83KFzfRc/rs:fit:500:0:1:0/g:ce/aHR0cHM6Ly9wcmQt/aW1hZ2VzMi1nYXp6/YW5ldC5nYXp6ZXR0/YW9iamVjdHMuaXQv/RVpHNElWYWozWlV0/Y3pRRkhqTTNoRnI4/QnQ0PS81Mjh4MzI5/L3NtYXJ0L3d3dy5k/ZXJieWRlcmJ5ZGVy/YnkuaXQvYXNzZXRz/L3VwbG9hZHMvMjAx/OTExL2Vram9raHR4/a2Fpdmw5YS5qcGc';

  final TextEditingController _urlController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _urlController.text = _imageUrl;
  }

  @override
  void dispose() {
    _urlController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Image.network - Raja & Donor'),
        backgroundColor: vertRaja,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Chargement d\'une image depuis le réseau (Internet) :',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            const SizedBox(height: 12),

            // Conteneur affichant l'image réseau
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Container(
                height: 230,
                color: Colors.green.shade50,
                child: Image.network(
                  _imageUrl,
                  fit: BoxFit.cover,
                  // Barre de progression pendant le téléchargement
                  loadingBuilder: (context, child, loadingProgress) {
                    if (loadingProgress == null) return child;
                    return Center(
                      child: CircularProgressIndicator(
                        color: vertRaja,
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                            loadingProgress.expectedTotalBytes!
                            : null,
                      ),
                    );
                  },
                  // Affichage propre si l'émulateur n'a pas accès à Internet
                  errorBuilder: (context, error, stackTrace) {
                    return const Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.wifi_off, size: 48, color: Colors.red),
                          SizedBox(height: 8),
                          Text(
                            'Impossible de charger l\'image réseau.\n'
                                'Vérifiez la connexion Internet ou l\'URL.',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.red),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Champ pour tester une autre URL d'image du Raja
            TextField(
              controller: _urlController,
              decoration: const InputDecoration(
                labelText: 'URL de l\'image (Raja Casablanca)',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.link),
              ),
            ),
            const SizedBox(height: 12),

            ElevatedButton.icon(
              onPressed: () {
                setState(() {
                  _imageUrl = _urlController.text.trim();
                });
              },
              icon: const Icon(Icons.cloud_download),
              label: const Text('Charger cette URL'),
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