import 'dart:math';
import 'package:flutter/material.dart';
import '../main.dart';

/// Classe métier du Chapitre 4 (p. 71-73) avec variable static et exceptions
class Calcul {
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
        _messageErreur = 'Saisissez deux valeurs numériques valides.';
        return;
      }

      try {
        num resultat = 0;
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
        }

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
      appBar: AppBar(title: const Text('Calculatrice Billetterie & Stats')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [RajaColors.vertFonce, RajaColors.vertRaja],
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: RajaColors.orEtoiles, width: 1.5),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    'Calcul.nbrOperation (static) : ${Calcul.nbrOperation}',
                    style: const TextStyle(
                      color: RajaColors.orEtoiles,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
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
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controllerA,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(labelText: 'Valeur A (ex: Prix ticket)'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: _controllerB,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(labelText: 'Valeur B (ex: Quantité)'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: ['+', '-', '×', '÷', '^']
                  .map(
                    (op) => ElevatedButton(
                  onPressed: () => _effectuerOperation(op),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 14,
                    ),
                  ),
                  child: Text(
                    op,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              )
                  .toList(),
            ),
            const SizedBox(height: 16),
            const Text(
              'Historique des opérations :',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: _historique.length,
                itemBuilder: (context, index) => Card(
                  child: ListTile(
                    leading: const Icon(Icons.history, color: RajaColors.vertRaja),
                    title: Text(
                      _historique[index],
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}