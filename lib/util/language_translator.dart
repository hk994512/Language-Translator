import 'package:flutter/material.dart';

import 'translation_screen.dart';

class LanguageTranslatorApp extends StatelessWidget {
  const LanguageTranslatorApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Language Translator',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: TranslatorScreen(),
    );
  }
}
