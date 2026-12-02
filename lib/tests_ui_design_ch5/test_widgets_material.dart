import 'package:flutter/material.dart';
import '../main.dart';

/// Catalogue Material — « Raja Locker Room »
/// 4 onglets : Équipe • Match • Fan Zone • Dialogs
/// Widgets : SegmentedButton, ChoiceChip, FilterChip, RangeSlider, CustomPaint,
/// AnimatedAlign, Dropdown/Radio, ExpansionTile, Stepper, Slider, Progress,
/// Autocomplete, ToggleButtons, Badge, PopupMenu, Dismissible, AlertDialog,
/// SimpleDialog, BottomSheet, SnackBar, MaterialBanner, DateRangePicker…
class TestWidgetsMaterial extends StatefulWidget {
  const TestWidgetsMaterial({super.key});

  @override
  State<TestWidgetsMaterial> createState() => _TestWidgetsMaterialState();
}

class _TestWidgetsMaterialState extends State<TestWidgetsMaterial> {
  // ───────────── État : onglet Équipe ─────────────
  String _formation = '4-3-3';
  String _poste = 'Attaquant';
  final Set<String> _qualites = {'Leadership'};
  RangeValues _age = const RangeValues(20, 32);

  // ───────────── État : onglet Match ─────────────
  String _competition = 'Botola Pro Inwi';
  DateTime _dateMatch = DateTime.now();
  TimeOfDay _heureMatch = const TimeOfDay(hour: 21, minute: 0);
  bool _notifications = true;
  String _tribune = 'Curva Sud Magana';
  int _billets = 2;
  double _ambiance = 8;
  int _etape = 0;

  // ───────────── État : onglet Fan Zone ─────────────
  String? _joueurFavori;
  int _humeur = 0;
  int _notifs = 3;
  double _tifo = 0;
  String _maillot = 'Domicile — vert';
  final List<String> _matchs = [
    'Derby Raja – Wydad',
    'Botola Pro Inwi',
    'Ligue des Champions CAF',
  ];

  // ───────────── État : onglet Dialogs ─────────────
  String _capitaine = 'Non choisi';
  DateTimeRange? _saison;
  int _bottomIndex = 0;

  late ScaffoldMessengerState _messenger;

  // ───────────── Données statiques ─────────────
  static const Map<String, IconData> _competitions = {
    'Botola Pro Inwi': Icons.sports_soccer,
    'Coupe du Trône': Icons.workspace_premium,
    'Ligue des Champions CAF': Icons.public,
  };

  static const Map<String, IconData> _postes = {
    'Gardien': Icons.back_hand,
    'Défenseur': Icons.shield,
    'Milieu': Icons.swap_calls,
    'Attaquant': Icons.bolt,
  };

  static const List<String> _listeQualites = [
    'Leadership', 'Vision', 'Courage', 'Sang-froid', 'Frappe',
  ];

  static const List<String> _tribunes = [
    'Curva Sud Magana', 'Tribune latérale', 'Tribune VIP',
  ];

  static const List<String> _joueurs = [
    'Abdelmajid Dolmy', 'Said Ghandi', 'Salaheddine Bassir',
    'Abdelilah Hafidi', 'Mohsine Moutouali', 'Mouhcine Iajour',
    'Zakaria Zerouali', 'Mohamed Oulhaj', 'Yousri Bouzok',
  ];

  // Positions (x, y) sur le terrain : y = -1 attaque, y = +1 gardien
  static const Map<String, List<Alignment>> _formations = {
    '4-3-3': [
      Alignment(0, 0.88),
      Alignment(-0.75, 0.55), Alignment(-0.25, 0.62), Alignment(0.25, 0.62), Alignment(0.75, 0.55),
      Alignment(-0.5, 0.1), Alignment(0, 0.2), Alignment(0.5, 0.1),
      Alignment(-0.6, -0.6), Alignment(0, -0.75), Alignment(0.6, -0.6),
    ],
    '4-4-2': [
      Alignment(0, 0.88),
      Alignment(-0.75, 0.55), Alignment(-0.25, 0.62), Alignment(0.25, 0.62), Alignment(0.75, 0.55),
      Alignment(-0.8, 0.05), Alignment(-0.27, 0.15), Alignment(0.27, 0.15), Alignment(0.8, 0.05),
      Alignment(-0.35, -0.65), Alignment(0.35, -0.65),
    ],
    '3-5-2': [
      Alignment(0, 0.88),
      Alignment(-0.5, 0.58), Alignment(0, 0.66), Alignment(0.5, 0.58),
      Alignment(-0.85, 0.1), Alignment(-0.42, 0.22), Alignment(0, 0.1), Alignment(0.42, 0.22), Alignment(0.85, 0.1),
      Alignment(-0.35, -0.65), Alignment(0.35, -0.65),
    ],
  };

  static const Color _fond = Color(0xFFF4F7F5);

  String _d2(int n) => n.toString().padLeft(2, '0');
  String _fmt(DateTime d) => '${_d2(d.day)}/${_d2(d.month)}/${d.year}';
  String get _dateTexte => _fmt(_dateMatch);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _messenger = ScaffoldMessenger.of(context);
  }

  @override
  void dispose() {
    _messenger.clearMaterialBanners();
    super.dispose();
  }

  // ═════════════════════════ BUILD ═════════════════════════

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: _fond,
        appBar: AppBar(
          foregroundColor: Colors.white,
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(2),
                decoration: const BoxDecoration(shape: BoxShape.circle, color: RajaColors.orEtoiles),
                child: CircleAvatar(
                  radius: 14,
                  backgroundColor: Colors.white,
                  child: Padding(
                    padding: const EdgeInsets.all(3),
                    child: Image.asset(
                      'assets/images/img_1.png',
                      errorBuilder: (_, _, _) => const Icon(Icons.shield, size: 16, color: RajaColors.vertRaja),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              const Text('Raja Locker Room'),
            ],
          ),
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [RajaColors.vertFonce, RajaColors.vertRaja]),
            ),
          ),
          bottom: const TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            indicatorColor: RajaColors.orEtoiles,
            indicatorWeight: 4,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.groups), text: 'Équipe'),
              Tab(icon: Icon(Icons.event), text: 'Match'),
              Tab(icon: Icon(Icons.celebration), text: 'Fan Zone'),
              Tab(icon: Icon(Icons.widgets), text: 'Dialogs'),
            ],
          ),
        ),
        body: TabBarView(
          children: [_ongletEquipe(), _ongletMatch(), _ongletFanZone(), _ongletDialogs()],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _bottomIndex,
          selectedItemColor: RajaColors.vertRaja,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
          onTap: (i) {
            if (i == 0) {
              Navigator.maybePop(context);
            } else if (i == 1) {
              _ouvrirPalmares();
            } else {
              _snack('Académie du Raja : bientôt disponible 🎓');
            }
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Accueil'),
            BottomNavigationBarItem(icon: Icon(Icons.emoji_events), label: 'Palmarès'),
            BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Académie'),
          ],
        ),
      ),
    );
  }

  // ═════════════════════════ ONGLET 1 : ÉQUIPE ═════════════════════════

  Widget _ongletEquipe() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _carteResume(),
        const SizedBox(height: 20),
        const _SectionTitle('Ma formation', 'SegmentedButton'),
        _boite(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                SegmentedButton<String>(
                  showSelectedIcon: false,
                  style: SegmentedButton.styleFrom(
                    selectedBackgroundColor: RajaColors.vertRaja,
                    selectedForegroundColor: Colors.white,
                  ),
                  segments: _formations.keys
                      .map((f) => ButtonSegment(value: f, label: Text(f)))
                      .toList(),
                  selected: {_formation},
                  onSelectionChanged: (s) => setState(() => _formation = s.first),
                ),
                const SizedBox(height: 14),
                _terrain(),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const _SectionTitle('Mon poste préféré', 'ChoiceChip'),
        _boite(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _postes.entries.map((e) {
                final bool actif = _poste == e.key;
                return ChoiceChip(
                  showCheckmark: false,
                  avatar: Icon(e.value, size: 18, color: actif ? Colors.white : RajaColors.vertRaja),
                  label: Text(e.key),
                  labelStyle: TextStyle(color: actif ? Colors.white : RajaColors.vertFonce, fontWeight: FontWeight.w600),
                  selected: actif,
                  selectedColor: RajaColors.vertRaja,
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: RajaColors.vertRaja),
                  onSelected: (_) => setState(() => _poste = e.key),
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(height: 20),
        const _SectionTitle('Qualités du capitaine', 'FilterChip'),
        _boite(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _listeQualites.map((q) {
                return FilterChip(
                  label: Text(q),
                  selected: _qualites.contains(q),
                  selectedColor: RajaColors.orEtoiles.withValues(alpha: 0.35),
                  checkmarkColor: RajaColors.vertFonce,
                  onSelected: (v) => setState(() {
                    v ? _qualites.add(q) : _qualites.remove(q);
                  }),
                );
              }).toList(),
            ),
          ),
        ),
        const SizedBox(height: 20),
        const _SectionTitle('Âge de l\'effectif', 'RangeSlider'),
        _boite(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
            child: Column(
              children: [
                Text(
                  'De ${_age.start.round()} à ${_age.end.round()} ans',
                  style: const TextStyle(fontWeight: FontWeight.w800, color: RajaColors.vertRaja, fontSize: 16),
                ),
                RangeSlider(
                  values: _age,
                  min: 17,
                  max: 40,
                  divisions: 23,
                  activeColor: RajaColors.vertRaja,
                  labels: RangeLabels('${_age.start.round()}', '${_age.end.round()}'),
                  onChanged: (v) => setState(() => _age = v),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _carteResume() {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [RajaColors.vertFonce, RajaColors.vertRaja],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: RajaColors.orEtoiles, width: 1.5),
        boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 12, offset: Offset(0, 6))],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.white,
            child: Icon(_postes[_poste], size: 30, color: RajaColors.vertRaja),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('MA SÉLECTION',
                    style: TextStyle(color: RajaColors.orEtoiles, fontWeight: FontWeight.bold, fontSize: 12, letterSpacing: 1.5)),
                const SizedBox(height: 4),
                Text(_poste, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800)),
                Text('$_competition • match le $_dateTexte',
                    style: const TextStyle(color: Colors.white70, fontSize: 12)),
                Text('${_qualites.length} qualité(s) • capitaine : $_capitaine',
                    style: const TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
            child: Text(
              _formation,
              key: ValueKey(_formation),
              style: const TextStyle(color: RajaColors.orEtoiles, fontSize: 24, fontWeight: FontWeight.w900),
            ),
          ),
        ],
      ),
    );
  }

  // Terrain dessiné avec CustomPaint + joueurs animés (AnimatedAlign)
  Widget _terrain() {
    final positions = _formations[_formation]!;
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 360,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1E8449), Color(0xFF145A32)],
          ),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Positioned.fill(child: CustomPaint(painter: _TerrainPainter())),
            for (int i = 0; i < positions.length; i++)
              AnimatedAlign(
                alignment: positions[i],
                duration: const Duration(milliseconds: 650),
                curve: Curves.easeInOutCubic,
                child: _joueur(i + 1, i == 0),
              ),
          ],
        ),
      ),
    );
  }

  Widget _joueur(int numero, bool gardien) {
    return Container(
      width: 32,
      height: 32,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: gardien ? RajaColors.orEtoiles : Colors.white,
        border: Border.all(color: RajaColors.vertFonce, width: 2),
        boxShadow: const [BoxShadow(color: Colors.black38, blurRadius: 4, offset: Offset(0, 2))],
      ),
      child: Text('$numero',
          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13, color: RajaColors.vertFonce)),
    );
  }

  // ═════════════════════════ ONGLET 2 : MATCH ═════════════════════════

  Widget _ongletMatch() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const _SectionTitle('Compétition', 'ChoiceChip'),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _competitions.entries.map((e) {
            final bool actif = _competition == e.key;
            return ChoiceChip(
              showCheckmark: false,
              avatar: Icon(e.value, size: 18, color: actif ? Colors.white : RajaColors.vertRaja),
              label: Text(e.key),
              labelStyle: TextStyle(color: actif ? Colors.white : RajaColors.vertFonce, fontWeight: FontWeight.w600),
              selected: actif,
              selectedColor: RajaColors.vertRaja,
              backgroundColor: Colors.white,
              side: const BorderSide(color: RajaColors.vertRaja),
              onSelected: (_) => setState(() => _competition = e.key),
            );
          }).toList(),
        ),
        const SizedBox(height: 20),
        const _SectionTitle('Prochain match', 'DatePicker • TimePicker • Switch'),
        _boite(
          child: Column(
            children: [
              ListTile(
                leading: const _PastilleIcone(Icons.calendar_month),
                title: const Text('Date du match'),
                subtitle: Text(_dateTexte),
                trailing: FilledButton.tonal(
                  onPressed: () async {
                    final picked = await showDatePicker(
                      context: context,
                      initialDate: _dateMatch,
                      firstDate: DateTime(2020),
                      lastDate: DateTime(2030),
                    );
                    if (picked != null) setState(() => _dateMatch = picked);
                  },
                  child: const Text('Choisir'),
                ),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const _PastilleIcone(Icons.schedule),
                title: const Text('Heure du coup d\'envoi'),
                subtitle: Text(_heureMatch.format(context)),
                trailing: FilledButton.tonal(
                  onPressed: () async {
                    final picked = await showTimePicker(context: context, initialTime: _heureMatch);
                    if (picked != null) setState(() => _heureMatch = picked);
                  },
                  child: const Text('Choisir'),
                ),
              ),
              const Divider(height: 1),
              SwitchListTile(
                secondary: const _PastilleIcone(Icons.notifications_active),
                title: const Text('Rappel avant le match'),
                subtitle: Text(_notifications ? 'Activé' : 'Désactivé'),
                value: _notifications,
                activeThumbColor: RajaColors.vertRaja,
                onChanged: (v) => setState(() => _notifications = v),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const _SectionTitle('Ma place au stade', 'ExpansionTile • Radio'),
        _boite(
          child: Column(
            children: [
              ExpansionTile(
                shape: const Border(),
                collapsedShape: const Border(),
                leading: const _PastilleIcone(Icons.stadium),
                title: const Text('Tribune choisie'),
                subtitle: Text(_tribune),
                children: _tribunes
                    .map((t) => RadioListTile<String>(
                  title: Text(t),
                  value: t,
                  groupValue: _tribune,
                  activeColor: RajaColors.vertRaja,
                  onChanged: (v) => setState(() => _tribune = v!),
                ))
                    .toList(),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const _PastilleIcone(Icons.confirmation_number),
                title: const Text('Nombre de billets'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'Moins',
                      icon: const Icon(Icons.remove_circle_outline),
                      color: RajaColors.vertRaja,
                      onPressed: _billets > 1 ? () => setState(() => _billets--) : null,
                    ),
                    Text('$_billets', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
                    IconButton(
                      tooltip: 'Plus',
                      icon: const Icon(Icons.add_circle_outline),
                      color: RajaColors.vertRaja,
                      onPressed: _billets < 10 ? () => setState(() => _billets++) : null,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const _SectionTitle('Ambiance attendue', 'Slider • LinearProgressIndicator'),
        _boite(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('Niveau des tribunes'),
                    Text('${_ambiance.round()}/10',
                        style: const TextStyle(fontWeight: FontWeight.w800, color: RajaColors.vertRaja, fontSize: 18)),
                  ],
                ),
                Slider(
                  value: _ambiance,
                  min: 1,
                  max: 10,
                  divisions: 9,
                  activeColor: RajaColors.vertRaja,
                  label: _ambiance.round().toString(),
                  onChanged: (v) => setState(() => _ambiance = v),
                ),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(end: _ambiance / 10),
                    duration: const Duration(milliseconds: 400),
                    builder: (context, v, _) => LinearProgressIndicator(
                      value: v,
                      minHeight: 12,
                      backgroundColor: Colors.grey.shade200,
                      color: v > 0.75 ? RajaColors.orEtoiles : RajaColors.vertRaja,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const _SectionTitle('Préparer mon déplacement', 'Stepper'),
        _boite(
          child: Theme(
            data: Theme.of(context).copyWith(
              colorScheme: Theme.of(context).colorScheme.copyWith(primary: RajaColors.vertRaja),
            ),
            child: Stepper(
              physics: const ClampingScrollPhysics(),
              currentStep: _etape,
              onStepTapped: (i) => setState(() => _etape = i),
              onStepCancel: () {
                if (_etape > 0) setState(() => _etape--);
              },
              onStepContinue: () {
                if (_etape < 2) {
                  setState(() => _etape++);
                } else {
                  _snack('Tout est prêt pour le match. Dima Raja ! 💚');
                }
              },
              steps: [
                Step(
                  title: const Text('Billets'),
                  subtitle: Text('$_billets place(s) — $_tribune'),
                  isActive: _etape >= 0,
                  state: _etape > 0 ? StepState.complete : StepState.indexed,
                  content: const Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Vérifie ta tribune et le nombre de billets ci-dessus.'),
                  ),
                ),
                Step(
                  title: const Text('Transport'),
                  isActive: _etape >= 1,
                  state: _etape > 1 ? StepState.complete : StepState.indexed,
                  content: const Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Prévois ton trajet vers le stade, en avance.'),
                  ),
                ),
                Step(
                  title: const Text('Tenue'),
                  isActive: _etape >= 2,
                  content: Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Maillot : $_maillot 💚'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ═════════════════════════ ONGLET 3 : FAN ZONE ═════════════════════════

  Widget _ongletFanZone() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const _SectionTitle('Mon joueur favori', 'Autocomplete'),
        _boite(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Autocomplete<String>(
                  optionsBuilder: (v) => v.text.isEmpty
                      ? const Iterable<String>.empty()
                      : _joueurs.where((j) => j.toLowerCase().contains(v.text.toLowerCase())),
                  onSelected: (s) => setState(() => _joueurFavori = s),
                  fieldViewBuilder: (ctx, controller, focus, onSubmit) => TextField(
                    controller: controller,
                    focusNode: focus,
                    decoration: InputDecoration(
                      labelText: 'Tape un nom (ex : Dolmy, Ghandi…)',
                      prefixIcon: const Icon(Icons.search, color: RajaColors.vertRaja),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                if (_joueurFavori != null)
                  Chip(
                    avatar: const Icon(Icons.star, color: RajaColors.orEtoiles, size: 18),
                    label: Text(_joueurFavori!, style: const TextStyle(fontWeight: FontWeight.bold)),
                    onDeleted: () => setState(() => _joueurFavori = null),
                  )
                else
                  Text('Aucun joueur choisi.', style: TextStyle(color: Colors.grey.shade600)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const _SectionTitle('Mon humeur après le derby', 'ToggleButtons'),
        _boite(
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              children: [
                ToggleButtons(
                  borderRadius: BorderRadius.circular(14),
                  selectedColor: Colors.white,
                  fillColor: RajaColors.vertRaja,
                  color: RajaColors.vertFonce,
                  constraints: const BoxConstraints(minHeight: 64, minWidth: 92),
                  isSelected: List.generate(3, (i) => i == _humeur),
                  onPressed: (i) => setState(() => _humeur = i),
                  children: const [
                    Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Icon(Icons.sentiment_very_satisfied), SizedBox(height: 4), Text('Victoire', style: TextStyle(fontSize: 12)),
                    ]),
                    Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Icon(Icons.sentiment_neutral), SizedBox(height: 4), Text('Nul', style: TextStyle(fontSize: 12)),
                    ]),
                    Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                      Icon(Icons.sentiment_dissatisfied), SizedBox(height: 4), Text('Défaite', style: TextStyle(fontSize: 12)),
                    ]),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  const ['Dima Raja ! 💚', 'On se rattrape au prochain.', 'On reste derrière le club.'][_humeur],
                  style: const TextStyle(fontWeight: FontWeight.w600, color: RajaColors.vertFonce),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const _SectionTitle('Préparer le tifo', 'CircularProgressIndicator'),
        _boite(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                SizedBox(
                  width: 92,
                  height: 92,
                  child: TweenAnimationBuilder<double>(
                    tween: Tween(end: _tifo),
                    duration: const Duration(milliseconds: 500),
                    builder: (context, v, _) => Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox.expand(
                          child: CircularProgressIndicator(
                            value: v,
                            strokeWidth: 9,
                            backgroundColor: Colors.grey.shade200,
                            color: v >= 1 ? RajaColors.orEtoiles : RajaColors.vertRaja,
                          ),
                        ),
                        Text('${(v * 100).round()}%',
                            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: RajaColors.vertFonce)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _tifo >= 1 ? 'Tifo prêt pour la Curva ! 💚' : 'Chaque étape fait avancer le tifo.',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 8),
                      FilledButton.icon(
                        style: FilledButton.styleFrom(backgroundColor: RajaColors.vertRaja),
                        icon: Icon(_tifo >= 1 ? Icons.replay : Icons.brush),
                        label: Text(_tifo >= 1 ? 'Recommencer' : 'Avancer (+25 %)'),
                        onPressed: () => setState(() => _tifo = _tifo >= 1 ? 0 : _tifo + 0.25),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const _SectionTitle('Ma boutique & mes alertes', 'Badge • PopupMenuButton'),
        _boite(
          child: Column(
            children: [
              ListTile(
                leading: Badge(
                  isLabelVisible: _notifs > 0,
                  label: Text('$_notifs'),
                  backgroundColor: Colors.red,
                  child: const Icon(Icons.notifications, size: 30, color: RajaColors.vertRaja),
                ),
                title: const Text('Alertes ultras'),
                subtitle: Text(_notifs == 0 ? 'Aucune alerte' : '$_notifs nouvelle(s) alerte(s)'),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'Ajouter une alerte',
                      icon: const Icon(Icons.add_alert),
                      onPressed: () => setState(() => _notifs++),
                    ),
                    IconButton(
                      tooltip: 'Tout lire',
                      icon: const Icon(Icons.done_all),
                      onPressed: () => setState(() => _notifs = 0),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              ListTile(
                leading: const _PastilleIcone(Icons.checkroom),
                title: const Text('Maillot du jour'),
                subtitle: Text(_maillot),
                trailing: PopupMenuButton<String>(
                  tooltip: 'Changer de maillot',
                  icon: const Icon(Icons.more_vert, color: RajaColors.vertRaja),
                  onSelected: (v) => setState(() => _maillot = v),
                  itemBuilder: (ctx) => const [
                    PopupMenuItem(value: 'Domicile — vert', child: Text('Domicile — vert')),
                    PopupMenuItem(value: 'Extérieur — blanc', child: Text('Extérieur — blanc')),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const _SectionTitle('Mes matchs à suivre', 'Dismissible (glisse pour retirer)'),
        if (_matchs.isEmpty)
          _boite(
            child: const Padding(
              padding: EdgeInsets.all(18),
              child: Text('Plus aucun match suivi. Reviens plus tard ! ⚽'),
            ),
          )
        else
          for (int i = 0; i < _matchs.length; i++) _matchDismissible(i),
      ],
    );
  }

  Widget _matchDismissible(int index) {
    final String match = _matchs[index];
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Dismissible(
        key: ValueKey(match),
        direction: DismissDirection.endToStart,
        background: Container(
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20),
          decoration: BoxDecoration(color: Colors.red.shade400, borderRadius: BorderRadius.circular(18)),
          child: const Icon(Icons.delete, color: Colors.white),
        ),
        onDismissed: (_) {
          setState(() => _matchs.removeAt(index));
          _messenger.hideCurrentSnackBar();
          _messenger.showSnackBar(
            SnackBar(
              behavior: SnackBarBehavior.floating,
              backgroundColor: RajaColors.vertFonce,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              content: Text('« $match » retiré'),
              action: SnackBarAction(
                label: 'ANNULER',
                textColor: RajaColors.orEtoiles,
                onPressed: () => setState(() => _matchs.insert(index > _matchs.length ? _matchs.length : index, match)),
              ),
            ),
          );
        },
        child: _boite(
          child: ListTile(
            leading: const _PastilleIcone(Icons.sports_soccer),
            title: Text(match, style: const TextStyle(fontWeight: FontWeight.w600)),
            trailing: const Icon(Icons.swipe_left, color: Colors.grey),
          ),
        ),
      ),
    );
  }

  // ═════════════════════════ ONGLET 4 : DIALOGS ═════════════════════════

  Widget _ongletDialogs() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const _SectionTitle('Fenêtres & retours visuels', 'Appuie pour tester'),
        _action(Icons.info_outline, 'Résumé de ma sélection', 'AlertDialog', _afficherResume),
        _action(Icons.person_pin, 'Choisir le capitaine', 'SimpleDialog', _choisirCapitaine,
            sousTitre: 'Capitaine : $_capitaine'),
        _action(Icons.emoji_events, 'Palmarès du club', 'showModalBottomSheet', _ouvrirPalmares),
        _action(Icons.chat_bubble_outline, 'Message supporter', 'SnackBar avec action',
                () => _snack('Dima Raja ! 💚', action: 'MERCI')),
        _action(Icons.campaign, 'Bannière d\'annonce', 'MaterialBanner', _afficherBanniere),
        _action(Icons.date_range, 'Calendrier de la saison', 'showDateRangePicker', _choisirSaison,
            sousTitre: _saison == null
                ? 'Aucune période choisie'
                : '${_fmt(_saison!.start)} → ${_fmt(_saison!.end)}'),
        _action(Icons.apps, 'À propos de l\'application', 'showAboutDialog', _aPropos),
      ],
    );
  }

  Widget _action(IconData icone, String titre, String widgetNom, VoidCallback onTap, {String? sousTitre}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: _boite(
        child: ListTile(
          onTap: onTap,
          leading: _PastilleIcone(icone),
          title: Text(titre, style: const TextStyle(fontWeight: FontWeight.w600)),
          subtitle: Text(sousTitre ?? widgetNom),
          trailing: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: RajaColors.orEtoiles.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(widgetNom.split(' ').first,
                style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: RajaColors.vertFonce)),
          ),
        ),
      ),
    );
  }

  // ───────────── Fenêtres ─────────────

  void _afficherResume() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        icon: const Icon(Icons.shield, size: 40, color: RajaColors.vertRaja),
        title: const Text('Sélection Raja CA'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _ligneResume(Icons.grid_on, 'Formation', _formation),
            _ligneResume(Icons.bolt, 'Poste', _poste),
            _ligneResume(Icons.emoji_events, 'Compétition', _competition),
            _ligneResume(Icons.calendar_month, 'Date', _dateTexte),
            _ligneResume(Icons.schedule, 'Heure', _heureMatch.format(context)),
            _ligneResume(Icons.stadium, 'Tribune', '$_tribune ($_billets billet(s))'),
            _ligneResume(Icons.campaign, 'Ambiance', '${_ambiance.round()}/10'),
            _ligneResume(Icons.star, 'Favori', _joueurFavori ?? 'Aucun'),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Fermer')),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: RajaColors.vertRaja),
            onPressed: () {
              Navigator.pop(ctx);
              _snack('Sélection enregistrée. Allez Raja ! 💚');
            },
            child: const Text('Confirmer'),
          ),
        ],
      ),
    );
  }

  Widget _ligneResume(IconData icone, String label, String valeur) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icone, size: 18, color: RajaColors.vertRaja),
          const SizedBox(width: 10),
          Text('$label : ', style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(valeur)),
        ],
      ),
    );
  }

  void _choisirCapitaine() {
    showDialog<String>(
      context: context,
      builder: (ctx) => SimpleDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        title: const Text('Qui porte le brassard ?'),
        children: _joueurs
            .take(6)
            .map((j) => SimpleDialogOption(
          onPressed: () => Navigator.pop(ctx, j),
          child: Row(
            children: [
              const Icon(Icons.copyright, color: RajaColors.orEtoiles),
              const SizedBox(width: 10),
              Text(j),
            ],
          ),
        ))
            .toList(),
      ),
    ).then((choix) {
      if (choix != null && mounted) {
        setState(() => _capitaine = choix);
        _snack('$choix est le capitaine 💚');
      }
    });
  }

  void _ouvrirPalmares() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 44,
              height: 5,
              decoration: BoxDecoration(color: Colors.grey.shade300, borderRadius: BorderRadius.circular(3)),
            ),
            const SizedBox(height: 16),
            const Text('Palmarès du Raja CA',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: RajaColors.vertFonce)),
            const SizedBox(height: 10),
            _ligneTrophee('13', 'Championnats du Maroc'),
            _ligneTrophee('9', 'Coupes du Trône'),
            _ligneTrophee('3', 'Ligues des champions CAF (1989, 1997, 1999)'),
          ],
        ),
      ),
    );
  }

  Widget _ligneTrophee(String nombre, String texte) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: RajaColors.orEtoiles,
        child: Text(nombre, style: const TextStyle(fontWeight: FontWeight.w900, color: RajaColors.vertFonce)),
      ),
      title: Text(texte),
    );
  }

  void _afficherBanniere() {
    _messenger.clearMaterialBanners();
    _messenger.showMaterialBanner(
      MaterialBanner(
        backgroundColor: const Color(0xFFE8F3EC),
        leading: const Icon(Icons.campaign, color: RajaColors.vertRaja),
        content: const Text('Rappel : n\'oublie pas ton maillot vert pour le prochain match !'),
        actions: [
          TextButton(
            onPressed: () => _messenger.hideCurrentMaterialBanner(),
            child: const Text('COMPRIS'),
          ),
        ],
      ),
    );
  }

  Future<void> _choisirSaison() async {
    final range = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      initialDateRange: _saison,
    );
    if (range != null) setState(() => _saison = range);
  }

  void _aPropos() {
    showAboutDialog(
      context: context,
      applicationName: 'Raja CA — Digital Hub',
      applicationVersion: '1.0',
      applicationIcon: const Icon(Icons.shield, size: 40, color: RajaColors.vertRaja),
      children: const [Text('Application Flutter thématique : Dima Raja 💚')],
    );
  }

  void _snack(String message, {String? action}) {
    _messenger.hideCurrentSnackBar();
    _messenger.showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: RajaColors.vertFonce,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        content: Text(message),
        action: action == null
            ? null
            : SnackBarAction(label: action, textColor: RajaColors.orEtoiles, onPressed: () {}),
      ),
    );
  }

  // ───────────── Conteneur commun ─────────────

  Widget _boite({required Widget child}) {
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: child,
    );
  }
}

// ═════════════════════════ COMPOSANTS ═════════════════════════

class _SectionTitle extends StatelessWidget {
  final String texte;
  final String? widgetNom;
  const _SectionTitle(this.texte, [this.widgetNom]);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 20,
            decoration: BoxDecoration(color: RajaColors.orEtoiles, borderRadius: BorderRadius.circular(2)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(texte,
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: RajaColors.vertFonce)),
          ),
          if (widgetNom != null)
            Flexible(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: RajaColors.vertRaja.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  widgetNom!,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: RajaColors.vertRaja),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _PastilleIcone extends StatelessWidget {
  final IconData icone;
  const _PastilleIcone(this.icone);

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: RajaColors.vertRaja.withValues(alpha: 0.12),
      child: Icon(icone, color: RajaColors.vertRaja),
    );
  }
}

/// Terrain de football dessiné à la main (CustomPaint).
class _TerrainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Bandes de tonte
    final bande = Paint()..color = Colors.white.withValues(alpha: 0.06);
    final double h = size.height / 8;
    for (int i = 0; i < 8; i += 2) {
      canvas.drawRect(Rect.fromLTWH(0, i * h, size.width, h), bande);
    }

    final ligne = Paint()
      ..color = Colors.white.withValues(alpha: 0.85)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final r = Rect.fromLTWH(10, 10, size.width - 20, size.height - 20);
    canvas.drawRect(r, ligne);
    canvas.drawLine(Offset(r.left, size.height / 2), Offset(r.right, size.height / 2), ligne);
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), 40, ligne);
    canvas.drawCircle(Offset(size.width / 2, size.height / 2), 3, Paint()..color = Colors.white);

    // Surfaces de réparation
    final double gw = r.width * 0.5, gh = r.height * 0.15;
    canvas.drawRect(Rect.fromLTWH(size.width / 2 - gw / 2, r.top, gw, gh), ligne);
    canvas.drawRect(Rect.fromLTWH(size.width / 2 - gw / 2, r.bottom - gh, gw, gh), ligne);

    // Surfaces de but
    final double sw = r.width * 0.25, sh = r.height * 0.06;
    canvas.drawRect(Rect.fromLTWH(size.width / 2 - sw / 2, r.top, sw, sh), ligne);
    canvas.drawRect(Rect.fromLTWH(size.width / 2 - sw / 2, r.bottom - sh, sw, sh), ligne);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}