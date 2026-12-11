import 'package:flutter/material.dart';
import 'package:shop/constants.dart';

import 'components/prederence_list_tile.dart';

class PreferencesScreen extends StatefulWidget {
  const PreferencesScreen({super.key});

  @override
  State<PreferencesScreen> createState() => _PreferencesScreenState();
}

class _PreferencesScreenState extends State<PreferencesScreen> {
  bool _analytics = true;
  bool _personalization = false;
  bool _marketing = false;
  bool _social = false;

  void _reset() {
    setState(() {
      _analytics = true;
      _personalization = false;
      _marketing = false;
      _social = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Cookie preferences"),
        actions: [
          TextButton(
            onPressed: _reset,
            child: const Text("Reset"),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: defaultPadding),
        child: Column(
          children: [
            PreferencesListTile(
              titleText: "Analytics",
              subtitleTxt:
                  "Analytics cookies help us improve our application by collecting and reporting info on how you use it. They collect information in a way that does not directly identify anyone.",
              isActive: _analytics,
              press: () => setState(() => _analytics = !_analytics),
            ),
            const Divider(height: defaultPadding * 2),
            PreferencesListTile(
              titleText: "Personalization",
              subtitleTxt:
                  "Personalisation cookies collect information about your use of this app in order to display content and experiences that are relevant to you.",
              isActive: _personalization,
              press: () =>
                  setState(() => _personalization = !_personalization),
            ),
            const Divider(height: defaultPadding * 2),
            PreferencesListTile(
              titleText: "Marketing",
              subtitleTxt:
                  "Marketing cookies collect information about your use of this and other apps to enable ads and marketing that is more relevant to you.",
              isActive: _marketing,
              press: () => setState(() => _marketing = !_marketing),
            ),
            const Divider(height: defaultPadding * 2),
            PreferencesListTile(
              titleText: "Social media cookies",
              subtitleTxt:
                  "These cookies are set by a range of social media services that we have added to the site to enable you to share our content with your friends and networks.",
              isActive: _social,
              press: () => setState(() => _social = !_social),
            ),
          ],
        ),
      ),
    );
  }
}
