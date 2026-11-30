import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'providers/menu_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => MenuProvider(),
      child: const KopiNusantaraApp(),
    ),
  );
}

class KopiNusantaraApp extends StatelessWidget {
  const KopiNusantaraApp({super.key});

  @override
  Widget build(BuildContext context) {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF2F5D46),
        primary: const Color(0xFF2F5D46), // hijau sage tua
        secondary: const Color(0xFFE07A5F), // terakota
        surface: Colors.white,
      ),
      scaffoldBackgroundColor: const Color(0xFFF7F3EC), // krem
    );

    return MaterialApp(
      title: 'Kopi Nusantara',
      debugShowCheckedModeBanner: false,
      theme: base.copyWith(
        textTheme: GoogleFonts.poppinsTextTheme(base.textTheme),
      ),
      home: const HomeScreen(),
    );
  }
}