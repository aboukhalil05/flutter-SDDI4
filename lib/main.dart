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
    // Thème global créatif
    const primaryGreen = Color(0xFF00C853);
    const accentBlue = Color(0xFF2962FF);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Projet Cours Flutter - Creative',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto', // Ou une autre police si disponible
        colorScheme: ColorScheme.fromSeed(
          seedColor: primaryGreen,
          primary: primaryGreen,
          secondary: accentBlue,
          surface: const Color(0xFFF5F7FA),
        ),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor: primaryGreen,
          foregroundColor: Colors.white,
          titleTextStyle: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.0,
          ),
        ),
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

// Les menus secondaires peuvent rester dans main.dart ou être extraits.
// Je leur donne aussi le style créatif.

class MenuImagesCh5 extends StatelessWidget {
  const MenuImagesCh5({super.key});

  @override
  Widget build(BuildContext context) {
    const primaryGreen = Color(0xFF00C853);
    const darkText = Color(0xFF1A1A1A);
    const bgWhite = Color(0xFFF5F7FA);

    return Scaffold(
      backgroundColor: bgWhite,
      appBar: AppBar(
        title: const Text('Tests Images'),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        children: [
          _buildCreativeTile(context, '1. Image.asset', 'Depuis assets/images/img.png', Icons.folder_special, primaryGreen, '/img_asset'),
          _buildCreativeTile(context, '2. Image.network', 'Depuis une URL Internet', Icons.public, primaryGreen, '/img_network'),
          _buildCreativeTile(context, '3. Image.file', 'Depuis le système de fichiers', Icons.sd_storage, primaryGreen, '/img_file'),
          _buildCreativeTile(context, '4. Image.memory', 'Depuis un tableau d\'octets', Icons.memory, primaryGreen, '/img_memory'),
        ],
      ),
    );
  }
}

class MenuUiDesignCh5 extends StatelessWidget {
  const MenuUiDesignCh5({super.key});

  @override
  Widget build(BuildContext context) {
    const accentBlue = Color(0xFF2962FF);
    const bgWhite = Color(0xFFF5F7FA);

    return Scaffold(
      backgroundColor: bgWhite,
      appBar: AppBar(
        title: const Text('UI Design & Layouts'),
        backgroundColor: accentBlue,
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.all(20),
        children: [
          _buildCreativeTile(context, '1. Widgets Basiques', 'Text & Icon', Icons.text_fields, accentBlue, '/ui_basiques'),
          _buildCreativeTile(context, '2. Widgets Material', 'Formulaires & Dialogs', Icons.android, accentBlue, '/ui_material'),
          _buildCreativeTile(context, '3. Widgets Cupertino', 'Style iOS', Icons.phone_iphone, accentBlue, '/ui_cupertino'),
          _buildCreativeTile(context, '4. Layouts Simples', 'Center, Padding, Container', Icons.crop_square, accentBlue, '/ui_layouts_simple'),
          _buildCreativeTile(context, '5. Layouts Multi', 'Row, Column, Grid, Stack', Icons.view_quilt, accentBlue, '/ui_layouts_multi'),
        ],
      ),
    );
  }
}

Widget _buildCreativeTile(BuildContext context, String title, String subtitle, IconData icon, Color color, String route) {
  return Container(
    margin: const EdgeInsets.only(bottom: 16),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(color: color.withValues(alpha: 0.1), blurRadius: 10, offset: const Offset(0, 4)),
      ],
    ),
    child: ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: color, size: 28),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 16, color: Color(0xFF1A1A1A))),
      subtitle: Text(subtitle, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: Icon(Icons.arrow_forward_ios_rounded, color: color.withValues(alpha: 0.5), size: 20),
      onTap: () => Navigator.pushNamed(context, route),
    ),
  );
}
