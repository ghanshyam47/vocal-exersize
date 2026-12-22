import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import '../../core/models/voice_report.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key, required this.report});
  final VoiceReport report;

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  final AudioPlayer player = AudioPlayer();
  bool playing = false;

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  Future<void> togglePlayback() async {
    try {
      if (playing) {
        await player.pause();
        setState(() => playing = false);
      } else {
        await player.setFilePath(widget.report.audioPath);
        setState(() => playing = true);
        await player.play();
        if (mounted) setState(() => playing = false);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not play recording: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Session analysis')),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Offline voice measurements', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                const SizedBox(height: 18),
                _Metric('Duration', '${widget.report.durationSeconds.toStringAsFixed(1)} sec'),
                _Metric('Estimated pitch', widget.report.estimatedPitchHz == null ? 'Not available' : '${widget.report.estimatedPitchHz!.toStringAsFixed(0)} Hz'),
                _Metric('Recording level', '${widget.report.rmsDb.toStringAsFixed(1)} dBFS · ${widget.report.speakingLevel}'),
                _Metric('Signal indicator', widget.report.clarityIndicator),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: togglePlayback,
                  icon: Icon(playing ? Icons.pause : Icons.play_arrow),
                  label: Text(playing ? 'Pause recording' : 'Play your recording'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text('Coaching notes', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        for (final note in widget.report.notes)
          Card(child: Padding(padding: const EdgeInsets.all(14), child: Text(note, style: const TextStyle(height: 1.4)))),
        const SizedBox(height: 12),
        Text('These basic measurements do not establish vocal health, clinical voice quality or pronunciation accuracy. Compare recordings made under similar conditions.', style: TextStyle(color: Colors.white.withOpacity(.55), fontSize: 12)),
      ],
    ),
  );
}

class _Metric extends StatelessWidget {
  const _Metric(this.label, this.value);
  final String label;
  final String value;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 7),
    child: Row(children: [Expanded(child: Text(label, style: TextStyle(color: Colors.white.withOpacity(.65)))), Flexible(child: Text(value, textAlign: TextAlign.end, style: const TextStyle(fontWeight: FontWeight.bold)))]),
  );
}
