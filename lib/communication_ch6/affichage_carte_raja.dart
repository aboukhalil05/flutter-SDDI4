import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../main.dart';

/// Fichier 2 : Carte supporter — reçoit les données du Fichier 1.
/// Touchez la carte pour la retourner (animation 3D).
class AffichageCarteRajaScreen extends StatefulWidget {
  final String nom;
  final String prenom;
  final String tribune;
  final String numeroMaillot;
  final String joueurFavori;

  const AffichageCarteRajaScreen({
    super.key,
    required this.nom,
    required this.prenom,
    required this.tribune,
    required this.numeroMaillot,
    required this.joueurFavori,
  });

  @override
  State<AffichageCarteRajaScreen> createState() => _AffichageCarteRajaScreenState();
}

class _AffichageCarteRajaScreenState extends State<AffichageCarteRajaScreen> {
  bool _retournee = false;

  static const Color _fond = Color(0xFFF4F7F5);

  // ───────────── Données dérivées ─────────────

  String get _nomComplet => '${widget.prenom} ${widget.nom}'.trim();

  String get _numeroMembre {
    final n = widget.numeroMaillot.replaceAll(RegExp(r'[^0-9]'), '').padLeft(4, '0');
    final fin = n.length > 4 ? n.substring(n.length - 4) : n;
    return '1949 0320 $fin'; // 20 mars 1949 : date de fondation du club
  }

  String get _initiales {
    final p = widget.prenom.trim();
    final n = widget.nom.trim();
    final s = '${p.isEmpty ? '' : p[0]}${n.isEmpty ? '' : n[0]}'.toUpperCase();
    return s.isEmpty ? 'RC' : s;
  }

  int get _graine => '${widget.prenom}${widget.nom}${widget.numeroMaillot}${widget.tribune}'
      .codeUnits
      .fold(7, (a, b) => (a * 31 + b) & 0x7fffffff);

  String _ou(String v) => v.trim().isEmpty ? '—' : v;

  // ═════════════════════════ BUILD ═════════════════════════

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _fond,
      appBar: AppBar(
        title: const Text('Fichier 2 : Carte Officielle RCA'),
        foregroundColor: Colors.white,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [RajaColors.vertFonce, RajaColors.vertRaja]),
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
        child: Column(
          children: [
            // Entrée animée + carte retournable
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeOutBack,
              builder: (context, t, child) => Opacity(
                opacity: t.clamp(0.0, 1.0).toDouble(),
                child: Transform.translate(offset: Offset(0, 50 * (1 - t)), child: child),
              ),
              child: GestureDetector(
                onTap: () => setState(() => _retournee = !_retournee),
                child: _carteRetournable(),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.flip, size: 18, color: RajaColors.vertRaja),
                const SizedBox(width: 6),
                Text(
                  _retournee ? 'Touchez la carte pour voir le recto' : 'Touchez la carte pour la retourner',
                  style: TextStyle(color: Colors.grey.shade700, fontSize: 13),
                ),
              ],
            ),
            const SizedBox(height: 26),
            _ficheDonnees(),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: RajaColors.vertRaja,
                      side: const BorderSide(color: RajaColors.vertRaja),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    icon: const Icon(Icons.copy),
                    label: const Text('Copier le n°'),
                    onPressed: _copierNumero,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: RajaColors.vertRaja,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.edit),
                    label: const Text('Modifier mes données'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Text('(Retour Fichier 1)', style: TextStyle(color: Colors.grey.shade600, fontSize: 11)),
          ],
        ),
      ),
    );
  }

  void _copierNumero() {
    Clipboard.setData(ClipboardData(text: _numeroMembre));
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: RajaColors.vertFonce,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: Text('N° de membre copié : $_numeroMembre'),
      ),
    );
  }

  // ───────────── Animation de retournement 3D ─────────────

  Widget _carteRetournable() {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: _retournee ? math.pi : 0),
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeInOutCubic,
      builder: (context, angle, _) {
        final bool dos = angle > math.pi / 2;
        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.0012)
            ..rotateY(angle),
          child: dos
              ? Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()..rotateY(math.pi),
            child: _dos(),
          )
              : _recto(),
        );
      },
    );
  }

  Widget _cadre({required Widget child, List<Color>? couleurs}) {
    return AspectRatio(
      aspectRatio: 1.42,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: couleurs ?? const [RajaColors.vertFonce, RajaColors.vertRaja],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: RajaColors.orEtoiles, width: 2.5),
          boxShadow: const [
            BoxShadow(color: Color(0x66004225), blurRadius: 20, offset: Offset(0, 10)),
          ],
        ),
        child: child,
      ),
    );
  }

  // ───────────── RECTO ─────────────

  Widget _recto() {
    return _cadre(
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _MotifPainter())),
          // Numéro de maillot en filigrane
          Positioned(
            right: 8,
            bottom: -18,
            child: Text(
              widget.numeroMaillot.trim().isEmpty ? '' : widget.numeroMaillot,
              style: TextStyle(
                fontSize: 130,
                fontWeight: FontWeight.w900,
                height: 1,
                color: Colors.white.withValues(alpha: 0.07),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // En-tête : logo + titre + étoiles
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(2),
                      decoration: const BoxDecoration(shape: BoxShape.circle, color: RajaColors.orEtoiles),
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: 21,
                        child: Padding(
                          padding: const EdgeInsets.all(4),
                          child: Image.asset(
                            'assets/images/img_1.png',
                            errorBuilder: (_, _, _) => const Icon(Icons.shield, color: RajaColors.vertRaja),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('RAJA CLUB ATHLETIC',
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 14, letterSpacing: 1)),
                          Text('CARTE SUPPORTER OFFICIELLE',
                              style: TextStyle(color: RajaColors.orEtoiles, fontSize: 9.5, fontWeight: FontWeight.w700, letterSpacing: 0.8)),
                        ],
                      ),
                    ),
                    const Text('★★★', style: TextStyle(color: RajaColors.orEtoiles, fontSize: 16)),
                  ],
                ),
                const Spacer(),
                // Puce + numéro de maillot
                Row(
                  children: [
                    Container(
                      width: 42,
                      height: 30,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        gradient: const LinearGradient(
                          colors: [Color(0xFFF5D76E), RajaColors.orEtoiles, Color(0xFFB8860B)],
                        ),
                      ),
                      child: const Icon(Icons.memory, size: 20, color: Color(0x99000000)),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(color: RajaColors.orEtoiles, borderRadius: BorderRadius.circular(10)),
                      child: Text(
                        '#${widget.numeroMaillot}',
                        style: const TextStyle(color: RajaColors.vertFonce, fontWeight: FontWeight.w900, fontSize: 18),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  _numeroMembre,
                  style: const TextStyle(color: Colors.white, fontSize: 17, letterSpacing: 3, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 6),
                Text(
                  _nomComplet.isEmpty ? 'SUPPORTER' : _nomComplet.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.w900, letterSpacing: 0.5),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(child: _miniInfo('TRIBUNE', _ou(widget.tribune))),
                    Expanded(child: _miniInfo('IDOLE', _ou(widget.joueurFavori))),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _miniInfo(String label, String valeur) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white60, fontSize: 9, letterSpacing: 1.2)),
        Text(
          valeur,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }

  // ───────────── VERSO ─────────────

  Widget _dos() {
    return _cadre(
      couleurs: const [Color(0xFF0B1510), RajaColors.vertFonce],
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _MotifPainter())),
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 18),
              Container(height: 34, color: Colors.black),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 14, 18, 0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Code décoratif généré à partir des données
                    Container(
                      width: 78,
                      height: 78,
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(10)),
                      child: CustomPaint(painter: _CodePainter(_graine)),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text('Dima Raja 💚',
                              style: TextStyle(color: RajaColors.orEtoiles, fontSize: 18, fontWeight: FontWeight.w900)),
                          const SizedBox(height: 4),
                          Text(
                            'Le club du peuple • Depuis 1949\nCarte non transférable.',
                            style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 11, height: 1.4),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              // Bande signature + code-barres décoratif
              Container(
                margin: const EdgeInsets.fromLTRB(18, 0, 18, 14),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
                child: Row(
                  children: [
                    Expanded(
                      child: SizedBox(height: 26, child: CustomPaint(painter: _BarresPainter(_graine))),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      _initiales,
                      style: const TextStyle(
                        fontStyle: FontStyle.italic,
                        fontWeight: FontWeight.w900,
                        color: RajaColors.vertFonce,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ───────────── Fiche des données reçues ─────────────

  Widget _ficheDonnees() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 16, 18, 6),
            child: Row(
              children: [
                Container(
                  width: 4,
                  height: 18,
                  decoration: BoxDecoration(color: RajaColors.orEtoiles, borderRadius: BorderRadius.circular(2)),
                ),
                const SizedBox(width: 10),
                const Text('Données reçues du Fichier 1',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: RajaColors.vertFonce)),
              ],
            ),
          ),
          _ligne(Icons.person, 'Prénom', _ou(widget.prenom)),
          _ligne(Icons.badge, 'Nom', _ou(widget.nom)),
          _ligne(Icons.stadium, 'Tribune', _ou(widget.tribune)),
          _ligne(Icons.confirmation_number, 'N° de maillot', _ou(widget.numeroMaillot)),
          _ligne(Icons.star, 'Idole', _ou(widget.joueurFavori), dernier: true),
        ],
      ),
    );
  }

  Widget _ligne(IconData icone, String label, String valeur, {bool dernier = false}) {
    return Column(
      children: [
        ListTile(
          dense: true,
          leading: CircleAvatar(
            radius: 16,
            backgroundColor: RajaColors.vertRaja.withValues(alpha: 0.12),
            child: Icon(icone, size: 17, color: RajaColors.vertRaja),
          ),
          title: Text(label, style: TextStyle(color: Colors.grey.shade700, fontSize: 12)),
          subtitle: Text(valeur,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: RajaColors.vertFonce)),
        ),
        if (!dernier) Divider(height: 1, indent: 16, endIndent: 16, color: Colors.grey.shade200),
      ],
    );
  }
}

// ═════════════════════════ PEINTURES ═════════════════════════

/// Motif discret : rayures diagonales + grand cercle.
class _MotifPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = Colors.white.withValues(alpha: 0.045)
      ..strokeWidth = 14;
    for (double x = -size.height; x < size.width; x += 38) {
      canvas.drawLine(Offset(x, size.height), Offset(x + size.height, 0), p);
    }
    canvas.drawCircle(
      Offset(size.width * 0.88, size.height * 0.12),
      size.height * 0.45,
      Paint()
        ..color = RajaColors.orEtoiles.withValues(alpha: 0.08)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Générateur pseudo-aléatoire déterministe (même données → même motif).
class _Alea {
  int _s;
  _Alea(this._s);
  int suivant() {
    _s = (_s * 1103515245 + 12345) & 0x7fffffff;
    return _s;
  }
}

/// Code carré décoratif (pas un vrai QR code).
class _CodePainter extends CustomPainter {
  final int graine;
  _CodePainter(this.graine);

  @override
  void paint(Canvas canvas, Size size) {
    const int n = 17;
    final double c = size.width / n;
    final noir = Paint()..color = RajaColors.vertFonce;
    final alea = _Alea(graine);

    bool reserve(int x, int y) => (x < 6 && y < 6) || (x > n - 7 && y < 6) || (x < 6 && y > n - 7);

    for (int y = 0; y < n; y++) {
      for (int x = 0; x < n; x++) {
        if (!reserve(x, y) && alea.suivant() % 100 < 48) {
          canvas.drawRect(Rect.fromLTWH(x * c, y * c, c, c), noir);
        }
      }
    }
    // Trois repères aux coins
    for (final o in [const Offset(0, 0), Offset((n - 5) * c, 0), Offset(0, (n - 5) * c)]) {
      canvas.drawRect(Rect.fromLTWH(o.dx, o.dy, 5 * c, 5 * c), noir);
      canvas.drawRect(Rect.fromLTWH(o.dx + c, o.dy + c, 3 * c, 3 * c), Paint()..color = Colors.white);
      canvas.drawRect(Rect.fromLTWH(o.dx + 2 * c, o.dy + 2 * c, c, c), noir);
    }
  }

  @override
  bool shouldRepaint(covariant _CodePainter old) => old.graine != graine;
}

/// Code-barres décoratif.
class _BarresPainter extends CustomPainter {
  final int graine;
  _BarresPainter(this.graine);

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()..color = RajaColors.vertFonce;
    final alea = _Alea(graine + 99);
    double x = 0;
    while (x < size.width) {
      final double l = 1 + (alea.suivant() % 3);
      canvas.drawRect(Rect.fromLTWH(x, 0, l, size.height), p);
      x += l + 1 + (alea.suivant() % 3);
    }
  }

  @override
  bool shouldRepaint(covariant _BarresPainter old) => old.graine != graine;
}