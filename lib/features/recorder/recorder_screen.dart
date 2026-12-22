import 'dart:async';
import 'package:flutter/material.dart';
import '../../core/audio/recording_service.dart';
import '../../core/audio/local_voice_analyzer.dart';
import '../../core/data/app_database.dart';
import '../../core/ai/ai_coach.dart';
import '../../core/models/voice_report.dart';
import '../analysis/report_screen.dart';

class RecorderScreen extends StatefulWidget {
  const RecorderScreen({super.key, required this.exerciseTitle, required this.prompt});
  final String exerciseTitle;
  final String prompt;
  @override
  State<RecorderScreen> createState() => _RecorderScreenState();
}

class _RecorderScreenState extends State<RecorderScreen> {
  final recorder = RecordingService();
  bool recording = false;
  bool busy = false;
  String? path;
  Stopwatch watch = Stopwatch();
  Timer? ticker;
  String elapsed = '00:00';

  @override
  void dispose() {
    ticker?.cancel();
    recorder.dispose();
    super.dispose();
  }

  Future<void> toggle() async {
    if (busy) return;
    if (!recording) {
      try {
        path = await recorder.start();
        watch
          ..reset()
          ..start();
        ticker = Timer.periodic(const Duration(seconds: 1), (_) {
          if (!mounted) return;
          final seconds = watch.elapsed.inSeconds;
          final mm = (seconds ~/ 60).toString().padLeft(2, '0');
          final ss = (seconds % 60).toString().padLeft(2, '0');
          setState(() => elapsed = '$mm:$ss');
        });
        setState(() => recording = true);
      } catch (e) {
        if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('$e')));
      }
      return;
    }
    setState(() { recording = false; busy = true; });
    ticker?.cancel();
    watch.stop();
    try {
      final saved = await recorder.stop();
      final audioPath = saved ?? path;
      if (audioPath == null) throw Exception('Recording file was not created.');
      final report = await LocalVoiceAnalyzer().analyze(audioPath);
      final feedback = await LocalAiCoach().giveFeedback(
        exercise: widget.exerciseTitle,
        measurements: {
          'rmsDb': report.rmsDb,
          'pitchHz': report.estimatedPitchHz,
          'durationSeconds': report.durationSeconds,
        },
      );
      final enriched = VoiceReport(
        durationSeconds: report.durationSeconds,
        rmsDb: report.rmsDb,
        estimatedPitchHz: report.estimatedPitchHz,
        speakingLevel: report.speakingLevel,
        clarityIndicator: report.clarityIndicator,
        notes: [...report.notes, feedback],
        createdAt: report.createdAt,
        audioPath: report.audioPath,
      );
      await AppDatabase.instance.saveReport(enriched.toMap());
      if (!mounted) return;
      await Navigator.of(context).push(MaterialPageRoute(builder: (_) => ReportScreen(report: enriched)));
    } catch (e) {
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Could not analyze recording: $e')));
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Voice Studio')),
    body: Padding(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 18),
          Text(widget.exerciseTitle, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 14),
          Card(child: Padding(padding: const EdgeInsets.all(18), child: Text(widget.prompt, style: const TextStyle(fontSize: 17, height: 1.5)))),
          const Spacer(),
          Icon(recording ? Icons.graphic_eq : Icons.mic, size: 76, color: recording ? Colors.pinkAccent : const Color(0xFFAA98FF)),
          const SizedBox(height: 16),
          Center(child: Text(elapsed, style: Theme.of(context).textTheme.headlineMedium)),
          const SizedBox(height: 10),
          Center(child: Text(recording ? 'Recording — speak naturally' : 'Tap below when you are ready')),
          const SizedBox(height: 26),
          FilledButton.icon(
            onPressed: busy ? null : toggle,
            icon: Icon(recording ? Icons.stop : Icons.fiber_manual_record),
            label: Text(busy ? 'Analyzing…' : recording ? 'Stop and analyze' : 'Start recording'),
            style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 17)),
          ),
          const SizedBox(height: 16),
          Text('Use a quiet room. Keep your voice comfortable; do not force a deeper pitch.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white.withOpacity(.55), fontSize: 12)),
          const Spacer(),
        ],
      ),
    ),
  );
}
