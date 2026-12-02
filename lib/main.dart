import 'package:flutter/material.dart';
import 'screens/home_menu.dart';
import 'screens/exemple_stateless.dart';
import 'screens/exemple_stateful.dart';
import 'screens/calculatrice.dart';
import 'communication_ch6/saisie_supporter.dart';
import 'tests_images_ch5/test_image_asset.dart';
import 'tests_images_ch5/test_image_network.dart';
import 'tests_images_ch5/test_image_file.dart';
import 'tests_images_ch5/test_image_memory.dart';
import 'tests_images_ch5/test_video_asset.dart';
import 'tests_ui_design_ch5/test_widgets_basiques.dart';
import 'tests_ui_design_ch5/test_widgets_material.dart';
import 'tests_ui_design_ch5/test_layouts_simple.dart';
import 'tests_ui_design_ch5/test_layouts_multi.dart';

void main() {
  runApp(const RajaClubApp());
}

/// Palette officielle Raja Club Athletic partagée dans toute l'application
class RajaColors {
  static const Color vertRaja = Color(0xFF006B3F);
  static const Color vertFonce = Color(0xFF004225);
  static const Color fondClair = Color(0xFFF3F8F5);
  static const Color orEtoiles = Color(0xFFF5B800);
}

class RajaClubApp extends StatelessWidget {
  const RajaClubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Raja Club Athletic - Projet Flutter',
      // Charte UI/UX globale appliquée à tous les écrans
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: RajaColors.fondClair,
        colorScheme: ColorScheme.fromSeed(
          seedColor: RajaColors.vertRaja,
          primary: RajaColors.vertRaja,
          secondary: RajaColors.orEtoiles,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: RajaColors.vertRaja,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 2,
          titleTextStyle: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: RajaColors.vertRaja,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: RajaColors.vertRaja, width: 2),
          ),
        ),
      ),
      // Routage Statique (Named Routes - Chapitre 6)
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeMenu(),
        '/stateless': (context) => const ExempleStateless(),
        '/stateful': (context) => const ExempleStateful(),
        '/calculatrice': (context) => const CalculatriceScreen(),
        '/communication': (context) => const SaisieSupporterScreen(),
        '/images_menu': (context) => const MenuImagesCh5(),
        '/img_asset': (context) => const TestImageAsset(),
        '/img_network': (context) => const TestImageNetwork(),
        '/img_file': (context) => const TestImageFile(),
        '/img_memory': (context) => const TestImageMemory(),
        '/video_asset': (context) => const TestVideoAsset(),
        '/ui_design_menu': (context) => const MenuUiDesignCh5(),
        '/ui_basiques': (context) => const TestWidgetsBasiques(),
        '/ui_material': (context) => const TestWidgetsMaterial(),
        '/ui_layouts_simple': (context) => const TestLayoutsSimple(),
        '/ui_layouts_multi': (context) => const TestLayoutsMulti(),
      },
    );
  }
}

class MenuImagesCh5 extends StatelessWidget {
  const MenuImagesCh5({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Médias & Images - Raja CA')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildItem(
            context,
            icon: Icons.shield,
            title: '1. Image.asset — Écusson du Club',
            subtitle: 'Chargement depuis assets/images/img.png',
            route: '/img_asset',
          ),
          _buildItem(
            context,
            icon: Icons.stadium,
            title: '2. Image.network — Curva Sud Magana',
            subtitle: 'Chargement direct depuis le réseau Internet',
            route: '/img_network',
          ),
          _buildItem(
            context,
            icon: Icons.photo_library,
            title: '3. Image.file — Galerie Mobile / Émulateur',
            subtitle: 'Importer une photo depuis le stockage de l\'appareil',
            route: '/img_file',
          ),
          _buildItem(
            context,
            icon: Icons.memory,
            title: '4. Image.memory — Mémoire RAM (Uint8List)',
            subtitle: 'Décodage d\'octets bruts en mémoire vive',
            route: '/img_memory',
          ),
          _buildItem(
            context,
            icon: Icons.video_library,
            title: '5. Vidéo (video_player)',
            subtitle: 'Lecture d\'une vidéo depuis les assets',
            route: '/video_asset',
          ),
        ],
      ),
    );
  }

  Widget _buildItem(
      BuildContext context, {
        required IconData icon,
        required String title,
        required String subtitle,
        required String route,
      }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0x1F006B3F),
          child: Icon(icon, color: RajaColors.vertRaja),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => Navigator.pushNamed(context, route),
      ),
    );
  }
}

class MenuUiDesignCh5 extends StatelessWidget {
  const MenuUiDesignCh5({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('UI Design & Layouts (Android)')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildItem(
            context,
            icon: Icons.text_fields,
            title: '1. Widgets Basiques',
            subtitle: 'Text (Arabe RTL / Français LTR) & Icon',
            route: '/ui_basiques',
          ),
          _buildItem(
            context,
            icon: Icons.android,
            title: '2. Widgets Material (Android)',
            subtitle: 'TabBar, BottomNav, Dropdown, Radio, Pickers & Dialogs',
            route: '/ui_material',
          ),
          _buildItem(
            context,
            icon: Icons.crop_square,
            title: '3. Layouts à 1 seul enfant',
            subtitle: 'Center, Padding, Align & Container',
            route: '/ui_layouts_simple',
          ),
          _buildItem(
            context,
            icon: Icons.view_quilt,
            title: '4. Layouts Multi-Enfants',
            subtitle: 'Stack, Row, Expanded, Table, GridView & ListView',
            route: '/ui_layouts_multi',
          ),
        ],
      ),
    );
  }

  Widget _buildItem(
      BuildContext context, {
        required IconData icon,
        required String title,
        required String subtitle,
        required String route,
      }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0x1F006B3F),
          child: Icon(icon, color: RajaColors.vertRaja),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () => Navigator.pushNamed(context, route),
      ),
    );
  }
}