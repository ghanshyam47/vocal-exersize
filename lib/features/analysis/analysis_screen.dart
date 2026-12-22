import 'dart:io';
import 'package:flutter/material.dart';
import '../../core/data/app_database.dart';
import '../../core/models/voice_report.dart';
import 'report_screen.dart';

class AnalysisScreen extends StatefulWidget {
  const AnalysisScreen({super.key});
  @override
  State<AnalysisScreen> createState() => _AnalysisScreenState();
}

class _AnalysisScreenState extends State<AnalysisScreen> {
  Future<List<VoiceReport>> load() async =>
      (await AppDatabase.instance.getReports()).map(VoiceReport.fromMap).toList();

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: FutureBuilder<List<VoiceReport>>(
        future: load(),
        builder: (context, snapshot) {
          final reports = snapshot.data ?? [];
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text('My progress', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
              const Text('Your saved offline voice sessions.'),
              const SizedBox(height: 18),
              if (snapshot.connectionState == ConnectionState.waiting)
                const Center(child: CircularProgressIndicator())
              else if (reports.isEmpty)
                const Card(child: Padding(padding: EdgeInsets.all(22), child: Text('No sessions yet. Complete a recording in Voice Gym or English Studio to see your measurements here.')))
              else ...[
                Card(child: Padding(padding: const EdgeInsets.all(16), child: Text('${reports.length} saved sessions', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)))),
                for (final report in reports)
                  Card(child: ListTile(
                    title: Text('${report.createdAt.toLocal()}'.split('.').first),
                    subtitle: Text('${report.durationSeconds.toStringAsFixed(1)} sec · ${report.speakingLevel}'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => ReportScreen(report: report))),
                  )),
                OutlinedButton.icon(
                  onPressed: () async {
                    for (final r in reports) {
                      final f = File(r.audioPath);
                      if (await f.exists()) await f.delete();
                    }
                    await AppDatabase.instance.clearReports();
                    if (mounted) setState(() {});
                  },
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Delete all sessions and recordings'),
                ),
              ],
            ],
          );
        },
      ),
    ),
  );
}
