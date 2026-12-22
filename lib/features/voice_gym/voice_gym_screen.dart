import 'package:flutter/material.dart';
import '../recorder/recorder_screen.dart';

class VoiceGymScreen extends StatelessWidget {
  const VoiceGymScreen({super.key});
  static const exercises = [
    ('Breathing reset', 'Breathe in gently, then release the air on a relaxed “sss”. Never hold or force your breath.', '3 min', Icons.air),
    ('Gentle humming', 'Hum softly at a comfortable pitch. Feel easy vibration around the lips; stop if it feels strained.', '2 min', Icons.graphic_eq),
    ('Lip trills', 'Let the lips vibrate gently while exhaling. Keep the sound easy and relaxed.', '2 min', Icons.waves),
    ('Articulation', 'Say “red leather, yellow leather” slowly, then clearly at a comfortable pace.', '3 min', Icons.record_voice_over),
    ('Pitch glide', 'Glide gently from a comfortable low note to a comfortable higher note. Do not push either end.', '2 min', Icons.tune),
    ('Read aloud', 'Read a short paragraph with clear word endings, natural pauses and relaxed volume.', '3 min', Icons.menu_book),
  ];

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(20),
    children: [
      Text('Voice Gym', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
      const Text('Gentle daily exercises for a clear, flexible and comfortable voice.'),
      const SizedBox(height: 18),
      for (final e in exercises)
        Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: ListTile(
            contentPadding: const EdgeInsets.all(12),
            leading: CircleAvatar(backgroundColor: const Color(0xFF292342), child: Icon(e.$4, color: const Color(0xFFB7A6FF))),
            title: Text(e.$1, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Padding(padding: const EdgeInsets.only(top: 5), child: Text('${e.$2}\n${e.$3}')),
            isThreeLine: true,
            trailing: const Icon(Icons.chevron_right),
            onTap: () => Navigator.of(context).push(MaterialPageRoute(
              builder: (_) => RecorderScreen(exerciseTitle: e.$1, prompt: e.$2),
            )),
          ),
        ),
      const SizedBox(height: 8),
      Text('Stop if you feel pain, persistent hoarseness, dizziness or throat strain.', style: TextStyle(color: Colors.orange.shade200, fontSize: 12)),
    ],
  );
}
