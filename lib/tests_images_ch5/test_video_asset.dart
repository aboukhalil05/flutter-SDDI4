import 'dart:async';
import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../main.dart';

/// Un moment fort de la saison (POO — Ch. 4)
class Moment {
  final String date;
  final String titre;
  final String detail;
  final IconData icone;
  const Moment({
    required this.date,
    required this.titre,
    required this.detail,
    required this.icone,
  });
}

/// Saison 2023-24 : « Les Invincibles » — lecteur vidéo façon salle de cinéma.
class TestVideoAsset extends StatefulWidget {
  const TestVideoAsset({super.key});

  @override
  State<TestVideoAsset> createState() => _TestVideoAssetState();
}

class _TestVideoAssetState extends State<TestVideoAsset> {
  static const String _cheminVideo = 'assets/videos/2024.mp4';

  // Palette « cinéma »
  static const Color _fond = Color(0xFF08130D);
  static const Color _surface = Color(0xFF12241A);

  VideoPlayerController? _controller;
  bool _isInitialized = false;
  bool _erreur = false;
  bool _controles = true;
  double _vitesse = 1.0;
  bool _muet = false;
  Timer? _minuteur;

  static const List<Moment> _moments = [
    Moment(
      date: 'SAISON 2023-24',
      titre: 'Deux derbies, deux victoires',
      detail: 'Le Raja s\'impose face au Wydad à l\'aller comme au retour.',
      icone: Icons.local_fire_department,
    ),
    Moment(
      date: '14 JUIN 2024',
      titre: 'Sacre à Oujda',
      detail: 'Victoire 3-0 contre le MCO lors de la 30e journée : 13e titre de champion du Maroc.',
      icone: Icons.emoji_events,
    ),
    Moment(
      date: 'EXPLOIT HISTORIQUE',
      titre: 'Premier champion invaincu',
      detail: '30 matchs sans défaite, une première dans l\'histoire de la Botola.',
      icone: Icons.verified,
    ),
    Moment(
      date: '25 JUIN 2024',
      titre: 'Demi-finale à Agadir',
      detail: 'Le Raja renverse le MCO et rejoint l\'AS FAR en finale de la Coupe du Trône.',
      icone: Icons.flash_on,
    ),
    Moment(
      date: '1er JUILLET 2024',
      titre: 'Finale : Raja 2-1 AS FAR',
      detail: 'Neuvième Coupe du Trône, le doublé Botola + Coupe du Trône est réalisé.',
      icone: Icons.workspace_premium,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _charger();
  }

  // Chargement de assets/videos/2024.mp4 (aussi utilisé par « Réessayer »)
  void _charger() {
    _controller?.dispose();
    final c = VideoPlayerController.asset(_cheminVideo);
    setState(() {
      _controller = c;
      _isInitialized = false;
      _erreur = false;
    });
    c.initialize().then((_) {
      if (!mounted) return;
      c.setLooping(true);
      setState(() => _isInitialized = true);
    }).catchError((error) {
      debugPrint('Erreur de chargement de la vidéo : $error');
      if (mounted) setState(() => _erreur = true);
    });
  }

  @override
  void dispose() {
    _minuteur?.cancel();
    _controller?.dispose();
    super.dispose();
  }

  // ───────────── Actions du lecteur ─────────────

  void _lectureOuPause() {
    final c = _controller!;
    if (c.value.isPlaying) {
      c.pause();
      _minuteur?.cancel();
      setState(() => _controles = true);
    } else {
      c.play();
      _afficherTemporairement();
    }
  }

  void _afficherTemporairement() {
    setState(() => _controles = true);
    _minuteur?.cancel();
    _minuteur = Timer(const Duration(seconds: 3), () {
      if (mounted && (_controller?.value.isPlaying ?? false)) {
        setState(() => _controles = false);
      }
    });
  }

  void _basculerControles() {
    if (_controles && (_controller?.value.isPlaying ?? false)) {
      setState(() => _controles = false);
    } else {
      _afficherTemporairement();
    }
  }

  void _sauter(int secondes) {
    final v = _controller!.value;
    var cible = v.position + Duration(seconds: secondes);
    if (cible < Duration.zero) cible = Duration.zero;
    if (cible > v.duration) cible = v.duration;
    _controller!.seekTo(cible);
    _afficherTemporairement();
  }

  String _temps(Duration d) {
    final s = d.inSeconds.remainder(60).toString().padLeft(2, '0');
    return '${d.inMinutes}:$s';
  }

  // ═════════════════════════ BUILD ═════════════════════════

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _fond,
      appBar: AppBar(
        title: const Text('Vidéo du Raja CA'),
        foregroundColor: Colors.white,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [RajaColors.vertFonce, RajaColors.vertRaja]),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 20, 16, 100),
        children: [
          _entete(),
          const SizedBox(height: 18),
          _zoneVideo(),
          const SizedBox(height: 18),
          const _Apparition(
            delai: 0,
            child: Wrap(
              alignment: WrapAlignment.center,
              spacing: 8,
              runSpacing: 8,
              children: [
                _Badge(Icons.emoji_events, '13e Botola'),
                _Badge(Icons.verified, '30 matchs sans défaite'),
                _Badge(Icons.workspace_premium, 'Doublé historique'),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const _Apparition(
            delai: 150,
            child: Row(
              children: [
                Expanded(child: _StatSombre(valeur: 21, label: 'Victoires')),
                SizedBox(width: 8),
                Expanded(child: _StatSombre(valeur: 9, label: 'Nuls')),
                SizedBox(width: 8),
                Expanded(child: _StatSombre(valeur: 0, label: 'Défaite', or: true)),
                SizedBox(width: 8),
                Expanded(child: _StatSombre(valeur: 72, label: 'Points')),
              ],
            ),
          ),
          const SizedBox(height: 28),
          const _TitreSection('Moments historiques'),
          for (int i = 0; i < _moments.length; i++)
            _Apparition(
              delai: 250 + i * 120,
              child: _CarteMoment(moment: _moments[i], dernier: i == _moments.length - 1),
            ),
          const SizedBox(height: 18),
          const _TitreSection('Les hommes de la saison'),
          const _Apparition(
            delai: 600,
            child: Column(
              children: [
                _CarteHomme(Icons.sports, 'Josef Zinnbauer', 'Entraîneur de l\'équipe invaincue'),
                _CarteHomme(Icons.sports_soccer, 'Yousri Bouzok', 'Meilleur buteur et passeur du championnat'),
                _CarteHomme(Icons.back_hand, 'Anas Zniti', 'Gardien du Raja'),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Center(
            child: Text(
              'Dima Raja 💚 • Les Invincibles',
              style: TextStyle(color: RajaColors.orEtoiles, fontWeight: FontWeight.w700, letterSpacing: 1),
            ),
          ),
        ],
      ),
      floatingActionButton: _isInitialized
          ? ValueListenableBuilder<VideoPlayerValue>(
        valueListenable: _controller!,
        builder: (context, v, _) => FloatingActionButton(
          backgroundColor: RajaColors.orEtoiles,
          foregroundColor: RajaColors.vertFonce,
          onPressed: _lectureOuPause,
          child: Icon(v.isPlaying ? Icons.pause : Icons.play_arrow, size: 32),
        ),
      )
          : null,
    );
  }

  // ───────────── En-tête ─────────────

  Widget _entete() {
    return Column(
      children: [
        const Icon(Icons.star, color: RajaColors.orEtoiles, size: 30),
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.star, color: RajaColors.orEtoiles, size: 18),
            SizedBox(width: 4),
            Icon(Icons.star, color: RajaColors.orEtoiles, size: 18),
            SizedBox(width: 4),
            Icon(Icons.star, color: RajaColors.orEtoiles, size: 18),
          ],
        ),
        const SizedBox(height: 10),
        const Text(
          'SAISON 2023-24',
          style: TextStyle(color: Colors.white70, letterSpacing: 4, fontSize: 12, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 4),
        ShaderMask(
          shaderCallback: (r) => const LinearGradient(
            colors: [RajaColors.orEtoiles, Color(0xFFFFF1B8), RajaColors.orEtoiles],
          ).createShader(r),
          child: const Text(
            'LES INVINCIBLES',
            style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 2),
          ),
        ),
        const SizedBox(height: 4),
        const Text(
          'Botola + Coupe du Trône : le doublé du Raja',
          style: TextStyle(color: Colors.white70),
        ),
      ],
    );
  }

  // ───────────── Zone vidéo (3 états : erreur / chargement / lecteur) ─────────────

  Widget _zoneVideo() {
    Widget contenu;
    if (_erreur) {
      contenu = _etatErreur();
    } else if (!_isInitialized) {
      contenu = _etatChargement();
    } else {
      contenu = _lecteur();
    }

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: const LinearGradient(
          colors: [RajaColors.orEtoiles, RajaColors.vertRaja, RajaColors.orEtoiles],
        ),
        boxShadow: [
          BoxShadow(color: RajaColors.vertRaja.withValues(alpha: 0.45), blurRadius: 26, spreadRadius: 1),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(23),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          child: KeyedSubtree(key: ValueKey('$_erreur-$_isInitialized'), child: contenu),
        ),
      ),
    );
  }

  Widget _etatChargement() {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: Container(
        color: Colors.black,
        alignment: Alignment.center,
        child: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(color: RajaColors.orEtoiles),
            SizedBox(height: 14),
            Text('Chargement des Invincibles…', style: TextStyle(color: Colors.white70)),
          ],
        ),
      ),
    );
  }

  Widget _etatErreur() {
    return Container(
      color: _surface,
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          const Icon(Icons.video_file, size: 64, color: RajaColors.orEtoiles),
          const SizedBox(height: 12),
          const Text(
            'Vidéo non trouvée',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 8),
          const Text(
            'Place ton fichier MP4 dans :\n\nassets/videos/2024.mp4\n\net déclare le dossier assets/videos/ dans pubspec.yaml.',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70, height: 1.4),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: RajaColors.orEtoiles,
              foregroundColor: RajaColors.vertFonce,
            ),
            icon: const Icon(Icons.refresh),
            label: const Text('Réessayer'),
            onPressed: _charger,
          ),
        ],
      ),
    );
  }

  // ───────────── Lecteur avec contrôles personnalisés ─────────────

  Widget _lecteur() {
    final c = _controller!;
    return ValueListenableBuilder<VideoPlayerValue>(
      valueListenable: c,
      builder: (context, v, _) {
        final bool visible = _controles || !v.isPlaying;
        return AspectRatio(
          aspectRatio: v.aspectRatio,
          child: GestureDetector(
            onTap: _basculerControles,
            child: Stack(
              fit: StackFit.expand,
              children: [
                VideoPlayer(c),
                IgnorePointer(
                  ignoring: !visible,
                  child: AnimatedOpacity(
                    opacity: visible ? 1 : 0,
                    duration: const Duration(milliseconds: 250),
                    child: _surcouche(v),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _surcouche(VideoPlayerValue v) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xAA000000), Colors.transparent, Color(0xCC000000)],
          stops: [0, 0.45, 1],
        ),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: RajaColors.vertRaja.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.star, size: 14, color: RajaColors.orEtoiles),
                    SizedBox(width: 6),
                    Text('RAJA CA • 2023-24',
                        style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1)),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  iconSize: 38,
                  color: Colors.white,
                  tooltip: 'Reculer de 10 s',
                  icon: const Icon(Icons.replay_10),
                  onPressed: () => _sauter(-10),
                ),
                const SizedBox(width: 12),
                InkWell(
                  onTap: _lectureOuPause,
                  customBorder: const CircleBorder(),
                  child: Container(
                    width: 64,
                    height: 64,
                    decoration: const BoxDecoration(shape: BoxShape.circle, color: RajaColors.orEtoiles),
                    child: Icon(
                      v.isPlaying ? Icons.pause : Icons.play_arrow,
                      size: 40,
                      color: RajaColors.vertFonce,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                IconButton(
                  iconSize: 38,
                  color: Colors.white,
                  tooltip: 'Avancer de 10 s',
                  icon: const Icon(Icons.forward_10),
                  onPressed: () => _sauter(10),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
            child: Column(
              children: [
                VideoProgressIndicator(
                  _controller!,
                  allowScrubbing: true,
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  colors: const VideoProgressColors(
                    playedColor: RajaColors.orEtoiles,
                    bufferedColor: Colors.white38,
                    backgroundColor: Colors.white24,
                  ),
                ),
                Row(
                  children: [
                    Text(
                      '${_temps(v.position)} / ${_temps(v.duration)}',
                      style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                    const Spacer(),
                    PopupMenuButton<double>(
                      tooltip: 'Vitesse',
                      initialValue: _vitesse,
                      onSelected: (s) {
                        _controller!.setPlaybackSpeed(s);
                        setState(() => _vitesse = s);
                      },
                      itemBuilder: (ctx) => const [
                        PopupMenuItem(value: 0.5, child: Text('0.5x')),
                        PopupMenuItem(value: 1.0, child: Text('1x (normal)')),
                        PopupMenuItem(value: 1.5, child: Text('1.5x')),
                        PopupMenuItem(value: 2.0, child: Text('2x')),
                      ],
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.white70),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${_vitesse.toString().replaceAll('.0', '')}x',
                          style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    IconButton(
                      color: Colors.white,
                      tooltip: _muet ? 'Activer le son' : 'Couper le son',
                      icon: Icon(_muet ? Icons.volume_off : Icons.volume_up),
                      onPressed: () {
                        setState(() => _muet = !_muet);
                        _controller!.setVolume(_muet ? 0 : 1);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ═════════════════════════ COMPOSANTS ═════════════════════════

class _Apparition extends StatelessWidget {
  final int delai;
  final Widget child;
  const _Apparition({required this.delai, required this.child});

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: Duration(milliseconds: 500 + delai),
      curve: Curves.easeOutCubic,
      builder: (context, t, c) => Opacity(
        opacity: t,
        child: Transform.translate(offset: Offset(0, 26 * (1 - t)), child: c),
      ),
      child: child,
    );
  }
}

class _Badge extends StatelessWidget {
  final IconData icone;
  final String texte;
  const _Badge(this.icone, this.texte);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: RajaColors.orEtoiles),
        color: RajaColors.orEtoiles.withValues(alpha: 0.1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icone, size: 16, color: RajaColors.orEtoiles),
          const SizedBox(width: 6),
          Text(texte, style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _StatSombre extends StatelessWidget {
  final int valeur;
  final String label;
  final bool or;
  const _StatSombre({required this.valeur, required this.label, this.or = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF12241A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: or ? RajaColors.orEtoiles : Colors.white12, width: or ? 1.8 : 1),
      ),
      child: Column(
        children: [
          TweenAnimationBuilder<int>(
            tween: IntTween(begin: 0, end: valeur),
            duration: const Duration(milliseconds: 1500),
            curve: Curves.easeOutCubic,
            builder: (context, v, _) => Text(
              '$v',
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.w900,
                color: or ? RajaColors.orEtoiles : Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
        ],
      ),
    );
  }
}

class _TitreSection extends StatelessWidget {
  final String texte;
  const _TitreSection(this.texte);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 20,
            decoration: BoxDecoration(color: RajaColors.orEtoiles, borderRadius: BorderRadius.circular(2)),
          ),
          const SizedBox(width: 10),
          Text(
            texte.toUpperCase(),
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, letterSpacing: 1.4, fontSize: 14),
          ),
        ],
      ),
    );
  }
}

class _CarteMoment extends StatelessWidget {
  final Moment moment;
  final bool dernier;
  const _CarteMoment({required this.moment, required this.dernier});

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 40,
            child: Column(
              children: [
                CircleAvatar(
                  radius: 17,
                  backgroundColor: RajaColors.vertRaja,
                  child: Icon(moment.icone, size: 18, color: RajaColors.orEtoiles),
                ),
                if (!dernier)
                  Expanded(child: Container(width: 2, color: RajaColors.vertRaja.withValues(alpha: 0.5))),
              ],
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 14),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF12241A),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    moment.date,
                    style: const TextStyle(
                      color: RajaColors.orEtoiles,
                      fontWeight: FontWeight.w800,
                      fontSize: 11,
                      letterSpacing: 1.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(moment.titre,
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(moment.detail, style: const TextStyle(color: Colors.white70, height: 1.4, fontSize: 13)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CarteHomme extends StatelessWidget {
  final IconData icone;
  final String nom, role;
  const _CarteHomme(this.icone, this.nom, this.role);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF12241A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white10),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: RajaColors.orEtoiles,
          child: Icon(icone, color: RajaColors.vertFonce),
        ),
        title: Text(nom, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        subtitle: Text(role, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ),
    );
  }
}