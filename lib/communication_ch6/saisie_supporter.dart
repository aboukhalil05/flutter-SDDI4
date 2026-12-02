import 'package:flutter/material.dart';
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
  final List<String> _tribunes = [
    'Curva Sud Magana',
    'Tribune Nord (Frimija)',
    'Tribune Latérale',
    'Tribune VIP Honneur',
  ];

  void _envoyerVersPageAffichage() {
    if (_nomController.text.trim().isEmpty || _prenomController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Veuillez saisir votre nom et votre prénom.'),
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
          numeroMaillot: _numeroController.text.trim().isEmpty
              ? '12'
              : _numeroController.text.trim(),
          joueurFavori: _joueurController.text.trim().isEmpty
              ? 'Légende RCA'
              : _joueurController.text.trim(),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nomController.dispose();
    _prenomController.dispose();
    _numeroController.dispose();
    _joueurController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fichier 1 : Saisie Adhérent RCA')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: RajaColors.vertRaja, width: 1.5),
              ),
              child: const Row(
                children: [
                  Icon(Icons.badge, color: RajaColors.vertRaja, size: 32),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Créez votre carte officielle de supporter Rajaoui. '
                          'Les données saisies ici seront transmises au second fichier.',
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: _nomController,
              decoration: const InputDecoration(
                labelText: 'Nom du supporter *',
                prefixIcon: Icon(Icons.person, color: RajaColors.vertRaja),
              ),
            ),
            const SizedBox(height: 12),

            TextField(
              controller: _prenomController,
              decoration: const InputDecoration(
                labelText: 'Prénom du supporter *',
                prefixIcon: Icon(Icons.person_outline, color: RajaColors.vertRaja),
              ),
            ),
            const SizedBox(height: 12),

            DropdownButtonFormField<String>(
              initialValue: _tribuneChoisie,
              decoration: const InputDecoration(
                labelText: 'Tribune au Complexe Mohammed V',
                prefixIcon: Icon(Icons.stadium, color: RajaColors.vertRaja),
              ),
              items: _tribunes.map((t) {
                return DropdownMenuItem(value: t, child: Text(t));
              }).toList(),
              onChanged: (val) {
                if (val != null) setState(() => _tribuneChoisie = val);
              },
            ),
            const SizedBox(height: 12),

            Row(
              children: [
                Expanded(
                  flex: 1,
                  child: TextField(
                    controller: _numeroController,
                    keyboardType: TextInputType.number,
                    maxLength: 2,
                    decoration: const InputDecoration(
                      labelText: 'N° Maillot',
                      counterText: '',
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  flex: 2,
                  child: TextField(
                    controller: _joueurController,
                    decoration: const InputDecoration(
                      labelText: 'Joueur favori',
                      prefixIcon: Icon(Icons.star, color: RajaColors.orEtoiles),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            ElevatedButton.icon(
              onPressed: _envoyerVersPageAffichage,
              icon: const Icon(Icons.send),
              label: const Text(
                'Envoyer & Afficher ma Carte Raja CA',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
              ),
            ),
          ],
        ),
      ),
    );
  }
}