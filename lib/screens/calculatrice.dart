import 'dart:math';
import 'package:flutter/material.dart';

/// Classe métier inspirée directement du Chapitre 4 (p. 71-73)
class Calcul {
  // Variable statique partagée pour compter le nombre total d'opérations
  static int nbrOperation = 0;

  double somme(double a, double b) {
    nbrOperation++;
    return a + b;
  }

  double soustraction(double a, double b) {
    nbrOperation++;
    return a - b;
  }

  double multiplication(double a, double b) {
    nbrOperation++;
    return a * b;
  }

  double division(double a, double b) {
    // Gestion d'exception en Dart (Chapitre 4, p. 77)
    if (b == 0) {
      throw Exception('Division par zéro impossible !');
    }
    nbrOperation++;
    return a / b;
  }

  num puissance(double a, double n) {
    nbrOperation++;
    return pow(a, n);
  }
}

class CalculatriceScreen extends StatefulWidget {
  const CalculatriceScreen({super.key});

  @override
  State<CalculatriceScreen> createState() => _CalculatriceScreenState();
}

class _CalculatriceScreenState extends State<CalculatriceScreen> {
  final TextEditingController _controllerA = TextEditingController();
  final TextEditingController _controllerB = TextEditingController();

  // Instanciation de la classe Calcul
  final Calcul _calcul = Calcul();

  String _resultatAffiche = '0';
  String _messageErreur = '';
  final List<String> _historique = [];

  void _effectuerOperation(String operateur) {
    setState(() {
      _messageErreur = '';

      final double? a = double.tryParse(_controllerA.text.replaceAll(',', '.'));
      final double? b = double.tryParse(_controllerB.text.replaceAll(',', '.'));

      if (a == null || b == null) {
        _messageErreur = 'Veuillez saisir deux nombres valides.';
        return;
      }

      try {
        num resultat = 0;

        // Instruction switch-case (Chapitre 4, p. 61)
        switch (operateur) {
          case '+':
            resultat = _calcul.somme(a, b);
            break;
          case '-':
            resultat = _calcul.soustraction(a, b);
            break;
          case '×':
            resultat = _calcul.multiplication(a, b);
            break;
          case '÷':
            resultat = _calcul.division(a, b);
            break;
          case '^':
            resultat = _calcul.puissance(a, b);
            break;
          default:
            throw Exception('Opérateur inconnu');
        }

        // Formatage propre du résultat
        _resultatAffiche = resultat is double && resultat % 1 != 0
            ? resultat.toStringAsFixed(2)
            : resultat.toString();

        _historique.insert(0, '$a $operateur $b = $_resultatAffiche');
      } catch (e) {
        _messageErreur = e.toString().replaceFirst('Exception: ', '');
      }
    });
  }

  @override
  void dispose() {
    _controllerA.dispose();
    _controllerB.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculatrice (POO Dart)'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Écran d'affichage du résultat (Container + BoxDecoration)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade900,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Opérations effectuées (static) : ${Calcul.nbrOperation}',
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _resultatAffiche,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (_messageErreur.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(
                        _messageErreur,
                        style: const TextStyle(
                          color: Colors.amberAccent,
                          fontSize: 13,
                        ),
                      ),
                    ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Champs de saisie côte à côte (Row + Expanded, Chapitre 5)
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controllerA,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                      signed: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Nombre A',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _controllerB,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                      signed: true,
                    ),
                    decoration: const InputDecoration(
                      labelText: 'Nombre B',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Rangée de boutons d'opérations
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildOpButton('+'),
                _buildOpButton('-'),
                _buildOpButton('×'),
                _buildOpButton('÷'),
                _buildOpButton('^'),
              ],
            ),

            const SizedBox(height: 20),
            const Text(
              'Historique des calculs (List<String>) :',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            const SizedBox(height: 8),

            // Liste dynamique des résultats (Expanded + ListView)
            Expanded(
              child: _historique.isEmpty
                  ? const Center(
                child: Text(
                  'Aucun calcul effectué pour le moment.',
                  style: TextStyle(color: Colors.grey),
                ),
              )
                  : ListView.builder(
                itemCount: _historique.length,
                itemBuilder: (context, index) {
                  return Card(
                    child: ListTile(
                      leading: const Icon(
                        Icons.history,
                        color: Colors.deepPurple,
                      ),
                      title: Text(
                        _historique[index],
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOpButton(String symbole) {
    return ElevatedButton(
      onPressed: () => _effectuerOperation(symbole),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Text(
        symbole,
        style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
      ),
    );
  }
}