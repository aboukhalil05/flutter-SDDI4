import 'package:flutter/material.dart';
import '../main.dart';

class AffichageCarteRajaScreen extends StatelessWidget {
  final String nom;
  final String prenom;
  final String tribune;
  final String numeroMaillot;
  final String joueurFavori;

  const AffichageCarteRajaScreen({
    super.key,
    required this.nom,
    required this.prenom,
    required this.tribune,
    required this.numeroMaillot,
    required this.joueurFavori,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fichier 2 : Carte Officielle RCA')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              // Carte d'adhérent style VIP Raja Club Athletic
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [RajaColors.vertFonce, RajaColors.vertRaja],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: RajaColors.orEtoiles, width: 2.5),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x4D004225),
                      blurRadius: 15,
                      offset: Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // En-tête de la carte avec logo et 3 étoiles
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.white,
                              radius: 24,
                              child: Padding(
                                padding: const EdgeInsets.all(4.0),
                                child: Image.asset(
                                  'assets/images/img_1.png',
                                  errorBuilder: (_, _, _) => const Icon(
                                    Icons.shield,
                                    color: RajaColors.vertRaja,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'RAJA CLUB ATHLETIC',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                                Text(
                                  'CARTE SUPPORTER OFFICIELLE',
                                  style: TextStyle(
                                    color: RajaColors.orEtoiles,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const Text(
                          '★★★',
                          style: TextStyle(
                            color: RajaColors.orEtoiles,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),

                    const Divider(color: Colors.white24, height: 28),

                    // Identité reçue depuis le Fichier 1
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'TITULAIRE',
                                style: TextStyle(color: Colors.white60, fontSize: 11),
                              ),
                              Text(
                                '$prenom $nom',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: RajaColors.orEtoiles,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '#$numeroMaillot',
                            style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    _buildInfoRow(Icons.stadium, 'Tribune', tribune),
                    const SizedBox(height: 8),
                    _buildInfoRow(Icons.star, 'Idole', joueurFavori),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.edit),
                label: const Text('Modifier mes données (Retour Fichier 1)'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: RajaColors.orEtoiles, size: 18),
        const SizedBox(width: 8),
        Text(
          '$label : ',
          style: const TextStyle(color: Colors.white70, fontSize: 13),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ),
      ],
    );
  }
}