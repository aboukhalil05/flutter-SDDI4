import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';
import '../main.dart';

class ExempleStateful extends StatefulWidget {
  const ExempleStateful({super.key});

  @override
  State<ExempleStateful> createState() => _ExempleStatefulState();
}

class _ExempleStatefulState extends State<ExempleStateful> {
  // ───────────── État (setState) ─────────────
  final List<String> _buteurs = [];
  int _butsAdversaire = 0;
  String _nomButeur = '';
  bool _estMatchDecisif = false;
  bool _modeSoirDerby = false;
  double _decibelsMagana = 75.0;
  bool _celebration = false;

  // ───────────── Contrôleur Audio (somos.mp3) ─────────────
  late VideoPlayerController _audioController;
  bool _audioPret = false;
  bool _enLecture = false;
  bool _erreurAudio = false;

  final TextEditingController _buteurController = TextEditingController();

  int get _butsRaja => _buteurs.length;

  // Conversion des décibels (30..120 dB) en volume audio (0.0..1.0)
  double get _volumeAudio => ((_decibelsMagana - 30) / 90).clamp(0.0, 1.0);

  @override
  void initState() {
    super.initState();
    _initialiserAudio();
  }

  void _initialiserAudio() {
    _audioController = VideoPlayerController.asset('assets/videos/somos.mp3')
      ..setLooping(true)
      ..initialize().then((_) {
        if (!mounted) return;
        _audioController.setVolume(_volumeAudio);
        _audioController.play();
        setState(() {
          _audioPret = true;
          _enLecture = true;
        });
      }).catchError((_) {
        if (mounted) {
          setState(() => _erreurAudio = true);
        }
      });
  }

  void _basculerLectureAudio() {
    if (!_audioPret) return;
    setState(() {
      if (_enLecture) {
        _audioController.pause();
        _enLecture = false;
      } else {
        _audioController.play();
        _enLecture = true;
      }
    });
  }

  // ───────────── Actions ─────────────
  void _ajouterBut() {
    HapticFeedback.mediumImpact();
    final nom = _buteurController.text.trim();
    setState(() {
      _nomButeur = nom.isEmpty ? 'Raja' : nom;
      _buteurs.add(_nomButeur);
      _buteurController.clear();
      _celebration = true;
    });
    Future.delayed(const Duration(milliseconds: 1800), () {
      if (mounted) setState(() => _celebration = false);
    });
  }

  void _reinitialiserMatch() {
    setState(() {
      _buteurs.clear();
      _butsAdversaire = 0;
      _nomButeur = '';
      _buteurController.clear();
      _estMatchDecisif = false;
      _modeSoirDerby = false;
      _decibelsMagana = 75.0;
      _celebration = false;
    });
    if (_audioPret) {
      _audioController.setVolume(_volumeAudio);
    }
  }

  @override
  void dispose() {
    _audioController.dispose();
    _buteurController.dispose();
    super.dispose();
  }

  // ───────────── Palette dynamique (mode Soir de Derby) ─────────────
  Color get _fond => _modeSoirDerby ? const Color(0xFF0B1510) : const Color(0xFFF4F7F5);
  Color get _carte => _modeSoirDerby ? const Color(0xFF16261D) : Colors.white;
  Color get _texte => _modeSoirDerby ? Colors.white : RajaColors.vertFonce;
  Color get _texteSec => _modeSoirDerby ? Colors.white70 : Colors.grey.shade700;
  Color get _accent => _modeSoirDerby ? RajaColors.orEtoiles : RajaColors.vertRaja;

  String get _niveauAmbiance {
    final d = _decibelsMagana;
    if (d <= 30) return 'Son coupé (Muet)';
    if (d < 50) return 'Tribunes calmes';
    if (d < 70) return 'Ça commence à chauffer';
    if (d < 90) return 'Ambiance Magana';
    if (d < 105) return 'Stade en fusion';
    return 'VOLCAN MAGANA 🔥';
  }

  @override
  Widget build(BuildContext context) {
    final Color couleurActive = _modeSoirDerby ? RajaColors.vertFonce : RajaColors.vertRaja;

    return Scaffold(
      backgroundColor: _fond,
      appBar: AppBar(
        title: const Text('Jour de Match (StatefulWidget)'),
        backgroundColor: couleurActive,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            tooltip: _enLecture ? 'Couper le chant' : 'Lancer le chant',
            icon: Icon(_enLecture ? Icons.volume_up : Icons.volume_off),
            onPressed: _basculerLectureAudio,
          ),
          IconButton(
            tooltip: 'Nouveau match',
            icon: const Icon(Icons.refresh),
            onPressed: _confirmerReset,
          ),
        ],
      ),
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 450),
        color: _fond,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _tableauAffichage(couleurActive),
              const SizedBox(height: 16),
              _carteButeurs(),
              const SizedBox(height: 16),
              _champButeur(),
              const SizedBox(height: 12),
              _carteAmbiance(couleurActive),
              const SizedBox(height: 12),
              _carteOptions(),
              const SizedBox(height: 8),
              TextButton.icon(
                icon: Icon(Icons.refresh, color: _accent),
                label: Text('Nouveau match (AlertDialog)', style: TextStyle(color: _accent)),
                onPressed: _confirmerReset,
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _ajouterBut,
        backgroundColor: _modeSoirDerby ? RajaColors.orEtoiles : couleurActive,
        foregroundColor: _modeSoirDerby ? RajaColors.vertFonce : Colors.white,
        icon: const Icon(Icons.sports_soccer),
        label: const Text('But Raja !', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }

  // ───────────── Tableau d'affichage ─────────────
  Widget _tableauAffichage(Color couleurActive) {
    final String resultat = _butsRaja > _butsAdversaire
        ? 'VICTOIRE'
        : (_butsRaja == _butsAdversaire ? 'MATCH NUL' : 'DÉFAITE');
    final Color couleurResultat = _butsRaja > _butsAdversaire
        ? RajaColors.orEtoiles
        : (_butsRaja == _butsAdversaire ? Colors.white70 : Colors.red.shade200);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [couleurActive, _modeSoirDerby ? const Color(0xFF0B3D24) : RajaColors.vertRaja],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: RajaColors.orEtoiles, width: _estMatchDecisif ? 3 : 1.5),
        boxShadow: [
          BoxShadow(
            color: _estMatchDecisif ? RajaColors.orEtoiles.withValues(alpha: 0.55) : Colors.black26,
            blurRadius: _estMatchDecisif ? 22 : 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          // Badge compétition
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: _estMatchDecisif ? RajaColors.orEtoiles : Colors.white.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _estMatchDecisif ? Icons.emoji_events : Icons.sports,
                  size: 14,
                  color: _estMatchDecisif ? RajaColors.vertFonce : Colors.white,
                ),
                const SizedBox(width: 6),
                Text(
                  _estMatchDecisif ? 'FINALE • MATCH DÉCISIF' : 'CHAMPIONNAT',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.1,
                    color: _estMatchDecisif ? RajaColors.vertFonce : Colors.white,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              // Équipe Raja
              Expanded(
                child: Column(
                  children: [
                    AnimatedScale(
                      scale: _celebration ? 1.18 : 1.0,
                      duration: const Duration(milliseconds: 500),
                      curve: Curves.elasticOut,
                      child: _logoRaja(),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'RAJA',
                      style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, letterSpacing: 1.5),
                    ),
                  ],
                ),
              ),
              // Score
              Row(
                children: [
                  _chiffre(_butsRaja),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text('–', style: TextStyle(fontSize: 36, color: RajaColors.orEtoiles)),
                  ),
                  _chiffre(_butsAdversaire),
                ],
              ),
              // Adversaire
              Expanded(
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.white.withValues(alpha: 0.15),
                      child: const Icon(Icons.shield_outlined, color: Colors.white, size: 30),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'ADVERSAIRE',
                      style: TextStyle(
                        color: Colors.white70,
                        fontWeight: FontWeight.w700,
                        fontSize: 11,
                        letterSpacing: 1,
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _miniBouton(Icons.remove, () {
                          if (_butsAdversaire > 0) setState(() => _butsAdversaire--);
                        }),
                        const SizedBox(width: 6),
                        _miniBouton(Icons.add, () => setState(() => _butsAdversaire++)),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // Bandeau célébration
          SizedBox(
            height: 30,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: _celebration
                  ? Text(
                '⚽ BUUUT ! ${_nomButeur.toUpperCase()} ⚽',
                key: const ValueKey('but'),
                style: const TextStyle(
                  color: RajaColors.orEtoiles,
                  fontWeight: FontWeight.w900,
                  fontSize: 18,
                  letterSpacing: 1.2,
                ),
              )
                  : Container(
                key: const ValueKey('resultat'),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
                decoration: BoxDecoration(
                  border: Border.all(color: couleurResultat),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  resultat,
                  style: TextStyle(
                    color: couleurResultat,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _logoRaja() {
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: const BoxDecoration(shape: BoxShape.circle, color: RajaColors.orEtoiles),
      child: CircleAvatar(
        radius: 32,
        backgroundColor: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: Image.asset(
            'assets/images/img_1.png',
            errorBuilder: (_, __, ___) => const Icon(Icons.shield, color: RajaColors.vertRaja, size: 36),
          ),
        ),
      ),
    );
  }

  Widget _chiffre(int n) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 350),
      transitionBuilder: (child, anim) => ScaleTransition(
        scale: anim,
        child: FadeTransition(opacity: anim, child: child),
      ),
      child: Text(
        '$n',
        key: ValueKey(n),
        style: const TextStyle(fontSize: 56, fontWeight: FontWeight.w900, color: Colors.white, height: 1),
      ),
    );
  }

  Widget _miniBouton(IconData icone, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      customBorder: const CircleBorder(),
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withValues(alpha: 0.18),
        ),
        child: Icon(icone, size: 16, color: Colors.white),
      ),
    );
  }

  // ───────────── Liste des buteurs ─────────────
  Widget _carteButeurs() {
    return _carteBase(
      titre: 'Buteurs du match',
      icone: Icons.sports_soccer,
      child: _buteurs.isEmpty
          ? Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Text('Aucun but pour l\'instant… Allez Raja ! 💚', style: TextStyle(color: _texteSec)),
      )
          : Wrap(
        spacing: 8,
        runSpacing: 4,
        children: [
          for (int i = 0; i < _buteurs.length; i++)
            Chip(
              avatar: CircleAvatar(
                backgroundColor: RajaColors.orEtoiles,
                child: Text(
                  '${i + 1}',
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: RajaColors.vertFonce,
                  ),
                ),
              ),
              label: Text(_buteurs[i], style: TextStyle(color: _texte, fontWeight: FontWeight.w600)),
              backgroundColor: _modeSoirDerby ? const Color(0xFF1F3629) : const Color(0xFFE8F3EC),
              side: BorderSide.none,
              deleteIcon: Icon(Icons.close, size: 16, color: _texteSec),
              onDeleted: () => setState(() => _buteurs.removeAt(i)),
            ),
        ],
      ),
    );
  }

  // ───────────── Champ buteur ─────────────
  Widget _champButeur() {
    return TextField(
      controller: _buteurController,
      maxLength: 20,
      style: TextStyle(color: _texte),
      textInputAction: TextInputAction.done,
      onSubmitted: (_) => _ajouterBut(),
      decoration: InputDecoration(
        hintText: 'Ex: Rahimi, Benhalib, Metouali...',
        hintStyle: TextStyle(color: _texteSec.withValues(alpha: 0.7)),
        labelText: 'Nom du buteur Rajaoui',
        labelStyle: TextStyle(color: _texteSec),
        counterStyle: TextStyle(color: _texteSec),
        filled: true,
        fillColor: _carte,
        prefixIcon: Icon(Icons.edit, color: _accent),
        suffixIcon: IconButton(
          tooltip: 'Valider le but',
          icon: Icon(Icons.add_circle, color: _accent),
          onPressed: _ajouterBut,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: _modeSoirDerby ? Colors.white24 : Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: _accent, width: 2),
        ),
      ),
    );
  }

  // ───────────── Ambiance Magana + Contrôle du son (somos.mp3) ─────────────
  Widget _carteAmbiance(Color couleurActive) {
    final double niveau = _volumeAudio;
    final int pourcentageSon = (_volumeAudio * 100).round();
    const motif = [0.4, 0.7, 0.5, 0.9, 0.6, 1.0, 0.7, 0.85, 0.5, 0.75, 0.45, 0.65];

    return _carteBase(
      titre: 'Ambiance Curva Sud Magana',
      icone: Icons.campaign,
      action: InkWell(
        onTap: _basculerLectureAudio,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
          decoration: BoxDecoration(
            color: _modeSoirDerby ? const Color(0xFF1F3629) : const Color(0xFFE8F3EC),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                _enLecture ? Icons.pause_circle_filled : Icons.play_circle_filled,
                size: 18,
                color: _accent,
              ),
              const SizedBox(width: 5),
              Text(
                _erreurAudio
                    ? 'MP3 introuvable'
                    : (_enLecture ? 'Somos • $pourcentageSon%' : 'En pause'),
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: _accent),
              ),
            ],
          ),
        ),
      ),
      child: Column(
        children: [
          Text(
            '${_decibelsMagana.round()} dB',
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.w900, color: _accent),
          ),
          Text(
            '$_niveauAmbiance (Volume : $pourcentageSon%)',
            style: TextStyle(color: _texteSec, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 12),
          // Égaliseur animé réagissant au volume et à l'état Play/Pause
          SizedBox(
            height: 70,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (final m in motif)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOut,
                    width: 12,
                    height: _enLecture ? (8 + 62 * niveau * m) : 8,
                    decoration: BoxDecoration(
                      color: niveau > 0.75 ? RajaColors.orEtoiles : _accent,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
              ],
            ),
          ),
          Slider(
            value: _decibelsMagana,
            min: 30,
            max: 120,
            divisions: 9,
            activeColor: _accent,
            label: '${_decibelsMagana.round()} dB ($pourcentageSon%)',
            onChanged: (val) {
              setState(() => _decibelsMagana = val);
              if (_audioPret) {
                _audioController.setVolume(_volumeAudio);
              }
            },
          ),
        ],
      ),
    );
  }

  // ───────────── Options : Checkbox & Switch ─────────────
  Widget _carteOptions() {
    return _carteBase(
      titre: 'Options du match',
      icone: Icons.tune,
      child: Column(
        children: [
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            value: _estMatchDecisif,
            activeColor: RajaColors.vertRaja,
            checkColor: Colors.white,
            title: Text('Finale / Match décisif', style: TextStyle(color: _texte, fontWeight: FontWeight.w600)),
            subtitle: Text(
              _estMatchDecisif ? 'Le tableau passe en mode finale ✨' : 'Match de championnat standard',
              style: TextStyle(color: _texteSec, fontSize: 12),
            ),
            secondary: const Icon(Icons.emoji_events, color: RajaColors.orEtoiles),
            onChanged: (v) => setState(() => _estMatchDecisif = v ?? false),
          ),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: _modeSoirDerby,
            activeTrackColor: RajaColors.orEtoiles,
            activeThumbColor: RajaColors.vertFonce,
            title: Text('Ambiance Soir de Derby', style: TextStyle(color: _texte, fontWeight: FontWeight.w600)),
            subtitle: Text(
              _modeSoirDerby ? 'Mode nuit activé 🌙' : 'Activer le thème sombre des grandes soirées',
              style: TextStyle(color: _texteSec, fontSize: 12),
            ),
            secondary: Icon(Icons.nightlight_round, color: _accent),
            onChanged: (v) => setState(() => _modeSoirDerby = v),
          ),
        ],
      ),
    );
  }

  // ───────────── Carte réutilisable ─────────────
  Widget _carteBase({
    required String titre,
    required IconData icone,
    required Widget child,
    Widget? action,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _carte,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _modeSoirDerby ? Colors.white12 : Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 4,
                height: 18,
                decoration: BoxDecoration(color: RajaColors.orEtoiles, borderRadius: BorderRadius.circular(2)),
              ),
              const SizedBox(width: 10),
              Icon(icone, size: 20, color: _accent),
              const SizedBox(width: 8),
              Expanded(
                child: Text(titre, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: _texte)),
              ),
              if (action != null) action,
            ],
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }

  // ───────────── AlertDialog de remise à zéro ─────────────
  void _confirmerReset() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        icon: const Icon(Icons.refresh, size: 36, color: RajaColors.vertRaja),
        title: const Text('Remise à zéro'),
        content: const Text('Réinitialiser le score du Raja CA et tous les réglages ?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Annuler')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: RajaColors.vertRaja),
            onPressed: () {
              _reinitialiserMatch();
              Navigator.pop(ctx);
            },
            child: const Text('Confirmer'),
          ),
        ],
      ),
    );
  }
}