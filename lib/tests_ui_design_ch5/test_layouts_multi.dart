import 'package:flutter/material.dart';

class TestLayoutsMulti extends StatelessWidget {
  const TestLayoutsMulti({super.key});

  static const Color vertRaja = Color(0xFF006B3F);

  // Données pour illustrer ListView + Routing Dynamique
  final List<Map<String, String>> _tropheeRaja = const [
    {
      'titre': '3 Ligues des Champions CAF',
      'annee': '1989, 1997, 1999',
      'detail':
      'Le Raja Club Athletic a remporté la prestigieuse Ligue des Champions '
          'de la CAF à trois reprises, inscrivant son nom parmi les géants du football africain.',
    },
    {
      'titre': 'Finale Coupe du Monde des Clubs FIFA',
      'annee': '2013 (Vice-Champion du Monde)',
      'detail':
      'Parcours historique à Agadir et Marrakech avec des victoires face à '
          'Auckland City, Monterrey et l\'Atlético Mineiro de Ronaldinho.',
    },
    {
      'titre': '13 Championnats du Maroc (Botola)',
      'annee': 'Dernier titre invaincu en 2023-2024',
      'detail':
      'Sacre historique réalisé sans aucune défaite sur l\'ensemble de la saison '
          'de Botola Pro, accompagné de la Coupe du Trône.',
    },
  ];

  @override
  Widget build(BuildContext context) {
  return Scaffold(
  appBar: AppBar(
  title: const Text('Layouts Multi-Enfants & Route Dynamique'),
  backgroundColor: vertRaja,
  foregroundColor: Colors.white,
  ),
  body: ListView(
  padding: const EdgeInsets.all(16.0),
  children: [
  // 1. STACK + POSITIONED (Chapitre 5, p. 124)
  const Text(
  '1. Stack (Superposition de widgets) :',
  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
  ),
  const SizedBox(height: 8),
  Stack(
  children: [
  Container(
  height: 110,
  width: double.infinity,
  padding: const EdgeInsets.all(16),
  decoration: BoxDecoration(
  gradient: const LinearGradient(
  colors: [vertRaja, Color(0xFF009B5A)],
  ),
  borderRadius: BorderRadius.circular(14),
  ),
  child: const Column(
  crossAxisAlignment: CrossAxisAlignment.start,
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
  Text(
  'RAJA CLUB ATHLETIC',
  style: TextStyle(
  color: Colors.white,
  fontSize: 18,
  fontWeight: FontWeight.bold,
  ),
  ),
  SizedBox(height: 4),
  Text(
  'Superposition avec Stack & Positioned',
  style: TextStyle(color: Colors.white70, fontSize: 13),
  ),
  ],
  ),
  ),
  Positioned(
  top: 10,
  right: 12,
  child: Container(
  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
  decoration: BoxDecoration(
  color: Colors.amber,
  borderRadius: BorderRadius.circular(20),
  ),
  child: const Text(
  '★★★ 1949',
  style: TextStyle(
  fontWeight: FontWeight.bold,
  fontSize: 12,
  color: Colors.black,
  ),
  ),
  ),
  ),
  ],
  ),

  const SizedBox(height: 20),

  // 2. ROW & EXPANDED (Chapitre 5, p. 106-107)
  const Text(
  '2. Row & Expanded (Répartition proportionnelle) :',
  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
  ),
  const SizedBox(height: 8),
  Row(
  children: [
  Expanded(
  flex: 2,
  child: Container(
  padding: const EdgeInsets.all(12),
  color: vertRaja,
  child: const Text(
  'Expanded (flex: 2)',
  textAlign: TextAlign.center,
  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
  ),
  ),
  ),
  const SizedBox(width: 8),
  Expanded(
  flex: 1,
  child: Container(
  padding: const EdgeInsets.all(12),
  color: Colors.orange,
  child: const Text(
  'flex: 1',
  textAlign: TextAlign.center,
  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
  ),
  ),
  ),
  ],
  ),

  const SizedBox(height: 20),

  // 3. TABLE (Chapitre 5, p. 114)
  const Text(
  '3. Widget Table :',
  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
  ),
  const SizedBox(height: 8),
  Table(
  border: TableBorder.all(color: Colors.grey.shade400),
  columnWidths: const {
  0: FlexColumnWidth(2),
  1: FlexColumnWidth(1),
  },
  children: const [
  TableRow(
  decoration: BoxDecoration(color: Color(0xFFE8F5E9)),
  children: [
  Padding(
  padding: EdgeInsets.all(8.0),
  child: Text('Compétition', style: TextStyle(fontWeight: FontWeight.bold)),
  ),
  Padding(
  padding: EdgeInsets.all(8.0),
  child: Text('Titres', style: TextStyle(fontWeight: FontWeight.bold)),
  ),
  ],
  ),
  TableRow(
  children: [
  Padding(padding: EdgeInsets.all(8.0), child: Text('Botola Pro')),
  Padding(padding: EdgeInsets.all(8.0), child: Text('13')),
  ],
  ),
  TableRow(
  children: [
  Padding(padding: EdgeInsets.all(8.0), child: Text('Coupe du Trône')),
  Padding(padding: EdgeInsets.all(8.0), child: Text('9')),
  ],
  ),
  ],
  ),

  const SizedBox(height: 20),

  // 4. GRIDVIEW (Chapitre 5, p. 113)
  const Text(
  '4. GridView.count (Grille 3 colonnes) :',
  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
  ),
  const SizedBox(height: 8),
  GridView.count(
  crossAxisCount: 3,
  shrinkWrap: true,
  physics: const NeverScrollableScrollPhysics(),
  crossAxisSpacing: 8,
  mainAxisSpacing: 8,
  childAspectRatio: 1.4,
  children: [
  _buildGridBox(Icons.shield, 'Fierté'),
  _buildGridBox(Icons.groups, 'Curva Sud'),
  _buildGridBox(Icons.public, 'Mondial'),
  ],
  ),

  const SizedBox(height: 20),

  // 5. LISTVIEW + ROUTING DYNAMIQUE (Chapitre 5 & Chapitre 6)
  const Text(
  '5. ListTile + Routing Dynamique (Cliquez sur un titre) :',
  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
  ),
  const SizedBox(height: 8),
  ..._tropheeRaja.map((item) {
  return Card(
  child: ListTile(
  leading: const Icon(Icons.emoji_events, color: Colors.amber),
  title: Text(
  item['titre']!,
  style: const TextStyle(fontWeight: FontWeight.bold),
  ),
  subtitle: Text(item['annee']!),
  trailing: const Icon(Icons.open_in_new, size: 18, color: vertRaja),
  onTap: () {
  // ROUTING DYNAMIQUE (Route Transition - Chapitre 6, p. 131-136)
  // On instancie la route à la volée en passant les paramètres au constructeur
  Navigator.push(
  context,
  MaterialPageRoute(
  builder: (context) => DetailTropheeScreen(
  titre: item['titre']!,
  annee: item['annee']!,
  description: item['detail']!,
  ),
  ),
  );
  },
  ),
  );
  }),
  ],
  ),
  );
  }

  Widget _buildGridBox(IconData icon, String label) {
  return Container(
  decoration: BoxDecoration(
  color: Colors.green.shade50,
  borderRadius: BorderRadius.circular(10),
  border: Border.all(color: vertRaja),
  ),
  child: Column(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
  Icon(icon, color: vertRaja),
  const SizedBox(height: 4),
  Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12)),
  ],
  ),
  );
  }
}

/// Écran de destination ouvert dynamiquement via MaterialPageRoute (Chapitre 6)
class DetailTropheeScreen extends StatelessWidget {
  final String titre;
  final String annee;
  final String description;

  const DetailTropheeScreen({
    super.key,
    required this.titre,
    required this.annee,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    const Color vertRaja = Color(0xFF006B3F);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Détail (Route Dynamique)'),
        backgroundColor: vertRaja,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.emoji_events, size: 70, color: Colors.amber),
                  const SizedBox(height: 16),
                  Text(
                    titre,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: vertRaja,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Chip(label: Text(annee)),
                  const SizedBox(height: 16),
                  Text(
                    description,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 15, height: 1.4),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Retour (Navigator.pop)'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: vertRaja,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}