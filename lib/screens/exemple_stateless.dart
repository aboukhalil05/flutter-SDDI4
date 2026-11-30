import 'package:flutter/material.dart';

class ExempleStateless extends StatelessWidget {
  // Attribut final : les propriétés d'un StatelessWidget sont immuables
  final String titre;

  const ExempleStateless({
    super.key,
    this.titre = 'StatelessWidget (Chapitre 2 & 5)',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(titre),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Carte reprenant l'exemple exact du Chapitre 5 (p. 94)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.deepOrangeAccent, width: 2),
                ),
                child: const Column(
                  children: [
                    // Texte en arabe avec direction droite à gauche (RTL)
                    Text(
                      'الشكدالي السلامي',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.deepOrangeAccent,
                        fontSize: 30,
                      ),
                      maxLines: 3,
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                    ),
                    SizedBox(height: 12),
                    // Texte en français avec direction gauche à droite (LTR)
                    Text(
                      'Bonjour mes étudiants',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.deepOrangeAccent,
                        fontSize: 26,
                      ),
                      maxLines: 3,
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.ltr,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Exemple de Row avec Icon et Text (Chapitre 5, p. 97)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_location_rounded,
                      color: Colors.blue,
                      size: 28,
                    ),
                    SizedBox(width: 10),
                    Text(
                      'Ceci est un point de localisation',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              // Encart pédagogique
              const Text(
                'Ce widget hérite de StatelessWidget : son état interne ne change '
                    'jamais après sa construction. Il ne possède pas de méthode setState().',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black54,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}