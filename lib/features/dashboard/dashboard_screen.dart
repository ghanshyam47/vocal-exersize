import 'package:flutter/material.dart';
import '../voice_gym/voice_gym_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 12),
        const Text('YOUR PERSONAL VOICE COACH', style: TextStyle(color: Color(0xFFAA98FF), letterSpacing: 1.5, fontSize: 11, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Text('Speak with clarity.', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
        Text('Build a natural, confident voice — one session at a time.', style: TextStyle(color: Colors.white.withOpacity(.65))),
        const SizedBox(height: 22),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Icon(Icons.waves, size: 34, color: Color(0xFFAA98FF)),
              const SizedBox(height: 14),
              const Text('Today’s practice', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 6),
              const Text('A gentle 15-minute starter routine: breathing, humming, articulation and reading aloud.'),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const VoiceGymScreen())),
                icon: const Icon(Icons.play_arrow),
                label: const Text('Start voice practice'),
              ),
            ]),
          ),
        ),
        const SizedBox(height: 14),
        const Text('Your training goals', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        const _GoalTile(Icons.record_voice_over, 'Clear speech', 'Articulation and pronunciation'),
        const _GoalTile(Icons.tune, 'Voice control', 'Comfortable pitch and volume'),
        const _GoalTile(Icons.chat_bubble_outline, 'English fluency', 'Speak naturally and smoothly'),
        const _GoalTile(Icons.co_present_outlined, 'Public speaking', 'Structure and deliver your ideas'),
        const SizedBox(height: 18),
        Text('Offline-first: recordings and basic measurements stay on this device.', style: TextStyle(color: Colors.white.withOpacity(.5), fontSize: 12)),
      ],
    );
  }
}

class _GoalTile extends StatelessWidget {
  const _GoalTile(this.icon, this.title, this.subtitle);
  final IconData icon;
  final String title;
  final String subtitle;
  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: CircleAvatar(backgroundColor: const Color(0xFF242039), child: Icon(icon, color: const Color(0xFFB7A6FF))),
    title: Text(title),
    subtitle: Text(subtitle),
  );
}
