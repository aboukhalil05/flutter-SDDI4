import 'dart:math';
import 'package:flutter/material.dart';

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

  // Couleurs créatives
  static const Color primaryGreen = Color(0xFF00C853);
  static const Color secondaryYellow = Color(0xFFFFD600);
  static const Color bgWhite = Color(0xFFF5F7FA);
  static const Color darkText = Color(0xFF1A1A1A);

  void _effectuerOperation(String operateur) {
    setState(() {
      _messageErreur = '';
      final double? a = double.tryParse(_controllerA.text.replaceAll(',', '.'));
      final double? b = double.tryParse(_controllerB.text.replaceAll(',', '.'));

      if (a == null || b == null) {
        _messageErreur = 'Saisie invalide.';
        return;
      }

      try {
        num resultat = 0;
        switch (operateur) {
          case '+': resultat = _calcul.somme(a, b); break;
          case '-': resultat = _calcul.soustraction(a, b); break;
          case '×': resultat = _calcul.multiplication(a, b); break;
          case '÷': resultat = _calcul.division(a, b); break;
          case '^': resultat = _calcul.puissance(a, b); break;
          default: throw Exception('Opérateur inconnu');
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
      backgroundColor: bgWhite,
      appBar: AppBar(
        title: const Text(
          'Calculatrice Créative',
          style: TextStyle(fontWeight: FontWeight.w800, color: darkText),
        ),
        backgroundColor: secondaryYellow,
        centerTitle: true,
        elevation: 0,
        iconTheme: const IconThemeData(color: darkText),
      ),
      body: Column(
        children: [
          // En-tête / Écran de résultat
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 30),
            decoration: const BoxDecoration(
              color: secondaryYellow,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(40)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Opérations : ${Calcul.nbrOperation}',
                      style: const TextStyle(color: darkText, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  _resultatAffiche,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    color: darkText,
                    fontSize: 56,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                if (_messageErreur.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      _messageErreur,
                      textAlign: TextAlign.right,
                      style: const TextStyle(
                        color: Colors.redAccent,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  // Champs de saisie
                  Row(
                    children: [
                      Expanded(
                        child: _buildTextField(_controllerA, 'Nombre A'),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: _buildTextField(_controllerB, 'Nombre B'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Boutons d'opération
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildOpButton('+'),
                      _buildOpButton('-'),
                      _buildOpButton('×'),
                      _buildOpButton('÷'),
                      _buildOpButton('^'),
                    ],
                  ),

                  const SizedBox(height: 30),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Historique',
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                        color: darkText,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Historique
                  Expanded(
                    child: _historique.isEmpty
                        ? Center(
                            child: Icon(
                              Icons.history_toggle_off,
                              size: 64,
                              color: primaryGreen.withValues(alpha: 0.2),
                            ),
                          )
                        : ListView.separated(
                            physics: const BouncingScrollPhysics(),
                            itemCount: _historique.length,
                            separatorBuilder: (context, index) => const SizedBox(height: 8),
                            itemBuilder: (context, index) {
                              return Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withValues(alpha: 0.05),
                                      blurRadius: 10,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.check_circle, color: primaryGreen, size: 20),
                                    const SizedBox(width: 12),
                                    Text(
                                      _historique[index],
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                        color: darkText,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, color: darkText),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: primaryGreen.withValues(alpha: 0.8), fontWeight: FontWeight.bold),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: primaryGreen, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),
    );
  }

  Widget _buildOpButton(String symbole) {
    return InkWell(
      onTap: () => _effectuerOperation(symbole),
      borderRadius: BorderRadius.circular(16),
      child: Ink(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: primaryGreen,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: primaryGreen.withValues(alpha: 0.4),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Text(
          symbole,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
