import 'package:flutter/material.dart';

class TestLayoutsMulti extends StatelessWidget {
  const TestLayoutsMulti({super.key});

  static const Color primaryGreen = Color(0xFF00C853);
  static const Color accentBlue = Color(0xFF2962FF);
  static const Color secondaryYellow = Color(0xFFFFD600);
  static const Color darkText = Color(0xFF1A1A1A);
  static const Color bgWhite = Color(0xFFF5F7FA);

  final List<Map<String, String>> _tropheeRaja = const [
    {
      'titre': '3 Ligues des Champions CAF',
      'annee': '1989, 1997, 1999',
      'detail': 'Le Raja Club Athletic a remporté la prestigieuse Ligue des Champions de la CAF à trois reprises, inscrivant son nom parmi les géants du football africain.',
    },
    {
      'titre': 'Finale Coupe du Monde des Clubs',
      'annee': '2013',
      'detail': 'Parcours historique à Agadir et Marrakech avec des victoires face à Auckland City, Monterrey et l\'Atlético Mineiro de Ronaldinho.',
    },
    {
      'titre': '13 Championnats du Maroc',
      'annee': '2023-2024 (Invaincu)',
      'detail': 'Sacre historique réalisé sans aucune défaite sur l\'ensemble de la saison de Botola Pro, accompagné de la Coupe du Trône.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgWhite,
      appBar: AppBar(
        title: const Text('Layouts Multi-Enfants', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
        backgroundColor: primaryGreen,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(bottom: Radius.circular(24))),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(24.0),
        children: [
          _buildSectionTitle(Icons.layers_rounded, 'Stack & Positioned', accentBlue),
          const SizedBox(height: 16),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                height: 120,
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [primaryGreen, accentBlue]),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: primaryGreen.withValues(alpha: 0.3), blurRadius: 15, offset: const Offset(0, 8))],
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('RAJA CASABLANCA', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900)),
                    SizedBox(height: 4),
                    Text('Superposition parfaite', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              Positioned(
                top: -12,
                right: 20,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: secondaryYellow,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 5, offset: const Offset(0, 2))],
                  ),
                  child: const Text('★★★ 1949', style: TextStyle(fontWeight: FontWeight.w900, color: darkText)),
                ),
              ),
            ],
          ),

          const SizedBox(height: 32),
          _buildSectionTitle(Icons.table_rows_rounded, 'Row & Expanded', primaryGreen),
          const SizedBox(height: 16),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 5))],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      color: primaryGreen,
                      child: const Column(
                        children: [
                          Text('FLEX: 2', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20)),
                          Text('Occupe 2/3', style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      color: secondaryYellow,
                      child: const Column(
                        children: [
                          Text('FLEX: 1', style: TextStyle(color: darkText, fontWeight: FontWeight.w900, fontSize: 20)),
                          Text('Occupe 1/3', style: TextStyle(color: Colors.black54, fontWeight: FontWeight.bold)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 32),
          _buildSectionTitle(Icons.grid_view_rounded, 'GridView.count', secondaryYellow),
          const SizedBox(height: 16),
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.2,
            children: [
              _buildGridBox(Icons.shield_rounded, 'Fierté', primaryGreen),
              _buildGridBox(Icons.groups_rounded, 'Curva Sud', accentBlue),
              _buildGridBox(Icons.public_rounded, 'Mondial', secondaryYellow, iconColor: darkText),
            ],
          ),

          const SizedBox(height: 32),
          _buildSectionTitle(Icons.list_alt_rounded, 'ListView & Route', accentBlue),
          const SizedBox(height: 16),
          ..._tropheeRaja.map((item) {
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4))],
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    Navigator.push(
                      context,
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) => DetailTropheeScreen(
                          titre: item['titre']!,
                          annee: item['annee']!,
                          description: item['detail']!,
                        ),
                        transitionsBuilder: (context, animation, secondaryAnimation, child) {
                          return FadeTransition(opacity: animation, child: child); // Animation personnalisée !
                        },
                      ),
                    );
                  },
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(color: secondaryYellow.withValues(alpha: 0.2), shape: BoxShape.circle),
                          child: const Icon(Icons.emoji_events_rounded, color: secondaryYellow, size: 28),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item['titre']!, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16, color: darkText)),
                              const SizedBox(height: 4),
                              Text(item['annee']!, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                        const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.grey),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(IconData icon, String title, Color color) {
    return Row(
      children: [
        Icon(icon, color: color),
        const SizedBox(width: 8),
        Text(title, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: darkText.withValues(alpha: 0.8))),
      ],
    );
  }

  Widget _buildGridBox(IconData icon, String label, Color bgColor, {Color iconColor = Colors.white}) {
    return Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: bgColor.withValues(alpha: 0.3), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: iconColor, size: 32),
          const SizedBox(height: 8),
          Text(label, style: TextStyle(fontWeight: FontWeight.w900, fontSize: 12, color: iconColor)),
        ],
      ),
    );
  }
}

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
    const Color primaryGreen = Color(0xFF00C853);
    const Color secondaryYellow = Color(0xFFFFD600);
    const Color darkText = Color(0xFF1A1A1A);

    return Scaffold(
      backgroundColor: primaryGreen,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Container(
            padding: const EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(32),
              boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 20, offset: Offset(0, 10))],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: secondaryYellow.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.emoji_events_rounded, size: 80, color: secondaryYellow),
                ),
                const SizedBox(height: 24),
                Text(
                  titre,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w900, color: darkText),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: darkText,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(annee, style: const TextStyle(color: secondaryYellow, fontWeight: FontWeight.bold, fontSize: 16)),
                ),
                const SizedBox(height: 24),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 16, height: 1.5, color: Colors.black54),
                ),
                const SizedBox(height: 32),
                FilledButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded),
                  label: const Text('FERMER', style: TextStyle(fontWeight: FontWeight.w900)),
                  style: FilledButton.styleFrom(
                    backgroundColor: primaryGreen,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
