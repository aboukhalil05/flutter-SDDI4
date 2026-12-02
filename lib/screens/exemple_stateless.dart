import 'package:flutter/material.dart';
import '../main.dart';

class ExempleStateless extends StatelessWidget {
  final String titre;

  const ExempleStateless({
    super.key,
    this.titre = 'Identité du Club (Stateless)',
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(titre)),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: RajaColors.vertRaja, width: 2),
                ),
                child: Column(
                  children: [
                    Image.asset(
                      'assets/images/img_1.png',
                      height: 110,
                      errorBuilder: (_, _, _) => const Icon(
                        Icons.shield,
                        size: 90,
                        color: RajaColors.vertRaja,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      '★★★',
                      style: TextStyle(color: RajaColors.orEtoiles, fontSize: 22),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'نادي الرجاء الرياضي',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: RajaColors.vertRaja,
                        fontSize: 28,
                      ),
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.rtl,
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'RAJA CLUB ATHLETIC',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: RajaColors.vertFonce,
                        fontSize: 20,
                        letterSpacing: 1.2,
                      ),
                      textAlign: TextAlign.center,
                      textDirection: TextDirection.ltr,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: RajaColors.vertRaja,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_location_rounded, color: RajaColors.orEtoiles),
                    SizedBox(width: 10),
                    Text(
                      'Complexe Mohammed V • Casablanca',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'StatelessWidget : les informations historiques du club sont '
                    'immuables et ne nécessitent pas de setState().',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54, fontStyle: FontStyle.italic),
              ),
            ],
          ),
        ),
      ),
    );
  }
}