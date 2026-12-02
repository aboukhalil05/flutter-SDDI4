import 'package:flutter/material.dart';
import '../main.dart';

class TestLayoutsMulti extends StatelessWidget {
  const TestLayoutsMulti({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Layouts Multi-Enfants — Palmarès')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // 1. Stack + Positioned
          Stack(
            children: [
              Container(
                height: 100,
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [RajaColors.vertFonce, RajaColors.vertRaja],
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'PALMARÈS HISTORIQUE',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Widget Stack & Positioned',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 10,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: RajaColors.orEtoiles,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    '★★★ 1949',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          // 2. Row & Expanded
          Row(
            children: [
              Expanded(
                flex: 2,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  color: RajaColors.vertRaja,
                  child: const Text(
                    '13 Botola Pro (flex: 2)',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 1,
                child: Container(
                  padding: const EdgeInsets.all(12),
                  color: RajaColors.orEtoiles,
                  child: const Text(
                    '3 CAF (1)',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 18),

          // 3. Table
          Table(
            border: TableBorder.all(color: RajaColors.vertRaja),
            children: const [
              TableRow(
                decoration: BoxDecoration(color: Color(0x1F006B3F)),
                children: [
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Text('Compétition', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  Padding(
                    padding: EdgeInsets.all(10),
                    child: Text('Titres', style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              TableRow(
                children: [
                  Padding(padding: EdgeInsets.all(10), child: Text('Championnat du Maroc')),
                  Padding(padding: EdgeInsets.all(10), child: Text('13')),
                ],
              ),
              TableRow(
                children: [
                  Padding(padding: EdgeInsets.all(10), child: Text('Coupe du Trône')),
                  Padding(padding: EdgeInsets.all(10), child: Text('9')),
                ],
              ),
              TableRow(
                children: [
                  Padding(padding: EdgeInsets.all(10), child: Text('Ligue des Champions CAF')),
                  Padding(padding: EdgeInsets.all(10), child: Text('3')),
                ],
              ),
            ],
          ),

          const SizedBox(height: 18),

          // 4. GridView.count
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
            childAspectRatio: 1.3,
            children: [
              _buildGridItem(Icons.shield, '1949'),
              _buildGridItem(Icons.groups, 'Magana'),
              _buildGridItem(Icons.public, 'Mondial 2013'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGridItem(IconData icon, String text) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: RajaColors.vertRaja),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: RajaColors.vertRaja),
          const SizedBox(height: 4),
          Text(text, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
        ],
      ),
    );
  }
}