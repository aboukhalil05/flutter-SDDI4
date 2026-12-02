import 'package:flutter/material.dart';
import '../main.dart';

/// Modèle d'un module du menu (POO — Chapitre 4).
class ModuleItem {
  final String titre;
  final String sousTitre;
  final String chapitre;
  final IconData icone;
  final String route;

  const ModuleItem({
    required this.titre,
    required this.sousTitre,
    required this.chapitre,
    required this.icone,
    required this.route,
  });
}

class HomeMenu extends StatelessWidget {
  const HomeMenu({super.key});

  static const Color _fond = Color(0xFFF4F7F5);

  static const List<ModuleItem> _modules = [
    ModuleItem(
      titre: 'Identité & Devise du Club',
      sousTitre: 'StatelessWidget • Text RTL/LTR & Icon',
      chapitre: 'Ch. 2 & 5',
      icone: Icons.shield_outlined,
      route: '/stateless',
    ),
    ModuleItem(
      titre: 'Tableau de Bord Jour de Match',
      sousTitre: 'StatefulWidget • Compteur Buts, Slider & Switch',
      chapitre: 'Ch. 2 & 5',
      icone: Icons.sports_soccer,
      route: '/stateful',
    ),
    ModuleItem(
      titre: 'Calculatrice Billetterie & Stats',
      sousTitre: 'POO Dart • Classe Calcul, static & Exceptions',
      chapitre: 'Ch. 4',
      icone: Icons.calculate_outlined,
      route: '/calculatrice',
    ),
    ModuleItem(
      titre: 'Carte Adhérent (2 Fichiers)',
      sousTitre: 'Communication de données entre 2 pages',
      chapitre: 'Ch. 6',
      icone: Icons.badge_outlined,
      route: '/communication',
    ),
    ModuleItem(
      titre: 'Galerie Médias & Curva Sud Magana',
      sousTitre: 'Image.asset, network, file (galerie) & memory',
      chapitre: 'Ch. 5',
      icone: Icons.photo_library_outlined,
      route: '/images_menu',
    ),
    ModuleItem(
      titre: 'Catalogue UI Design & Layouts',
      sousTitre: 'Widgets Material Android & Mise en page',
      chapitre: 'Ch. 5',
      icone: Icons.dashboard_customize_outlined,
      route: '/ui_design_menu',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _fond,
      appBar: AppBar(
        title: const Text('RAJA CLUB ATHLETIC • HUB'),
        foregroundColor: Colors.white,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [RajaColors.vertFonce, RajaColors.vertRaja]),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 28),
        children: [
          _banniere(context),
          const SizedBox(height: 16),
          const _InfoStrip(),
          const SizedBox(height: 24),
          Row(
            children: [
              Container(
                width: 4,
                height: 18,
                decoration: BoxDecoration(
                  color: RajaColors.orEtoiles,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 10),
              const Text(
                'MODULES DU COURS & CLUB',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  color: RajaColors.vertFonce,
                  letterSpacing: 1.2,
                ),
              ),
              const Spacer(),
              Text('${_modules.length} modules',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
            ],
          ),
          const SizedBox(height: 12),
          for (int i = 0; i < _modules.length; i++)
            _AnimatedEntry(
              index: i,
              child: _ModuleCard(numero: i + 1, module: _modules[i]),
            ),
          const SizedBox(height: 12),
          const Center(
            child: Text(
              'Dima Raja 💚 • Depuis 1949',
              style: TextStyle(color: RajaColors.vertRaja, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  // Bannière interactive : GestureDetector (tap + double tap) — Ch. 3 & 6
  Widget _banniere(BuildContext context) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            content: const Text('Dima Raja ! Double-cliquez pour voir l\'architecture du TP.'),
            backgroundColor: RajaColors.vertRaja,
          ),
        );
      },
      onDoubleTap: () {
        showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
            icon: const Icon(Icons.shield, size: 40, color: RajaColors.vertRaja),
            title: const Text('Projet Flutter — Cours AIAC'),
            content: const Text(
              'Application thématique Raja Club Athletic intégrant : '
                  'Stateless/Stateful, POO Dart, 4 sources Image, '
                  'Layouts Material & Routage Statique/Dynamique.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Dima Raja'),
              ),
            ],
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [RajaColors.vertFonce, RajaColors.vertRaja],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: RajaColors.orEtoiles, width: 1.5),
          boxShadow: const [
            BoxShadow(color: Colors.black26, blurRadius: 14, offset: Offset(0, 6)),
          ],
        ),
        child: Row(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: RajaColors.orEtoiles,
                  ),
                  child: CircleAvatar(
                    radius: 36,
                    backgroundColor: Colors.white,
                    child: Padding(
                      padding: const EdgeInsets.all(6.0),
                      child: Image.asset(
                        'assets/images/img_1.png',
                        errorBuilder: (_, _, _) => const Icon(
                          Icons.shield,
                          color: RajaColors.vertRaja,
                          size: 40,
                        ),
                      ),
                    ),
                  ),
                ),
                const Positioned(
                  top: -6,
                  right: -4,
                  child: Icon(Icons.star, color: RajaColors.orEtoiles, size: 22),
                ),
              ],
            ),
            const SizedBox(width: 18),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'DIMA RAJA • 1949',
                    style: TextStyle(
                      color: RajaColors.orEtoiles,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.4,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Espace Supporter\n& TP Flutter',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      height: 1.2,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    children: [
                      Icon(Icons.touch_app, size: 14, color: Colors.white70),
                      SizedBox(width: 4),
                      Text(
                        'Touchez ou double-cliquez',
                        style: TextStyle(color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ───────────────────── Bandeau d'infos club ─────────────────────

class _InfoStrip extends StatelessWidget {
  const _InfoStrip();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(child: _InfoTile(icone: Icons.emoji_events, valeur: '13', label: 'Titres Botola')),
        SizedBox(width: 10),
        Expanded(child: _InfoTile(icone: Icons.public, valeur: '3', label: 'Ligues des champions')),
        SizedBox(width: 10),
        Expanded(child: _InfoTile(icone: Icons.location_on, valeur: 'Casa Verde', label: 'Berceau du club', petit: true)),
      ],
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icone;
  final String valeur, label;
  final bool petit;
  const _InfoTile({
    required this.icone,
    required this.valeur,
    required this.label,
    this.petit = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Icon(icone, color: RajaColors.orEtoiles, size: 22),
          const SizedBox(height: 4),
          Text(
            valeur,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: petit ? 13 : 20,
              fontWeight: FontWeight.w800,
              color: RajaColors.vertRaja,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: TextStyle(fontSize: 10.5, color: Colors.grey.shade700),
          ),
        ],
      ),
    );
  }
}

// ───────────────────── Carte de module ─────────────────────

class _ModuleCard extends StatelessWidget {
  final int numero;
  final ModuleItem module;
  const _ModuleCard({required this.numero, required this.module});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: Colors.white,
        elevation: 1.5,
        shadowColor: Colors.black26,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: () => Navigator.pushNamed(context, module.route),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                // Pastille icône + numéro
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [RajaColors.vertFonce, RajaColors.vertRaja],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(module.icone, color: Colors.white, size: 28),
                    ),
                    Positioned(
                      top: -6,
                      left: -6,
                      child: CircleAvatar(
                        radius: 11,
                        backgroundColor: RajaColors.orEtoiles,
                        child: Text(
                          '$numero',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: RajaColors.vertFonce,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        module.titre,
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        module.sousTitre,
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: RajaColors.vertRaja.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          module.chapitre,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: RajaColors.vertRaja,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios, size: 16, color: RajaColors.vertRaja),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ───────────────────── Animation d'entrée échelonnée ─────────────────────

class _AnimatedEntry extends StatelessWidget {
  final int index;
  final Widget child;
  const _AnimatedEntry({required this.index, required this.child});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 400 + index * 120),
      curve: Curves.easeOutCubic,
      builder: (context, t, c) => Opacity(
        opacity: t,
        child: Transform.translate(offset: Offset(0, 24 * (1 - t)), child: c),
      ),
      child: child,
    );
  }
}