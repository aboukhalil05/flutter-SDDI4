import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Colors;

class TestWidgetsCupertino extends StatefulWidget {
  const TestWidgetsCupertino({super.key});

  @override
  State<TestWidgetsCupertino> createState() => _TestWidgetsCupertinoState();
}

class _TestWidgetsCupertinoState extends State<TestWidgetsCupertino> {
  static const Color vertRaja = Color(0xFF006B3F);

  bool _notificationsActives = true;
  double _valeurSlider = 50.0;
  final TextEditingController _textController = TextEditingController();

  // CupertinoAlertDialog (Chapitre 5, p. 91)
  void _afficherCupertinoDialog() {
    showCupertinoDialog(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: const Text('Alerte style iOS'),
        content: Text(
          _textController.text.isEmpty
              ? 'Exemple de CupertinoAlertDialog conforme aux directives Apple.'
              : 'Joueur saisi : ${_textController.text}',
        ),
        actions: [
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Annuler'),
          ),
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () => Navigator.pop(ctx),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  // CupertinoActionSheet (Chapitre 5, p. 91)
  void _afficherActionSheet() {
    showCupertinoModalPopup(
      context: context,
      builder: (ctx) => CupertinoActionSheet(
        title: const Text('Actions rapides (CupertinoActionSheet)'),
        message: const Text('Sélectionnez une action iOS'),
        actions: [
          CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Voir le classement Botola'),
          ),
          CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Calendrier des matchs'),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          isDestructiveAction: true,
          onPressed: () => Navigator.pop(ctx),
          child: const Text('Fermer'),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // CupertinoPageScaffold + CupertinoNavigationBar (Chapitre 5, p. 90-91)
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Widgets Cupertino (iOS)'),
        previousPageTitle: 'Retour',
      ),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: [
            const Text(
              'Composants natifs style Apple iOS :',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),

            // CupertinoTextField (Chapitre 5, p. 91)
            CupertinoTextField(
              controller: _textController,
              placeholder: 'Saisir le nom d\'un joueur (CupertinoTextField)',
              padding: const EdgeInsets.all(12),
              prefix: const Padding(
                padding: EdgeInsets.only(left: 10),
                child: Icon(CupertinoIcons.person, color: vertRaja),
              ),
            ),
            const SizedBox(height: 20),

            // CupertinoSwitch
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Alertes buts en direct (CupertinoSwitch)'),
                CupertinoSwitch(
                  value: _notificationsActives,
                  activeTrackColor: vertRaja,
                  onChanged: (val) {
                    setState(() => _notificationsActives = val);
                  },
                ),
              ],
            ),
            const SizedBox(height: 20),

            // CupertinoSlider (Chapitre 5, p. 91)
            Text('Volume du stade (CupertinoSlider) : ${_valeurSlider.round()}%'),
            CupertinoSlider(
              value: _valeurSlider,
              min: 0,
              max: 100,
              activeColor: vertRaja,
              onChanged: (val) {
                setState(() => _valeurSlider = val);
              },
            ),
            const SizedBox(height: 20),

            // CupertinoActivityIndicator (Chapitre 5, p. 91)
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CupertinoActivityIndicator(radius: 14),
                SizedBox(width: 10),
                Text('Chargement iOS (CupertinoActivityIndicator)'),
              ],
            ),
            const SizedBox(height: 24),

            // CupertinoButton (Chapitre 5, p. 90)
            CupertinoButton(
              color: Colors.orange,
              borderRadius: BorderRadius.circular(30.0),
              onPressed: _afficherCupertinoDialog,
              child: const Text(
                'Get Started (CupertinoDialog)',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 12),

            CupertinoButton.filled(
              onPressed: _afficherActionSheet,
              child: const Text('Ouvrir CupertinoActionSheet'),
            ),
          ],
        ),
      ),
    );
  }
}