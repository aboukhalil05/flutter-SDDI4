import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../main.dart';
import 'affichage_carte_raja.dart';

class SaisieSupporterScreen extends StatefulWidget {
  const SaisieSupporterScreen({super.key});

  @override
  State<SaisieSupporterScreen> createState() => _SaisieSupporterScreenState();
}

class _SaisieSupporterScreenState extends State<SaisieSupporterScreen> {
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _prenomController = TextEditingController();
  final TextEditingController _numeroController = TextEditingController(text: '10');
  final TextEditingController _joueurController = TextEditingController(text: 'Abdelmajid Dolmy');

  String _tribuneChoisie = 'Curva Sud Magana';
  bool _tentative = false; // vrai après un clic sur « Envoyer » avec des champs vides

  final List<String> _tribunes = [
    'Curva Sud Magana',
    'Tribune Nord (Frimija)',
    'Tribune Latérale',
    'Tribune VIP Honneur',
  ];

  static const List<String> _numerosRapides = ['7', '9', '10', '11', '12'];
  static const List<String> _idoles = [
    'Abdelmajid Dolmy',
    'Said Ghandi',
    'Salaheddine Bassir',
    'Abdelilah Hafidi',
    'Mohsine Moutouali',
  ];

  static const Color _fond = Color(0xFFF4F7F5);

  @override
  void initState() {
    super.initState();
    // Aperçu en direct : chaque frappe met l'écran à jour
    for (final c in [_nomController, _prenomController, _numeroController, _joueurController]) {
      c.addListener(() => setState(() {}));
    }
  }

  @override
  void dispose() {
    _nomController.dispose();
    _prenomController.dispose();
    _numeroController.dispose();
    _joueurController.dispose();
    super.dispose();
  }

  // Part de la carte déjà remplie (0 → 1)
  double get _progression {
    final remplis = [_nomController, _prenomController, _numeroController, _joueurController]
        .where((c) => c.text.trim().isNotEmpty)
        .length;
    return remplis / 4;
  }

  void _envoyerVersPageAffichage() {
    if (_nomController.text.trim().isEmpty || _prenomController.text.trim().isEmpty) {
      setState(() => _tentative = true);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          content: const Text('Veuillez saisir votre nom et votre prénom.'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    // Communication entre 2 fichiers : passage des données au constructeur de la 2e page
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AffichageCarteRajaScreen(
          nom: _nomController.text.trim().toUpperCase(),
          prenom: _prenomController.text.trim(),
          tribune: _tribuneChoisie,
          numeroMaillot: _numeroController.text.trim().isEmpty ? '12' : _numeroController.text.trim(),
          joueurFavori: _joueurController.text.trim().isEmpty ? 'Légende RCA' : _joueurController.text.trim(),
        ),
      ),
    );
  }

  // ═════════════════════════ BUILD ═════════════════════════

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _fond,
      appBar: AppBar(
        title: const Text('Fichier 1 : Saisie Adhérent RCA'),
        foregroundColor: Colors.white,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [RajaColors.vertFonce, RajaColors.vertRaja]),
          ),
        ),
      ),
      body: SingleChildScrollView(
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _intro(),
            const SizedBox(height: 16),
            _apercuCarte(),
            const SizedBox(height: 22),

            const _Titre('Qui es-tu ?', Icons.person),
            _champ(
              controller: _nomController,
              label: 'Nom du supporter *',
              icone: Icons.person,
              capitalisation: TextCapitalization.characters,
              obligatoire: true,
            ),
            const SizedBox(height: 12),
            _champ(
              controller: _prenomController,
              label: 'Prénom du supporter *',
              icone: Icons.person_outline,
              capitalisation: TextCapitalization.words,
              obligatoire: true,
            ),
            const SizedBox(height: 22),

            const _Titre('Ta place au stade', Icons.stadium),
            DropdownButtonFormField<String>(
              initialValue: _tribuneChoisie,
              borderRadius: BorderRadius.circular(14),
              decoration: _decoration('Tribune au Complexe Mohammed V', Icons.stadium),
              items: _tribunes.map((t) {
                return DropdownMenuItem(
                  value: t,
                  child: Row(
                    children: [
                      Icon(
                        t.contains('Curva') ? Icons.local_fire_department : Icons.event_seat,
                        size: 18,
                        color: RajaColors.vertRaja,
                      ),
                      const SizedBox(width: 8),
                      Text(t),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (val) {
                if (val != null) setState(() => _tribuneChoisie = val);
              },
            ),
            const SizedBox(height: 22),

            const _Titre('Ton maillot', Icons.checkroom),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 1,
                  child: TextField(
                    controller: _numeroController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    maxLength: 2,
                    textInputAction: TextInputAction.next,
                    style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: RajaColors.vertFonce),
                    decoration: _decoration('N° Maillot', null).copyWith(counterText: ''),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: _joueurController,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.done,
                    decoration: _decoration('Joueur favori', Icons.star, couleurIcone: RajaColors.orEtoiles),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            // Numéros rapides
            Wrap(
              spacing: 8,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const Text('Numéro rapide :', style: TextStyle(fontSize: 12, color: Colors.black54)),
                for (final n in _numerosRapides)
                  ChoiceChip(
                    showCheckmark: false,
                    visualDensity: VisualDensity.compact,
                    label: Text(n == '12' ? '12 • le 12e homme' : n),
                    selected: _numeroController.text == n,
                    selectedColor: RajaColors.vertRaja,
                    labelStyle: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: _numeroController.text == n ? Colors.white : RajaColors.vertFonce,
                    ),
                    onSelected: (_) => _numeroController.text = n,
                  ),
              ],
            ),
            const SizedBox(height: 6),
            // Idoles rapides
            Wrap(
              spacing: 8,
              runSpacing: 0,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                const Text('Idoles :', style: TextStyle(fontSize: 12, color: Colors.black54)),
                for (final j in _idoles)
                  ActionChip(
                    visualDensity: VisualDensity.compact,
                    avatar: const Icon(Icons.star, size: 14, color: RajaColors.orEtoiles),
                    label: Text(j.split(' ').last, style: const TextStyle(fontSize: 12)),
                    backgroundColor: Colors.white,
                    side: BorderSide(color: Colors.grey.shade300),
                    onPressed: () => _joueurController.text = j,
                  ),
              ],
            ),
            const SizedBox(height: 28),

            // Progression
            Row(
              children: [
                Text('Carte complétée à ${(_progression * 100).round()} %',
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: RajaColors.vertFonce)),
                const SizedBox(width: 12),
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(end: _progression),
                      duration: const Duration(milliseconds: 350),
                      builder: (context, v, _) => LinearProgressIndicator(
                        value: v,
                        minHeight: 8,
                        backgroundColor: Colors.grey.shade300,
                        color: v >= 1 ? RajaColors.orEtoiles : RajaColors.vertRaja,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Bouton principal
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: const LinearGradient(colors: [RajaColors.vertFonce, RajaColors.vertRaja]),
                boxShadow: const [BoxShadow(color: Color(0x55004225), blurRadius: 14, offset: Offset(0, 6))],
              ),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: _envoyerVersPageAffichage,
                icon: const Icon(Icons.send),
                label: const Text(
                  'Envoyer & Afficher ma Carte Raja CA',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────── Intro ─────────────

  Widget _intro() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: RajaColors.vertRaja, width: 1.5),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(shape: BoxShape.circle, color: RajaColors.orEtoiles),
            child: CircleAvatar(
              radius: 24,
              backgroundColor: Colors.white,
              child: Padding(
                padding: const EdgeInsets.all(5),
                child: Image.asset(
                  'assets/images/img_1.png',
                  errorBuilder: (_, _, _) => const Icon(Icons.badge, color: RajaColors.vertRaja),
                ),
              ),
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Deviens membre du Hub 💚',
                    style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: RajaColors.vertFonce)),
                SizedBox(height: 3),
                Text(
                  'Créez votre carte officielle de supporter Rajaoui. '
                      'Les données saisies ici seront transmises au second fichier.',
                  style: TextStyle(fontSize: 12.5, color: Colors.black87, height: 1.35),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ───────────── Aperçu de la carte en direct ─────────────

  Widget _apercuCarte() {
    final nom = '${_prenomController.text.trim()} ${_nomController.text.trim()}'.trim();
    final numero = _numeroController.text.trim();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [RajaColors.vertFonce, RajaColors.vertRaja],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: RajaColors.orEtoiles, width: 2),
        boxShadow: const [BoxShadow(color: Color(0x4D004225), blurRadius: 14, offset: Offset(0, 8))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.visibility, size: 14, color: RajaColors.orEtoiles),
              const SizedBox(width: 6),
              const Text('APERÇU EN DIRECT',
                  style: TextStyle(color: RajaColors.orEtoiles, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.4)),
              const Spacer(),
              const Text('★★★', style: TextStyle(color: RajaColors.orEtoiles, fontSize: 14)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('TITULAIRE', style: TextStyle(color: Colors.white60, fontSize: 10)),
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: Text(
                        nom.isEmpty ? 'Ton nom ici…' : nom.toUpperCase(),
                        key: ValueKey(nom.isEmpty),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: nom.isEmpty ? Colors.white38 : Colors.white,
                          fontSize: 19,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(color: RajaColors.orEtoiles, borderRadius: BorderRadius.circular(10)),
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
                  child: Text(
                    '#${numero.isEmpty ? '12' : numero}',
                    key: ValueKey(numero),
                    style: const TextStyle(color: RajaColors.vertFonce, fontWeight: FontWeight.w900, fontSize: 18),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _ligneApercu(Icons.stadium, _tribuneChoisie),
          const SizedBox(height: 4),
          _ligneApercu(
            Icons.star,
            _joueurController.text.trim().isEmpty ? 'Légende RCA' : _joueurController.text.trim(),
          ),
        ],
      ),
    );
  }

  Widget _ligneApercu(IconData icone, String texte) {
    return Row(
      children: [
        Icon(icone, size: 16, color: RajaColors.orEtoiles),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            texte,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13),
          ),
        ),
      ],
    );
  }

  // ───────────── Champs ─────────────

  InputDecoration _decoration(String label, IconData? icone, {Color couleurIcone = RajaColors.vertRaja, String? erreur}) {
    return InputDecoration(
      labelText: label,
      errorText: erreur,
      filled: true,
      fillColor: Colors.white,
      prefixIcon: icone == null ? null : Icon(icone, color: couleurIcone),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: RajaColors.vertRaja, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.redAccent),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Colors.redAccent, width: 2),
      ),
    );
  }

  Widget _champ({
    required TextEditingController controller,
    required String label,
    required IconData icone,
    required TextCapitalization capitalisation,
    bool obligatoire = false,
  }) {
    final bool erreur = obligatoire && _tentative && controller.text.trim().isEmpty;
    return TextField(
      controller: controller,
      textCapitalization: capitalisation,
      textInputAction: TextInputAction.next,
      decoration: _decoration(label, icone, erreur: erreur ? 'Champ obligatoire' : null),
    );
  }
}

class _Titre extends StatelessWidget {
  final String texte;
  final IconData icone;
  const _Titre(this.texte, this.icone);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 18,
            decoration: BoxDecoration(color: RajaColors.orEtoiles, borderRadius: BorderRadius.circular(2)),
          ),
          const SizedBox(width: 10),
          Icon(icone, size: 18, color: RajaColors.vertRaja),
          const SizedBox(width: 6),
          Text(texte,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: RajaColors.vertFonce)),
        ],
      ),
    );
  }
}