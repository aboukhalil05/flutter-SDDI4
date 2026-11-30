import 'package:flutter/material.dart';
import 'screens/home_menu.dart';
import 'screens/exemple_stateless.dart';
import 'screens/exemple_stateful.dart';
import 'screens/calculatrice.dart';
import 'tests_images_ch5/test_image_asset.dart';
import 'tests_images_ch5/test_image_network.dart';
import 'tests_images_ch5/test_image_file.dart';
import 'tests_images_ch5/test_image_memory.dart';
import 'tests_ui_design_ch5/test_widgets_basiques.dart';
import 'tests_ui_design_ch5/test_widgets_material.dart';
import 'tests_ui_design_ch5/test_widgets_cupertino.dart';
import 'tests_ui_design_ch5/test_layouts_simple.dart';
import 'tests_ui_design_ch5/test_layouts_multi.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Projet Cours Flutter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF006B3F)),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        // Écrans principaux (lib/screens/)
        '/': (context) => const HomeMenu(),
        '/stateless': (context) => const ExempleStateless(),
        '/stateful': (context) => const ExempleStateful(),
        '/calculatrice': (context) => const CalculatriceScreen(),

        // Atelier Images (lib/tests_images_ch5/)
        '/images_menu': (context) => const MenuImagesCh5(),
        '/img_asset': (context) => const TestImageAsset(),
        '/img_network': (context) => const TestImageNetwork(),
        '/img_file': (context) => const TestImageFile(),
        '/img_memory': (context) => const TestImageMemory(),

        // Atelier UI Design & Layouts (lib/tests_ui_design_ch5/)
        '/ui_design_menu': (context) => const MenuUiDesignCh5(),
        '/ui_basiques': (context) => const TestWidgetsBasiques(),
        '/ui_material': (context) => const TestWidgetsMaterial(),
        '/ui_cupertino': (context) => const TestWidgetsCupertino(),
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
    const vertRaja = Color(0xFF006B3F);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tests Images - Raja CA'),
        backgroundColor: vertRaja,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const Icon(Icons.folder_special, color: vertRaja),
            title: const Text('1. Image.asset'),
            subtitle: const Text('Depuis assets/images/img.png'),
            onTap: () => Navigator.pushNamed(context, '/img_asset'),
          ),
          ListTile(
            leading: const Icon(Icons.public, color: vertRaja),
            title: const Text('2. Image.network'),
            subtitle: const Text('Depuis une URL Internet'),
            onTap: () => Navigator.pushNamed(context, '/img_network'),
          ),
          ListTile(
            leading: const Icon(Icons.sd_storage, color: vertRaja),
            title: const Text('3. Image.file'),
            subtitle: const Text('Depuis le système de fichiers (dart:io)'),
            onTap: () => Navigator.pushNamed(context, '/img_file'),
          ),
          ListTile(
            leading: const Icon(Icons.memory, color: vertRaja),
            title: const Text('4. Image.memory'),
            subtitle: const Text('Depuis un tableau d\'octets Uint8List'),
            onTap: () => Navigator.pushNamed(context, '/img_memory'),
          ),
        ],
      ),
    );
  }
}

class MenuUiDesignCh5 extends StatelessWidget {
  const MenuUiDesignCh5({super.key});

  @override
  Widget build(BuildContext context) {
    const vertRaja = Color(0xFF006B3F);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catalogue UI Design & Layouts'),
        backgroundColor: vertRaja,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const Icon(Icons.text_fields, color: vertRaja),
            title: const Text('1. Widgets Basiques'),
            subtitle: const Text('Text (RTL/LTR, TextStyle) & Icon'),
            onTap: () => Navigator.pushNamed(context, '/ui_basiques'),
          ),
          ListTile(
            leading: const Icon(Icons.android, color: vertRaja),
            title: const Text('2. Widgets Material (Android)'),
            subtitle: const Text('TabBar, BottomNav, Dropdown, Radio, Pickers & Dialogs'),
            onTap: () => Navigator.pushNamed(context, '/ui_material'),
          ),
          ListTile(
            leading: const Icon(Icons.phone_iphone, color: vertRaja),
            title: const Text('3. Widgets Cupertino (iOS)'),
            subtitle: const Text('CupertinoButton, Slider, Switch, Alert & ActionSheet'),
            onTap: () => Navigator.pushNamed(context, '/ui_cupertino'),
          ),
          ListTile(
            leading: const Icon(Icons.crop_square, color: vertRaja),
            title: const Text('4. Layouts à 1 seul enfant'),
            subtitle: const Text('Center, Padding, Align & Container'),
            onTap: () => Navigator.pushNamed(context, '/ui_layouts_simple'),
          ),
          ListTile(
            leading: const Icon(Icons.view_quilt, color: vertRaja),
            title: const Text('5. Layouts Multi-Enfants & Route Dynamique'),
            subtitle: const Text('Stack, Row, Expanded, Table, GridView & ListView'),
            onTap: () => Navigator.pushNamed(context, '/ui_layouts_multi'),
          ),
        ],
      ),
    );
  }
}