import 'package:flutter/material.dart';

class ExempleStateful extends StatefulWidget {
  final String title;

  const ExempleStateful({
    super.key,
    this.title = 'StatefulWidget & Widgets Material',
  });

  @override
  State<ExempleStateful> createState() => _ExempleStatefulState();
}

class _ExempleStatefulState extends State<ExempleStateful> {
  // Variables d'état (modifiées via setState)
  int _counter = 0;
  String _nomUtilisateur = '';
  bool _estCoche = false;
  bool _isSwitched = false;
  double _currentSliderValue = 40.0;

  final TextEditingController _nameController = TextEditingController();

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
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: _isSwitched ? Colors.orange : Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Exemple du Compteur (Chapitre 2, p. 33)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _isSwitched ? Colors.orange.shade50 : Colors.teal.shade50,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: _isSwitched ? Colors.orange : Colors.teal,
                ),
              ),
              child: Column(
                children: [
                  Text(
                    _nomUtilisateur.isEmpty
                        ? 'Vous avez incrémenté le compteur :'
                        : 'Bonjour $_nomUtilisateur, compteur :',
                    style: const TextStyle(fontSize: 16),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '$_counter',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: _isSwitched ? Colors.deepOrange : Colors.teal,
                    ),
                  ),
                  const Text('fois'),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // 2. TextField (Chapitre 5, p. 87)
            TextField(
              controller: _nameController,
              maxLength: 15,
              style: const TextStyle(fontWeight: FontWeight.bold),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Taper votre nom',
                labelText: 'Nom étudiant',
                prefixIcon: Icon(Icons.person),
              ),
              onChanged: (valeur) {
                setState(() {
                  _nomUtilisateur = valeur;
                });
              },
            ),

            const SizedBox(height: 8),

            // 3. Slider pilotant la taille de l'icône Avion (Chapitre 5, p. 87 & 89)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    Text(
                      'Taille de l\'avion (Slider) : ${_currentSliderValue.round()} px',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 8),
                    Icon(
                      Icons.airplanemode_on,
                      size: _currentSliderValue,
                      color: _isSwitched ? Colors.deepOrange : Colors.teal,
                    ),
                    Slider(
                      value: _currentSliderValue,
                      min: 20,
                      max: 100,
                      divisions: 8,
                      label: _currentSliderValue.round().toString(),
                      onChanged: (double value) {
                        setState(() {
                          _currentSliderValue = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 8),

            // 4. Checkbox & Switch (Chapitre 5, p. 88)
            Card(
              child: Column(
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: _estCoche,
                        onChanged: (value) {
                          setState(() {
                            _estCoche = value ?? false;
                          });
                        },
                      ),
                      Text(
                        _estCoche ? 'Case cochée (true)' : 'Case décochée (false)',
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const SizedBox(width: 8),
                      Switch(
                        value: _isSwitched,
                        activeTrackColor: Colors.yellow,
                        activeThumbColor: Colors.orangeAccent,
                        onChanged: (value) {
                          setState(() {
                            _isSwitched = value;
                          });
                        },
                      ),
                      const Text('Changer la couleur du thème (Switch)'),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // 5. AlertDialog (Chapitre 5, p. 88)
            TextButton.icon(
              icon: const Icon(Icons.refresh),
              label: const Text('Réinitialiser (Show AlertDialog)'),
              onPressed: () => showDialog<String>(
                context: context,
                builder: (BuildContext context) => AlertDialog(
                  title: const Text('Confirmation'),
                  content: const Text(
                    'Voulez-vous remettre le compteur et les widgets à zéro ?',
                  ),
                  actions: <Widget>[
                    TextButton(
                      onPressed: () => Navigator.pop(context, 'Cancel'),
                      child: const Text('Annuler'),
                    ),
                    TextButton(
                      onPressed: () {
                        _reinitialiserTout();
                        Navigator.pop(context, 'OK');
                      },
                      child: const Text('OK'),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        backgroundColor: _isSwitched ? Colors.deepOrange : Colors.teal,
        foregroundColor: Colors.white,
        child: const Icon(Icons.add),
      ),
    );
  }
}