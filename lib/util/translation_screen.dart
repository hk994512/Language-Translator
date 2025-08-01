import 'package:flutter/material.dart';
import 'package:language_translator/constants/colors.dart';
import '/helpers/ui_helpers.dart';
import '/extension/extension.dart';
import 'package:translator/translator.dart';
import '../constants/constants.dart';

class TranslatorScreen extends StatefulWidget {
  const TranslatorScreen({super.key});
  @override
  TranslatorScreenState createState() => TranslatorScreenState();
}

class TranslatorScreenState extends State<TranslatorScreen> {
  final translator = GoogleTranslator();
  final TextEditingController textController = TextEditingController();
  String translatedText = '';
  String fromLang = 'en';
  String toLang = 'es';

  Future<void> translateText() async {
    final text = textController.text.trim();
    if (text.isEmpty) return;

    try {
      final translation = await translator.translate(
        text,
        from: fromLang,
        to: toLang,
      );

      setState(() {
        translatedText = translation.text;
      });
    } catch (e) {
      setState(() {
        translatedText = 'Translation failed: $e';
      });
    }
  }

  @override
  void dispose() {
    textController.dispose();
    super.dispose();
  }

  Widget buildDropdown(String currentValue, void Function(String?) onChanged) {
    return DropdownButton<String>(
      value: currentValue,
      onChanged: onChanged,
      items:
          languages.entries.map((entry) {
            return DropdownMenuItem<String>(
              value: entry.value,
              child: Text(entry.key),
            );
          }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.appbg,
        title: UIHelpers.text(
          'Language Translator',
          fontSize: 20,
          color: Colors.white,
          weight: FontWeight.w600,
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            UIHelpers.field(textController, 'Enter text', maxLines: 4),
            16.ht,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    UIHelpers.text('From', fontSize: 15),

                    buildDropdown(fromLang, (newVal) {
                      if (newVal != null) {
                        setState(() {
                          fromLang = newVal;
                        });
                      }
                    }),
                  ],
                ),
                Column(
                  children: [
                    UIHelpers.text('To', fontSize: 15),
                    buildDropdown(toLang, (newVal) {
                      if (newVal != null) {
                        setState(() {
                          toLang = newVal;
                        });
                      }
                    }),
                  ],
                ),
              ],
            ),
            16.ht,
            ElevatedButton(onPressed: translateText, child: Text('Translate')),
            20.ht,
            UIHelpers.text('Translated Text:', weight: FontWeight.bold),

            10.ht,
            Container(
              padding: EdgeInsets.all(12),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                border: Border.all(color: Colors.grey),
              ),
              child: UIHelpers.text(translatedText, fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
