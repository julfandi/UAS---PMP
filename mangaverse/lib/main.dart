import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'theme/app_theme.dart';
import 'pages/splash_page.dart';

import 'services/hive_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  
  await HiveService.openBox();

  runApp(const MangaVerse());
}

class MangaVerse extends StatelessWidget {
  const MangaVerse({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MangaVerse',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const SplashPage(),
    );
  }
}