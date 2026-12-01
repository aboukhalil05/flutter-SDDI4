import 'package:flutter/material.dart';

class TestWidgetsMaterial extends StatefulWidget {
  const TestWidgetsMaterial({super.key});

  @override
  State<TestWidgetsMaterial> createState() => _TestWidgetsMaterialState();
}

class _TestWidgetsMaterialState extends State<TestWidgetsMaterial> {
  static const Color primaryGreen = Color(0xFF00C853);
  static const Color secondaryYellow = Color(0xFFFFD600);
  static const Color accentBlue = Color(0xFF2962FF);
  static const Color darkText = Color(0xFF1A1A1A);
  static const Color bgWhite = Color(0xFFF5F7FA);

  int _bottomIndex = 0;
  String _competitionChoisie = 'Botola Pro';
  String _posteRadio = 'Attaquant';
  DateTime _dateSelectionnee = DateTime.now();
  TimeOfDay _heureSelectionnee = TimeOfDay.now();

  final List<String> _competitions = [
    'Botola Pro',
    'Coupe du Trône',
    'Ligue des Champions',
    'Coupe CAF',
  ];

  Future<void> _choisirDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _dateSelectionnee,
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: primaryGreen,
              onPrimary: Colors.white,
              onSurface: darkText,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() => _dateSelectionnee = picked);
    }
  }

  Future<void> _choisirHeure() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _heureSelectionnee,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: accentBlue,
              onPrimary: Colors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() => _heureSelectionnee = picked);
    }
  }

  void _ouvrirSimpleDialog() {
    showDialog(
      context: context,
      builder: (ctx) => SimpleDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Choisir un stade', style: TextStyle(fontWeight: FontWeight.w900)),
        children: [
          SimpleDialogOption(
            onPressed: () => Navigator.pop(ctx, 'Stade Mohammed V'),
            child: const Row(
              children: [
                Icon(Icons.stadium_rounded, color: primaryGreen),
                SizedBox(width: 12),
                Text('Stade Mohammed V', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          SimpleDialogOption(
            onPressed: () => Navigator.pop(ctx, 'Stade Larbi Zaouli'),
            child: const Row(
              children: [
                Icon(Icons.sports_soccer_rounded, color: accentBlue),
                SizedBox(width: 12),
                Text('Stade Larbi Zaouli', style: TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: bgWhite,
        appBar: AppBar(
          title: const Text('Material UI', style: TextStyle(fontWeight: FontWeight.w900)),
          backgroundColor: primaryGreen,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 0,
          actions: [
            PopupMenuButton<String>(
              icon: const Icon(Icons.more_vert_rounded),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              onSelected: (val) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: darkText,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    content: Text('Action : $val', style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                );
              },
              itemBuilder: (context) => const [
                PopupMenuItem(value: 'Actualités', child: Text('📰 Actualités', style: TextStyle(fontWeight: FontWeight.bold))),
                PopupMenuItem(value: 'Billetterie', child: Text('🎫 Billetterie', style: TextStyle(fontWeight: FontWeight.bold))),
              ],
            ),
          ],
          bottom: const TabBar(
            indicatorColor: secondaryYellow,
            indicatorWeight: 4,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            labelStyle: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            tabs: [
              Tab(icon: Icon(Icons.touch_app_rounded), text: 'BOUTONS'),
              Tab(icon: Icon(Icons.event_note_rounded), text: 'DIALOGS'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // ONGLET 1 : Boutons
            ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(24),
              children: [
                const Text('Types de Boutons', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: darkText)),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryGreen,
                        foregroundColor: Colors.white,
                        elevation: 4,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      ),
                      child: const Text('Elevated', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    FilledButton(
                      onPressed: () {},
                      style: FilledButton.styleFrom(
                        backgroundColor: accentBlue.withValues(alpha: 0.1),
                        foregroundColor: accentBlue,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Filled Toner', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    OutlinedButton(
                      onPressed: () {},
                      style: OutlinedButton.styleFrom(
                        foregroundColor: darkText,
                        side: BorderSide(color: darkText.withValues(alpha: 0.2), width: 2),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Outlined', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    IconButton.filled(
                      onPressed: () {},
                      icon: const Icon(Icons.flight_takeoff_rounded),
                      style: IconButton.styleFrom(backgroundColor: secondaryYellow, foregroundColor: darkText),
                    ),
                  ],
                ),

                const Padding(padding: EdgeInsets.symmetric(vertical: 24), child: Divider()),

                // Dropdown
                const Text('Compétition (Dropdown)', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: darkText)),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<String>(
                      value: _competitionChoisie,
                      isExpanded: true,
                      icon: const Icon(Icons.keyboard_arrow_down_rounded, color: primaryGreen),
                      style: const TextStyle(fontWeight: FontWeight.bold, color: darkText, fontSize: 16),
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
                  ),
                ),

                const Padding(padding: EdgeInsets.symmetric(vertical: 24), child: Divider()),

                // Radio
                const Text('Poste (Radio)', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 18, color: darkText)),
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Column(
                    children: [
                      RadioListTile<String>(
                        title: const Text('Attaquant', style: TextStyle(fontWeight: FontWeight.bold)),
                        value: 'Attaquant',
                        groupValue: _posteRadio,
                        activeColor: primaryGreen,
                        onChanged: (val) => setState(() => _posteRadio = val!),
                      ),
                      RadioListTile<String>(
                        title: const Text('Milieu de terrain', style: TextStyle(fontWeight: FontWeight.bold)),
                        value: 'Milieu de terrain',
                        groupValue: _posteRadio,
                        activeColor: accentBlue,
                        onChanged: (val) => setState(() => _posteRadio = val!),
                      ),
                      RadioListTile<String>(
                        title: const Text('Défenseur / Gardien', style: TextStyle(fontWeight: FontWeight.bold)),
                        value: 'Défenseur / Gardien',
                        groupValue: _posteRadio,
                        activeColor: secondaryYellow,
                        onChanged: (val) => setState(() => _posteRadio = val!),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            // ONGLET 2 : Dialogs
            ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.all(24),
              children: [
                _buildActionCard(
                  icon: Icons.calendar_month_rounded,
                  color: primaryGreen,
                  title: 'Date du match',
                  subtitle: '${_dateSelectionnee.day}/${_dateSelectionnee.month}/${_dateSelectionnee.year}',
                  actionLabel: 'CHOISIR',
                  onTap: _choisirDate,
                ),
                const SizedBox(height: 16),
                _buildActionCard(
                  icon: Icons.access_time_rounded,
                  color: accentBlue,
                  title: 'Coup d\'envoi',
                  subtitle: _heureSelectionnee.format(context),
                  actionLabel: 'HEURE',
                  onTap: _choisirHeure,
                ),

                const Padding(padding: EdgeInsets.symmetric(vertical: 32), child: Divider()),

                ElevatedButton.icon(
                  onPressed: _ouvrirSimpleDialog,
                  icon: const Icon(Icons.list_alt_rounded),
                  label: const Text('SimpleDialog', style: TextStyle(fontWeight: FontWeight.w900)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: darkText,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 2,
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () => showDialog(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                      title: const Row(
                        children: [
                          Icon(Icons.warning_amber_rounded, color: secondaryYellow, size: 28),
                          SizedBox(width: 8),
                          Text('Alerte Material', style: TextStyle(fontWeight: FontWeight.bold)),
                        ],
                      ),
                      content: Text(
                        'Compétition : $_competitionChoisie\nPoste : $_posteRadio',
                        style: const TextStyle(height: 1.5, fontSize: 16),
                      ),
                      actions: [
                        FilledButton(
                          onPressed: () => Navigator.pop(ctx),
                          style: FilledButton.styleFrom(
                            backgroundColor: darkText,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          child: const Text('OK'),
                        ),
                      ],
                    ),
                  ),
                  icon: const Icon(Icons.notifications_active_rounded),
                  label: const Text('AlertDialog', style: TextStyle(fontWeight: FontWeight.w900)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: darkText,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    elevation: 4,
                  ),
                ),
              ],
            ),
          ],
        ),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 20)],
          ),
          child: ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            child: BottomNavigationBar(
              currentIndex: _bottomIndex,
              selectedItemColor: primaryGreen,
              unselectedItemColor: Colors.grey,
              selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
              onTap: (index) => setState(() => _bottomIndex = index),
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
                BottomNavigationBarItem(icon: Icon(Icons.business_rounded), label: 'Club'),
                BottomNavigationBarItem(icon: Icon(Icons.school_rounded), label: 'Académie'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActionCard({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required String actionLabel,
    required VoidCallback onTap,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(color: color.withValues(alpha: 0.1), blurRadius: 10, offset: const Offset(0, 4)),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: color.withValues(alpha: 0.15), shape: BoxShape.circle),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: darkText.withValues(alpha: 0.6), fontSize: 13)),
                const SizedBox(height: 4),
                Text(subtitle, style: const TextStyle(fontWeight: FontWeight.w900, color: darkText, fontSize: 16)),
              ],
            ),
          ),
          FilledButton.tonal(
            onPressed: onTap,
            style: FilledButton.styleFrom(
              backgroundColor: color.withValues(alpha: 0.1),
              foregroundColor: color,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(actionLabel, style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }
}
