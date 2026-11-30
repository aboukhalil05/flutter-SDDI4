import 'package:flutter/material.dart';

class TestWidgetsMaterial extends StatefulWidget {
  const TestWidgetsMaterial({super.key});

  @override
  State<TestWidgetsMaterial> createState() => _TestWidgetsMaterialState();
}

class _TestWidgetsMaterialState extends State<TestWidgetsMaterial> {
  static const Color vertRaja = Color(0xFF006B3F);

  int _bottomIndex = 0;
  String _competitionChoisie = 'Botola Pro';
  String _posteRadio = 'Attaquant';
  DateTime _dateSelectionnee = DateTime.now();
  TimeOfDay _heureSelectionnee = TimeOfDay.now();

  final List<String> _competitions = [
    'Botola Pro',
    'Coupe du Trône',
    'Ligue des Champions CAF',
    'Coupe de la Confédération',
  ];

  // Date Picker (Chapitre 5, p. 88)
  Future<void> _choisirDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _dateSelectionnee,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() => _dateSelectionnee = picked);
    }
  }

  // Time Picker (Chapitre 5, p. 88)
  Future<void> _choisirHeure() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _heureSelectionnee,
    );
    if (picked != null) {
      setState(() => _heureSelectionnee = picked);
    }
  }

  // SimpleDialog (Chapitre 5, p. 88)
  void _ouvrirSimpleDialog() {
    showDialog(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: const Text('Choisir un stade (SimpleDialog)'),
        children: [
          SimpleDialogOption(
            onPressed: () => Navigator.pop(ctx, 'Stade Mohammed V'),
            child: const Text('🏟️ Stade Mohammed V (Casablanca)'),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(ctx, 'Stade Larbi Zaouli'),
            child: const Text('⚽ Stade Larbi Zaouli'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // DefaultTabController + TabBar + TabBarView (Chapitre 5, p. 86)
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Widgets Material (Android)'),
          backgroundColor: vertRaja,
          foregroundColor: Colors.white,
          actions: [
            // PopupMenuButton (Chapitre 5, p. 87)
            PopupMenuButton<String>(
              onSelected: (val) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Option sélectionnée : $val')),
                );
              },
              itemBuilder: (context) => const [
                PopupMenuItem(value: 'Actualités', child: Text('Actualités')),
                PopupMenuItem(value: 'Billetterie', child: Text('Billetterie')),
              ],
            ),
          ],
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.touch_app), text: 'Boutons & Choix'),
              Tab(icon: Icon(Icons.event_note), text: 'Pickers & Dialogs'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // ONGLET 1 : Boutons, DropdownButton & Radio
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                const Text(
                  'Boutons Material :',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: vertRaja,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text('ElevatedButton'),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text('TextButton'),
                    ),
                    IconButton(
                      icon: const Icon(Icons.airplanemode_on, color: vertRaja),
                      tooltip: 'IconButton',
                      onPressed: () {},
                    ),
                  ],
                ),
                const Divider(height: 28),

                // DropdownButton (Chapitre 5, p. 87)
                const Text(
                  'DropdownButton (Compétition) :',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                DropdownButton<String>(
                  value: _competitionChoisie,
                  isExpanded: true,
                  items: _competitions.map((String item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: Text(item),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _competitionChoisie = val);
                  },
                ),
                const Divider(height: 28),

                // Radio Buttons (Chapitre 5, p. 88)
                const Text(
                  'Radio (Poste favori) :',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                RadioGroup<String>(
                  groupValue: _posteRadio,
                  onChanged: (val) {
                    if (val != null) setState(() => _posteRadio = val);
                  },
                  child: const Column(
                    children: [
                      RadioListTile<String>(
                        title: Text('Attaquant'),
                        value: 'Attaquant',
                        activeColor: vertRaja,
                      ),
                      RadioListTile<String>(
                        title: Text('Milieu de terrain'),
                        value: 'Milieu de terrain',
                        activeColor: vertRaja,
                      ),
                      RadioListTile<String>(
                        title: Text('Défenseur / Gardien'),
                        value: 'Défenseur / Gardien',
                        activeColor: vertRaja,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // ONGLET 2 : DatePicker, TimePicker, SimpleDialog & AlertDialog
            ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ListTile(
                  leading: const Icon(Icons.calendar_today, color: vertRaja),
                  title: const Text('Date du prochain match'),
                  subtitle: Text(
                    '${_dateSelectionnee.day}/${_dateSelectionnee.month}/${_dateSelectionnee.year}',
                  ),
                  trailing: ElevatedButton(
                    onPressed: _choisirDate,
                    child: const Text('DatePicker'),
                  ),
                ),
                ListTile(
                  leading: const Icon(Icons.access_time, color: vertRaja),
                  title: const Text('Heure du coup d\'envoi'),
                  subtitle: Text(_heureSelectionnee.format(context)),
                  trailing: ElevatedButton(
                    onPressed: _choisirHeure,
                    child: const Text('TimePicker'),
                  ),
                ),
                const Divider(height: 28),
                ElevatedButton.icon(
                  onPressed: _ouvrirSimpleDialog,
                  icon: const Icon(Icons.list_alt),
                  label: const Text('Afficher SimpleDialog'),
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  icon: const Icon(Icons.warning_amber_rounded),
                  label: const Text('Afficher AlertDialog'),
                  onPressed: () => showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('AlertDialog Material'),
                      content: Text(
                        'Compétition : $_competitionChoisie\nPoste :$_posteRadio',
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(ctx),
                          child: const Text('Fermer'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        // BottomNavigationBar (Chapitre 5, p. 85)
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _bottomIndex,
          selectedItemColor: vertRaja,
          onTap: (index) => setState(() => _bottomIndex = index),
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.business), label: 'Club'),
            BottomNavigationBarItem(icon: Icon(Icons.school), label: 'Académie'),
          ],
        ),
      ),
    );
  }
}