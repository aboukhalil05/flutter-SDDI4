import 'package:flutter/material.dart';
import '../main.dart';

/// Écran « Widgets Basiques » — version redesignée.
/// StatelessWidget : aucune donnée ne change via setState,
/// seules les animations (TweenAnimationBuilder) sont dynamiques.
class TestWidgetsBasiques extends StatelessWidget {
  const TestWidgetsBasiques({super.key});

  static const Color _fond = Color(0xFFF4F7F5);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _fond,
      appBar: AppBar(
        title: const Text('Widgets Basiques — Raja CA'),
        foregroundColor: Colors.white,
        backgroundColor: RajaColors.vertFonce,
      ),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          const _HeroHeader(),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Cartes de stats qui "remontent" sur le header
                Transform.translate(
                  offset: const Offset(0, -28),
                  child: const Row(
                    children: [
                      Expanded(child: _StatCard(valeur: 13, label: 'Championnats', icone: Icons.emoji_events)),
                      SizedBox(width: 10),
                      Expanded(child: _StatCard(valeur: 9, label: 'Coupes du Trône', icone: Icons.workspace_premium)),
                      SizedBox(width: 10),
                      Expanded(child: _StatCard(valeur: 3, label: 'Ligues des champions', icone: Icons.public)),
                    ],
                  ),
                ),
                const _SectionTitle('Surnoms du club'),
                const Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _NickChip('Les Verts'),
                    _NickChip('Les Aigles Verts'),
                    _NickChip('Le Club du peuple'),
                    _NickChip('Le Raja Mondial'),
                    _NickChip('النسور الخضر', rtl: true),
                  ],
                ),
                const _SectionTitle('À propos'),
                Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                    side: BorderSide(color: Colors.grey.shade200),
                  ),
                  color: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      children: [
                        Text(
                          'Fondé le 20 mars 1949 à Derb Sultan par des nationalistes '
                              'et syndicalistes marocains, le Raja Club Athletic est l\'un '
                              'des clubs les plus titrés d\'Afrique. Surnommé « le club du '
                              'peuple », il est porté par l\'une des plus ferventes '
                              'communautés de supporters du continent.',
                          maxLines: 4,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.grey.shade800, height: 1.5),
                        ),
                        const Divider(height: 28),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _IconLabel(Icons.sports_soccer, 'Football', RajaColors.vertRaja),
                            _IconLabel(Icons.emoji_events, 'Trophées', RajaColors.orEtoiles),
                            _IconLabel(Icons.stadium, 'Stade', RajaColors.vertFonce),
                            _IconLabel(Icons.favorite, 'Supporters', Colors.red),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const _SectionTitle('Dates clés'),
                const _TimelineItem(annee: '1949', titre: 'Fondation du club', detail: 'Quartier populaire de Derb Sultan, Casablanca.'),
                const _TimelineItem(annee: '1989', titre: 'Première Ligue des champions', detail: 'Premier sacre continental du club.'),
                const _TimelineItem(annee: '1995–2001', titre: 'Six titres consécutifs', detail: 'Un record en championnat du Maroc.'),
                const _TimelineItem(annee: '1999', titre: '3e Ligue des champions', detail: 'Troisième étoile sur le logo.'),
                const _TimelineItem(annee: '2013', titre: 'Finale du Mondial des clubs', detail: 'Défaite face au Bayern Munich.'),
                const _TimelineItem(annee: '2018', titre: 'Coupe de la Confédération', detail: 'Un second titre suivra en 2021.'),
                const _TimelineItem(annee: '2024', titre: 'Saison sans défaite', detail: 'Saison exceptionnelle.', dernier: true),

              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────── HEADER ─────────────────────────

class _HeroHeader extends StatelessWidget {
  const _HeroHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 56),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [RajaColors.vertFonce, RajaColors.vertRaja],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: Column(
        children: [
          // 1 grande étoile + 3 petites, comme sur le logo
          const Icon(Icons.star, size: 30, color: RajaColors.orEtoiles),
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.star, size: 18, color: RajaColors.orEtoiles),
              SizedBox(width: 4),
              Icon(Icons.star, size: 18, color: RajaColors.orEtoiles),
              SizedBox(width: 4),
              Icon(Icons.star, size: 18, color: RajaColors.orEtoiles),
            ],
          ),
          const SizedBox(height: 10),
          Container(
            width: 96,
            height: 96,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              border: Border.all(color: RajaColors.orEtoiles, width: 3),
              boxShadow: const [
                BoxShadow(color: Colors.black38, blurRadius: 14, offset: Offset(0, 6)),
              ],
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/images/img_1.png',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Icon(Icons.sports_soccer, size: 54, color: RajaColors.vertRaja),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'نادي الرجاء الرياضي العالمي',
            textDirection: TextDirection.rtl,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 6),
          const Text(
            'Raja Club Athletic • Casablanca',
            textDirection: TextDirection.ltr,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white70, letterSpacing: .5),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Depuis 1949 · Le club du peuple',
              style: TextStyle(color: Colors.white, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

// ───────────────────────── COMPOSANTS ─────────────────────────

class _StatCard extends StatelessWidget {
  final int valeur;
  final String label;
  final IconData icone;
  const _StatCard({required this.valeur, required this.label, required this.icone});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
        child: Column(
          children: [
            Icon(icone, color: RajaColors.orEtoiles, size: 26),
            const SizedBox(height: 6),
            // Compteur animé 0 → valeur
            TweenAnimationBuilder<int>(
              tween: IntTween(begin: 0, end: valeur),
              duration: const Duration(milliseconds: 1400),
              curve: Curves.easeOutCubic,
              builder: (context, v, _) => Text(
                '$v',
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: RajaColors.vertRaja),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String texte;
  const _SectionTitle(this.texte);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 8, bottom: 12),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 20,
            decoration: BoxDecoration(
              color: RajaColors.orEtoiles,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 10),
          Text(
            texte,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: RajaColors.vertFonce),
          ),
        ],
      ),
    );
  }
}

class _NickChip extends StatelessWidget {
  final String texte;
  final bool rtl;
  const _NickChip(this.texte, {this.rtl = false});

  @override
  Widget build(BuildContext context) {
    return Chip(
      label: Text(
        texte,
        textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
        style: const TextStyle(color: RajaColors.vertFonce, fontWeight: FontWeight.w600),
      ),
      backgroundColor: Colors.white,
      side: const BorderSide(color: RajaColors.vertRaja),
      avatar: const Icon(Icons.shield, size: 16, color: RajaColors.vertRaja),
    );
  }
}

class _IconLabel extends StatelessWidget {
  final IconData icone;
  final String label;
  final Color couleur;
  const _IconLabel(this.icone, this.label, this.couleur);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 26,
          backgroundColor: couleur.withValues(alpha: 0.12),
          child: Icon(icone, size: 28, color: couleur),
        ),
        const SizedBox(height: 6),
        Text(label, style: TextStyle(fontSize: 12, color: Colors.grey.shade700)),
      ],
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final String annee, titre, detail;
  final bool dernier;
  const _TimelineItem({
    required this.annee,
    required this.titre,
    required this.detail,
    this.dernier = false,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 28,
            child: Column(
              children: [
                Container(
                  width: 14,
                  height: 14,
                  margin: const EdgeInsets.only(top: 4),
                  decoration: BoxDecoration(
                    color: RajaColors.vertRaja,
                    shape: BoxShape.circle,
                    border: Border.all(color: RajaColors.orEtoiles, width: 3),
                  ),
                ),
                if (!dernier)
                  Expanded(child: Container(width: 2, color: RajaColors.vertRaja.withValues(alpha: 0.3))),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 18, left: 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(annee, style: const TextStyle(fontWeight: FontWeight.w800, color: RajaColors.vertRaja, fontSize: 15)),
                  Text(titre, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                  const SizedBox(height: 2),
                  Text(detail, style: TextStyle(color: Colors.grey.shade700, fontSize: 13)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}