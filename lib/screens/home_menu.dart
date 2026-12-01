import 'package:flutter/material.dart';

class HomeMenu extends StatelessWidget {
  const HomeMenu({super.key});

  // Palette de couleurs créative
  static const Color primaryGreen = Color(0xFF00C853);
  static const Color secondaryYellow = Color(0xFFFFD600);
  static const Color accentBlue = Color(0xFF2962FF);
  static const Color darkText = Color(0xFF1A1A1A);
  static const Color bgWhite = Color(0xFFF5F7FA);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgWhite,
      appBar: AppBar(
        title: const Text(
          'TP Flutter - Creative Edition',
          style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.2),
        ),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [primaryGreen, accentBlue],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        foregroundColor: Colors.white,
        elevation: 10,
        shadowColor: primaryGreen.withValues(alpha: 0.5),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20.0),
        children: [
          // En-tête interactif créatif
          GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: accentBlue,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  content: const Text(
                    '✨ Astuce : Double-cliquez sur cette carte !',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            onDoubleTap: () {
              showDialog(
                context: context,
                builder: (ctx) => AlertDialog(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  title: const Row(
                    children: [
                      Icon(Icons.auto_awesome, color: secondaryYellow),
                      SizedBox(width: 8),
                      Text('À propos du projet', style: TextStyle(color: primaryGreen)),
                    ],
                  ),
                  content: const Text(
                    'Application regroupant les concepts Dart & Flutter avec un design créatif, moderne et coloré.',
                    style: TextStyle(color: darkText),
                  ),
                  actions: [
                    TextButton(
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.white,
                        backgroundColor: primaryGreen,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () => Navigator.pop(ctx),
                      child: const Text('Génial !'),
                    ),
                  ],
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [primaryGreen, secondaryYellow],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: primaryGreen.withValues(alpha: 0.4),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: Colors.white24,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.rocket_launch, color: Colors.white, size: 36),
                  ),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Bienvenue dans mon Projet',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Appuyez ou double-cliquez pour explorer !',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 30),
          Row(
            children: [
              const Icon(Icons.apps, color: accentBlue),
              const SizedBox(width: 8),
              Text(
                'Écrans Principaux',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: darkText.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          _buildMenuCard(
            context: context,
            titre: 'Exemple StatelessWidget',
            sousTitre: 'Design immuable et stylé',
            icone: Icons.layers_outlined,
            couleur: primaryGreen,
            route: '/stateless',
          ),
          _buildMenuCard(
            context: context,
            titre: 'Exemple StatefulWidget',
            sousTitre: 'Interactivité et animations',
            icone: Icons.autorenew,
            couleur: accentBlue,
            route: '/stateful',
          ),
          _buildMenuCard(
            context: context,
            titre: 'Calculatrice Créative',
            sousTitre: 'Opérations mathématiques fun',
            icone: Icons.calculate_outlined,
            couleur: secondaryYellow,
            iconColor: darkText,
            route: '/calculatrice',
          ),

          const SizedBox(height: 30),
          Row(
            children: [
              const Icon(Icons.color_lens, color: secondaryYellow),
              const SizedBox(width: 8),
              Text(
                'Ateliers Images & UI Design',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                  color: darkText.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          _buildMenuCard(
            context: context,
            titre: 'Tests Images',
            sousTitre: 'Asset, Network, File, Memory',
            icone: Icons.image_outlined,
            couleur: primaryGreen,
            route: '/images_menu',
          ),
          _buildMenuCard(
            context: context,
            titre: 'Catalogue UI Design',
            sousTitre: 'Layouts créatifs et Material',
            icone: Icons.dashboard_customize_outlined,
            couleur: accentBlue,
            route: '/ui_design_menu',
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildMenuCard({
    required BuildContext context,
    required String titre,
    required String sousTitre,
    required IconData icone,
    required Color couleur,
    Color? iconColor,
    required String route,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: couleur.withValues(alpha: 0.2), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: couleur.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          highlightColor: couleur.withValues(alpha: 0.1),
          splashColor: couleur.withValues(alpha: 0.2),
          onTap: () {
            Navigator.pushNamed(context, route);
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: couleur.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(icone, color: iconColor ?? couleur, size: 28),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        titre,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                          color: darkText,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        sousTitre,
                        style: TextStyle(
                          fontSize: 13,
                          color: darkText.withValues(alpha: 0.6),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios_rounded, size: 20, color: couleur.withValues(alpha: 0.5)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
