import 'package:flutter/material.dart';

class HomeMenu extends StatelessWidget {
  const HomeMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'TP Flutter - Cours AIAC',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        elevation: 2,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // En-tête interactif utilisant GestureDetector (Chapitre 3 & 6)
          GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Astuce : Double-cliquez sur cette carte !'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            onDoubleTap: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  title: const Text('À propos du projet'),
                  content: const Text(
                    'Application regroupant les concepts Dart & Flutter : '
                        'Widgets, Layouts, POO, Gestion d\'état et Routage.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('OK'),
                    ),
                  ],
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Colors.deepOrange, Colors.orangeAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.deepOrange.withValues(alpha: 0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Row(
                children: [
                  Icon(Icons.flight_takeoff, color: Colors.white, size: 42),
                  SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Bienvenue dans mon Projet',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Appuyez ou double-cliquez ici (GestureDetector)',
                          style: TextStyle(color: Colors.white70, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 24),
          const Text(
            'Chapitres 2, 4 & 5 : Écrans Principaux',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 10),

          // Menu de navigation vers les écrans (ListTile + Named Routes)
          _buildMenuCard(
            context: context,
            titre: '1. Exemple StatelessWidget',
            sousTitre: 'Interface immuable, TextStyle, RTL/LTR & Icon',
            icone: Icons.layers_outlined,
            couleur: Colors.blue,
            route: '/stateless',
          ),
          _buildMenuCard(
            context: context,
            titre: '2. Exemple StatefulWidget',
            sousTitre: 'Compteur, setState(), TextField, Slider & Switch',
            icone: Icons.autorenew,
            couleur: Colors.teal,
            route: '/stateful',
          ),
          _buildMenuCard(
            context: context,
            titre: '3. Calculatrice POO Dart',
            sousTitre: 'Classe Calcul, variables static, switch & Exceptions',
            icone: Icons.calculate_outlined,
            couleur: Colors.deepPurple,
            route: '/calculatrice',
          ),

          const SizedBox(height: 20),
          const Text(
            'Chapitre 5 : Ateliers Images & UI Design',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 10),

          _buildMenuCard(
            context: context,
            titre: '4. Tests Images (Asset, Network, File, Memory)',
            sousTitre: 'Exploration des 4 constructeurs du widget Image',
            icone: Icons.image_outlined,
            couleur: Colors.indigo,
            route: '/images_menu',
          ),
          _buildMenuCard(
            context: context,
            titre: '5. Catalogue UI Design & Layouts',
            sousTitre: 'Material, Cupertino, Row, Column, Stack & GridView',
            icone: Icons.dashboard_customize_outlined,
            couleur: Colors.amber[800]!,
            route: '/ui_design_menu',
          ),
        ],
      ),
    );
  }

  // Méthode utilitaire pour construire chaque carte du menu
  Widget _buildMenuCard({
    required BuildContext context,
    required String titre,
    required String sousTitre,
    required IconData icone,
    required Color couleur,
    required String route,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: couleur.withValues(alpha: 0.15),
          child: Icon(icone, color: couleur),
        ),
        title: Text(
          titre,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
        ),
        subtitle: Text(sousTitre, style: const TextStyle(fontSize: 12)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          // Navigation via Named Route (Chapitre 6)
          Navigator.pushNamed(context, route);
        },
      ),
    );
  }
}