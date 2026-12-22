import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool localOnly = true;
  String language = 'English';
  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      if (mounted) setState(() {
        localOnly = p.getBool('local_only') ?? true;
        language = p.getString('explanation_language') ?? 'English';
      });
    });
  }

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      Text('Settings', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
      const SizedBox(height: 12),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: const Text('Local-only mode'),
        subtitle: const Text('Keep analysis on this device. Gemini cloud requests are disabled.'),
        value: localOnly,
        onChanged: (v) async {
          final p = await SharedPreferences.getInstance();
          await p.setBool('local_only', v);
          setState(() => localOnly = v);
        },
      ),
      ListTile(
        contentPadding: EdgeInsets.zero,
        title: const Text('Explanation language'),
        subtitle: Text(language),
        trailing: DropdownButton<String>(
          value: language,
          items: const [DropdownMenuItem(value: 'English', child: Text('English')), DropdownMenuItem(value: 'Hindi', child: Text('Hindi'))],
          onChanged: (v) async {
            if (v == null) return;
            final p = await SharedPreferences.getInstance();
            await p.setString('explanation_language', v);
            setState(() => language = v);
          },
        ),
      ),
      const SizedBox(height: 18),
      const Card(child: Padding(padding: EdgeInsets.all(16), child: Text('Privacy: recordings and reports are stored in this app’s private storage. Local-only mode is enabled by default. No audio is uploaded by this MVP.'))),
      const SizedBox(height: 10),
      const Text('Gemini adapter is included as an optional future online integration, but is not active in local-only mode.', style: TextStyle(color: Colors.white60, fontSize: 12)),
    ],
  );
}
