import 'package:flutter/material.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  String _selected = "English";

  @override
  Widget build(BuildContext context) {
    const languages = ["English", "Hindi", "Assamese"];
    return Scaffold(
      appBar: AppBar(title: const Text("Language")),
      body: ListView.builder(
        itemCount: languages.length,
        itemBuilder: (context, index) => RadioListTile<String>(
          value: languages[index],
          groupValue: _selected,
          onChanged: (v) {
            setState(() => _selected = v!);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Language set to ${_selected} (demo).")),
            );
          },
          title: Text(languages[index]),
        ),
      ),
    );
  }
}
