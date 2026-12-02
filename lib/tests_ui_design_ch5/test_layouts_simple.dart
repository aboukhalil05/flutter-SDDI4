import 'package:flutter/material.dart';
import '../main.dart';

class TestLayoutsSimple extends StatefulWidget {
  const TestLayoutsSimple({super.key});

  @override
  State<TestLayoutsSimple> createState() => _TestLayoutsSimpleState();
}

class _TestLayoutsSimpleState extends State<TestLayoutsSimple> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Layouts 1 Enfant — Raja CA')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 0, label: Text('Center')),
                ButtonSegment(value: 1, label: Text('Padding')),
                ButtonSegment(value: 2, label: Text('Align')),
                ButtonSegment(value: 3, label: Text('Container')),
              ],
              selected: {_index},
              onSelectionChanged: (s) => setState(() => _index = s.first),
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.all(16),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: RajaColors.vertRaja, width: 1.5),
                borderRadius: BorderRadius.circular(14),
              ),
              child: _buildDemo(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDemo() {
    switch (_index) {
      case 0:
        return const Center(
          child: Text(
            'Center : Dima Raja au centre de l\'écran',
            style: TextStyle(
              color: RajaColors.vertRaja,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        );
      case 1:
        return const Padding(
          padding: EdgeInsets.all(28.0),
          child: Text(
            'Padding : Marge intérieure EdgeInsets.all(28)',
            style: TextStyle(
              color: RajaColors.vertFonce,
              fontStyle: FontStyle.italic,
              fontSize: 18,
            ),
          ),
        );
      case 2:
        return const Align(
          alignment: FractionalOffset(0.15, 0.2),
          child: Chip(
            backgroundColor: RajaColors.vertRaja,
            label: Text(
              'Align : FractionalOffset(0.15, 0.2)',
              style: TextStyle(color: Colors.white),
            ),
          ),
        );
      default:
        return Center(
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [RajaColors.vertFonce, RajaColors.vertRaja],
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: RajaColors.orEtoiles, width: 2),
            ),
            child: const Text(
              'Container + BoxDecoration\nCharte Raja Club Athletic',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
        );
    }
  }
}