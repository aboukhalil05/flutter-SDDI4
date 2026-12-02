import 'package:flutter/material.dart';
import '../main.dart';

/// Image.asset — Derby de Casablanca (Raja vs Wydad)
/// Deux cartes : titre, image, description.
class TestImageAsset extends StatelessWidget {
  const TestImageAsset({super.key});

  static const Color _fond = Color(0xFFF4F7F5);
  static final Color _rougeWydad = Colors.red.shade700;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _fond,
      appBar: AppBar(
        title: const Text('Image.asset — Derby de Casablanca'),
        foregroundColor: Colors.white,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [RajaColors.vertFonce, RajaColors.vertRaja]),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ───────── Carte 1 : Lala Wydad ─────────
          _FadeIn(
            delai: 0,
            child: _DerbyCard(
              etiquette: 'LE CLUB DU PEUPLE',
              texte: 'Le Raja est le club marocain le plus titré du XXIe siècle '
                  'et celui qui remporte le plus de victoires dans le Derby '
                  'de Casablanca face à « Lala Wydad ».',
              asset: 'assets/images/img.png',
              titre: 'Lala Wydad',
              couleurTitre: _rougeWydad,
            ),
          ),
          const SizedBox(height: 20),

          // ───────── Carte 2 : Derby Choha ─────────
          _FadeIn(
            delai: 250,
            child: _DerbyCard(
              etiquette: 'RECORD HISTORIQUE',
              texte: 'Le record de la plus large victoire dans l\'histoire du '
                  'Derby de Casablanca est une victoire du Raja Club Athletic '
                  'sur le score de 5-1 contre le Wydad AC.',
              asset: 'assets/images/img_2.png',
              titre: 'Derby Choha',
              couleurTitre: RajaColors.vertRaja,
              pied: const _Scoreboard(),
            ),
          ),
          const SizedBox(height: 12),
          const Center(
            child: Text(
              'Dima Raja 💚',
              style: TextStyle(color: RajaColors.vertRaja, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────── Carte générique ─────────────────────

class _DerbyCard extends StatelessWidget {
  final String etiquette, texte, asset, titre;
  final Color couleurTitre;
  final Widget? pied;

  const _DerbyCard({
    required this.etiquette,
    required this.texte,
    required this.asset,
    required this.titre,
    required this.couleurTitre,
    this.pied,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: RajaColors.vertRaja, width: 1.5),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 12, offset: Offset(0, 6)),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 1) TITRE
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.star, size: 14, color: RajaColors.orEtoiles),
                    const SizedBox(width: 6),
                    Text(
                      etiquette,
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.3,
                        color: RajaColors.orEtoiles,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  titre,
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1,
                    color: couleurTitre,
                  ),
                ),
              ],
            ),
          ),

          // 2) IMAGE
          SizedBox(
            height: 220,
            child: Image.asset(
              asset,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                color: Colors.grey.shade200,
                alignment: Alignment.center,
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Vérifiez $asset dans pubspec.yaml',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            ),
          ),

          // 3) DESCRIPTION
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 18),
            child: Text(
              texte,
              style: const TextStyle(fontSize: 15, height: 1.5, color: RajaColors.vertFonce),
            ),
          ),
          if (pied != null) pied!,
        ],
      ),
    );
  }
}

// ───────────────────── Tableau de score 5-1 ─────────────────────

class _Scoreboard extends StatelessWidget {
  const _Scoreboard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
      color: RajaColors.vertFonce,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              const _Equipe(nom: 'RAJA', couleur: Colors.white),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
                decoration: BoxDecoration(
                  color: RajaColors.orEtoiles,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  '5 – 1',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900, color: RajaColors.vertFonce),
                ),
              ),
              _Equipe(nom: 'WYDAD', couleur: Colors.red.shade200),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            'Coupe du Trône 1995-96 • Quart de finale',
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

class _Equipe extends StatelessWidget {
  final String nom;
  final Color couleur;
  const _Equipe({required this.nom, required this.couleur});

  @override
  Widget build(BuildContext context) {
    return Text(
      nom,
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, letterSpacing: 1.2, color: couleur),
    );
  }
}

// ───────────────────── Animation d'apparition ─────────────────────

class _FadeIn extends StatelessWidget {
  final int delai; // décalage ajouté à la durée (effet échelonné)
  final Widget child;
  const _FadeIn({required this.delai, required this.child});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 500 + delai),
      curve: Curves.easeOutCubic,
      builder: (context, t, c) => Opacity(
        opacity: t,
        child: Transform.translate(offset: Offset(0, 30 * (1 - t)), child: c),
      ),
      child: child,
    );
  }
}