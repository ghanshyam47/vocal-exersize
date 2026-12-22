import 'package:flutter/material.dart';
import '../recorder/recorder_screen.dart';

class EnglishScreen extends StatelessWidget {
  const EnglishScreen({super.key});
  @override
  Widget build(BuildContext context) {
    const prompts = [
      ('Daily introduction', 'Hello, my name is ____. I am working on improving my English communication skills.'),
      ('Read with clarity', 'Clear communication is not about speaking quickly. It is about expressing each idea naturally.'),
      ('Speak for one minute', 'Describe a skill you are learning and explain why it is important to you.'),
      ('Interview practice', 'Tell me about a project you have worked on and what you learned from it.'),
      ('Public speaking', 'Explain one technology trend that you think will change the future.'),
    ];
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('English Studio', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
        const Text('Read, speak, record and review your delivery.'),
        const SizedBox(height: 18),
        for (final p in prompts)
          Card(
            child: ListTile(
              title: Text(p.$1, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Padding(padding: const EdgeInsets.only(top: 6), child: Text(p.$2)),
              trailing: const Icon(Icons.mic_none),
              onTap: () => Navigator.of(context).push(MaterialPageRoute(
                builder: (_) => RecorderScreen(exerciseTitle: p.$1, prompt: p.$2),
              )),
            ),
          ),
      ],
    );
  }
}
