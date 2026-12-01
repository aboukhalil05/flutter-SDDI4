import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Colors;

class TestWidgetsCupertino extends StatefulWidget {
  const TestWidgetsCupertino({super.key});

  @override
  State<TestWidgetsCupertino> createState() => _TestWidgetsCupertinoState();
}

class _TestWidgetsCupertinoState extends State<TestWidgetsCupertino> {
  static const Color primaryGreen = Color(0xFF00C853);
  static const Color accentBlue = Color(0xFF2962FF);
  static const Color bgWhite = Color(0xFFF5F7FA);

  bool _notificationsActives = true;
  double _valeurSlider = 50.0;
  final TextEditingController _textController = TextEditingController();

  void _afficherCupertinoDialog() {
    showCupertinoDialog(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: const Text('Alerte iOS'),
        content: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Text(
            _textController.text.isEmpty
                ? 'Exemple de CupertinoAlertDialog avec un style épuré Apple.'
                : 'Joueur saisi : ${_textController.text}',
          ),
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
            child: const Text('Confirmer'),
          ),
        ],
      ),
    );
  }

  void _afficherActionSheet() {
    showCupertinoModalPopup(
      context: context,
      builder: (ctx) => CupertinoActionSheet(
        title: const Text('Actions rapides'),
        message: const Text('Style ActionSheet natif iOS'),
        actions: [
          CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Voir le classement', style: TextStyle(color: accentBlue)),
          ),
          CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Calendrier', style: TextStyle(color: accentBlue)),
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
    return CupertinoPageScaffold(
      backgroundColor: bgWhite,
      navigationBar: const CupertinoNavigationBar(
        middle: Text('Style iOS', style: TextStyle(fontWeight: FontWeight.bold)),
        previousPageTitle: 'Retour',
        backgroundColor: Color(0xDDFFFFFF), // Translucide style iOS
      ),
      child: SafeArea(
        child: ListView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.all(24.0),
          children: [
            const Padding(
              padding: EdgeInsets.only(bottom: 24, top: 10),
              child: Text(
                'Composants natifs Cupertino :',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, letterSpacing: -0.5),
              ),
            ),

            // TextField iOS
            Container(
              decoration: BoxDecoration(
                color: CupertinoColors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 10, offset: Offset(0, 4))],
              ),
              child: CupertinoTextField(
                controller: _textController,
                placeholder: 'Rechercher...',
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: CupertinoColors.systemGrey5),
                ),
                prefix: const Padding(
                  padding: EdgeInsets.only(left: 16),
                  child: Icon(CupertinoIcons.search, color: CupertinoColors.systemGrey),
                ),
                clearButtonMode: OverlayVisibilityMode.editing,
              ),
            ),
            const SizedBox(height: 32),

            // Switch iOS
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: CupertinoColors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 10)],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Row(
                    children: [
                      Icon(CupertinoIcons.bell_fill, color: primaryGreen),
                      SizedBox(width: 12),
                      Text('Notifications Push', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                    ],
                  ),
                  CupertinoSwitch(
                    value: _notificationsActives,
                    activeColor: primaryGreen,
                    onChanged: (val) => setState(() => _notificationsActives = val),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Slider iOS
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: CupertinoColors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [BoxShadow(color: Color(0x0A000000), blurRadius: 10)],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Volume Média', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                      Text('${_valeurSlider.round()}%', style: const TextStyle(fontWeight: FontWeight.bold, color: CupertinoColors.systemGrey)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(CupertinoIcons.speaker_fill, color: CupertinoColors.systemGrey),
                      Expanded(
                        child: CupertinoSlider(
                          value: _valeurSlider,
                          min: 0,
                          max: 100,
                          activeColor: accentBlue,
                          onChanged: (val) => setState(() => _valeurSlider = val),
                        ),
                      ),
                      const Icon(CupertinoIcons.speaker_3_fill, color: CupertinoColors.systemGrey),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Loader iOS
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CupertinoActivityIndicator(radius: 14),
                SizedBox(width: 12),
                Text('Synchronisation...', style: TextStyle(color: CupertinoColors.systemGrey, fontWeight: FontWeight.w500)),
              ],
            ),
            const SizedBox(height: 40),

            // Boutons iOS
            CupertinoButton.filled(
              borderRadius: BorderRadius.circular(14),
              onPressed: _afficherCupertinoDialog,
              child: const Text('Afficher l\'Alerte', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
            ),
            const SizedBox(height: 16),
            CupertinoButton(
              color: CupertinoColors.systemGrey6,
              borderRadius: BorderRadius.circular(14),
              onPressed: _afficherActionSheet,
              child: const Text(
                'Ouvrir ActionSheet',
                style: TextStyle(fontWeight: FontWeight.bold, color: accentBlue, fontSize: 17),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
