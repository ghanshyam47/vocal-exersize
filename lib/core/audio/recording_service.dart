import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

class RecordingService {
  final AudioRecorder _recorder = AudioRecorder();

  Future<String> start() async {
    if (!await _recorder.hasPermission()) {
      throw Exception('Microphone permission was not granted.');
    }
    final dir = await getApplicationDocumentsDirectory();
    final folder = Directory(p.join(dir.path, 'recordings'));
    if (!await folder.exists()) await folder.create(recursive: true);
    final path = p.join(folder.path, 'voice_${DateTime.now().millisecondsSinceEpoch}.wav');
    await _recorder.start(
      const RecordConfig(
        encoder: AudioEncoder.wav,
        sampleRate: 16000,
        numChannels: 1,
        autoGain: false,
        echoCancel: false,
        noiseSuppress: false,
      ),
      path: path,
    );
    return path;
  }

  Future<String?> stop() => _recorder.stop();
  Future<bool> isRecording() => _recorder.isRecording();
  Future<void> dispose() => _recorder.dispose();
}
