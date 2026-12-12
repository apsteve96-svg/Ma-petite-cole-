import 'package:flutter/material.dart';

import 'core/backend/supabase_bootstrap.dart';
import 'presentation/home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  if (SupabaseBootstrap.isConfigured) {
    await SupabaseBootstrap.initialize();
  }

  runApp(const MaPetiteEcoleApp());
}

class MaPetiteEcoleApp extends StatelessWidget {
  const MaPetiteEcoleApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF287C72);
    return MaterialApp(
      title: 'Ma Petite École',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFFFFBF3),
        fontFamily: 'Roboto',
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 1,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
        ),
      ),
      home: const LearningHomePage(),
    );
  }
}
