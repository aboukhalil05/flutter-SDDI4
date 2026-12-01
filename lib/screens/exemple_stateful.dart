import 'package:flutter/material.dart';

class ExempleStateful extends StatefulWidget {
  final String title;

  const ExempleStateful({
    super.key,
    this.title = 'Interactivité & Animations',
  });

  @override
  State<ExempleStateful> createState() => _ExempleStatefulState();
}

class _ExempleStatefulState extends State<ExempleStateful> {
  int _counter = 0;
  String _nomUtilisateur = '';
  bool _estCoche = false;
  bool _isSwitched = false;
  double _currentSliderValue = 40.0;

  final TextEditingController _nameController = TextEditingController();

  // Couleurs du thème créatif
  static const Color primaryGreen = Color(0xFF00C853);
  static const Color secondaryYellow = Color(0xFFFFD600);
  static const Color accentBlue = Color(0xFF2962FF);
  static const Color darkText = Color(0xFF1A1A1A);
  static const Color bgWhite = Color(0xFFF5F7FA);

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _reinitialiserTout() {
    setState(() {
      _counter = 0;
      _nomUtilisateur = '';
      _nameController.clear();
      _estCoche = false;
      _isSwitched = false;
      _currentSliderValue = 40.0;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // La couleur d'accent change avec le switch
    final Color activeColor = _isSwitched ? accentBlue : primaryGreen;

    return Scaffold(
      backgroundColor: bgWhite,
      appBar: AppBar(
        title: Text(
          widget.title,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        backgroundColor: activeColor,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Encart du Compteur
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: activeColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: activeColor.withValues(alpha: 0.3), width: 2),
              ),
              child: Column(
                children: [
                  Text(
                    _nomUtilisateur.isEmpty
                        ? 'Tape ton nom ci-dessous !'
                        : 'Salut, $_nomUtilisateur !',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: activeColor,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text('Tu as cliqué :', style: TextStyle(color: darkText)),
                  const SizedBox(height: 10),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '$_counter',
                        style: TextStyle(
                          fontSize: 48,
                          fontWeight: FontWeight.w900,
                          color: activeColor,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'fois',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: darkText.withValues(alpha: 0.6),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 2. TextField stylisé
            TextField(
              controller: _nameController,
              maxLength: 15,
              style: const TextStyle(fontWeight: FontWeight.bold, color: darkText),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: 'Ton prénom',
                prefixIcon: Icon(Icons.face_retouching_natural, color: activeColor),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: activeColor, width: 2),
                ),
              ),
              onChanged: (valeur) {
                setState(() {
                  _nomUtilisateur = valeur;
                });
              },
            ),
            const SizedBox(height: 10),

            // 3. Slider et Icône
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Taille de l\'icône :',
                        style: TextStyle(fontWeight: FontWeight.w800, color: darkText),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: activeColor,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '${_currentSliderValue.round()} px',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      Icons.airplanemode_active_rounded,
                      size: _currentSliderValue,
                      color: activeColor,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SliderTheme(
                    data: SliderThemeData(
                      activeTrackColor: activeColor,
                      thumbColor: secondaryYellow,
                      inactiveTrackColor: activeColor.withValues(alpha: 0.2),
                      valueIndicatorColor: activeColor,
                    ),
                    child: Slider(
                      value: _currentSliderValue,
                      min: 20,
                      max: 120,
                      divisions: 10,
                      label: _currentSliderValue.round().toString(),
                      onChanged: (value) => setState(() => _currentSliderValue = value),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 4. Checkbox & Switch
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  CheckboxListTile(
                    title: const Text(
                      'Activer l\'option spéciale',
                      style: TextStyle(fontWeight: FontWeight.bold, color: darkText),
                    ),
                    subtitle: Text(_estCoche ? 'Option activée !' : 'Option désactivée'),
                    value: _estCoche,
                    activeColor: primaryGreen,
                    onChanged: (val) => setState(() => _estCoche = val ?? false),
                    secondary: Icon(
                      _estCoche ? Icons.check_circle : Icons.radio_button_unchecked,
                      color: _estCoche ? primaryGreen : Colors.grey,
                    ),
                  ),
                  const Divider(),
                  SwitchListTile(
                    title: const Text(
                      'Thème Bleu',
                      style: TextStyle(fontWeight: FontWeight.bold, color: darkText),
                    ),
                    subtitle: const Text('Change la couleur d\'accent'),
                    value: _isSwitched,
                    activeThumbColor: secondaryYellow,
                    activeTrackColor: accentBlue,
                    onChanged: (val) => setState(() => _isSwitched = val),
                    secondary: Icon(
                      Icons.palette,
                      color: _isSwitched ? accentBlue : primaryGreen,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 5. Bouton de réinitialisation
            ElevatedButton.icon(
              onPressed: () => _montrerDialogueReset(context),
              icon: const Icon(Icons.refresh),
              label: const Text('RÉINITIALISER', style: TextStyle(fontWeight: FontWeight.w900)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 0,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        backgroundColor: activeColor,
        foregroundColor: Colors.white,
        elevation: 6,
        child: const Icon(Icons.add, size: 28),
      ),
    );
  }

  void _montrerDialogueReset(BuildContext context) {
    showDialog<String>(
      context: context,
      builder: (BuildContext context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: Colors.redAccent, size: 28),
            SizedBox(width: 8),
            Text('Attention', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: const Text(
          'Voulez-vous vraiment remettre tous les paramètres à zéro ?',
          style: TextStyle(fontSize: 16),
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.pop(context, 'Cancel'),
            child: const Text('Annuler', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () {
              _reinitialiserTout();
              Navigator.pop(context, 'OK');
            },
            child: const Text('Confirmer'),
          ),
        ],
      ),
    );
  }
}
