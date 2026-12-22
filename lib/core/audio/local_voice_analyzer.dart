import 'dart:io';
import 'dart:math';
import 'dart:typed_data';
import '../models/voice_report.dart';

/// Basic offline analysis for mono 16-bit PCM WAV recordings.
/// Pitch is an approximate autocorrelation estimate, not a clinical measurement.
class LocalVoiceAnalyzer {
  Future<VoiceReport> analyze(String wavPath) async {
    final bytes = await File(wavPath).readAsBytes();
    final wav = _parseWav(bytes);
    final samples = wav.samples;
    if (samples.isEmpty) throw const FormatException('No audio samples found.');

    final duration = samples.length / wav.sampleRate;
    final rms = sqrt(samples.fold<double>(0, (sum, s) => sum + s * s) / samples.length);
    final db = 20 * log(max(rms, 1e-8)) / ln10;
    final pitch = _estimatePitch(samples, wav.sampleRate);
    final zcr = _zeroCrossingRate(samples);
    final notes = <String>[];

    if (duration < 3) {
      notes.add('Try a recording of 5–15 seconds for more useful measurements.');
    } else {
      notes.add('Recording duration: ${duration.toStringAsFixed(1)} seconds.');
    }
    if (db < -32) {
      notes.add('The recording level is quiet. Move a little closer to the microphone and speak naturally.');
    } else if (db > -5) {
      notes.add('The recording level is high. Avoid speaking too close to the microphone.');
    } else {
      notes.add('Recording level is within a useful range for this device.');
    }
    if (pitch != null) {
      notes.add('Approximate voiced pitch: ${pitch.toStringAsFixed(0)} Hz. Compare your own recordings over time; there is no universally ideal pitch.');
    } else {
      notes.add('Pitch could not be estimated reliably. Try a steady, voiced “ah” for 3–5 seconds.');
    }
    notes.add('Zero-crossing indicator: ${zcr.toStringAsFixed(3)}. This is a rough signal feature, not a pronunciation or clarity score.');
    notes.add('For clearer speech, slow down slightly, finish word endings, and keep the jaw and throat relaxed.');

    final level = db < -32 ? 'Quiet' : (db > -5 ? 'High' : 'Usable');
    final clarity = zcr > 0.25 ? 'High-frequency activity' : 'Typical signal activity';
    return VoiceReport(
      durationSeconds: duration,
      rmsDb: db,
      estimatedPitchHz: pitch,
      speakingLevel: level,
      clarityIndicator: clarity,
      notes: notes,
      createdAt: DateTime.now(),
      audioPath: wavPath,
    );
  }

  _WavData _parseWav(Uint8List b) {
    if (b.length < 44 || String.fromCharCodes(b.sublist(0, 4)) != 'RIFF' ||
        String.fromCharCodes(b.sublist(8, 12)) != 'WAVE') {
      throw const FormatException('Expected a PCM WAV file.');
    }
    final data = ByteData.sublistView(b);
    var offset = 12;
    int? sampleRate;
    int? bits;
    int? channels;
    int? audioFormat;
    int? dataOffset;
    int? dataLength;
    while (offset + 8 <= b.length) {
      final id = String.fromCharCodes(b.sublist(offset, offset + 4));
      final size = data.getUint32(offset + 4, Endian.little);
      final start = offset + 8;
      if (id == 'fmt ' && size >= 16) {
        audioFormat = data.getUint16(start, Endian.little);
        channels = data.getUint16(start + 2, Endian.little);
        sampleRate = data.getUint32(start + 4, Endian.little);
        bits = data.getUint16(start + 14, Endian.little);
      } else if (id == 'data') {
        dataOffset = start;
        dataLength = min(size, b.length - start).toInt();
      }
      offset = start + size + (size.isOdd ? 1 : 0);
    }
    if (audioFormat != 1 || channels != 1 || bits != 16 ||
        sampleRate == null || dataOffset == null || dataLength == null) {
      throw const FormatException('Use mono, 16-bit PCM WAV audio.');
    }
    final count = dataLength ~/ 2;
    final samples = List<double>.generate(count, (i) {
      return data.getInt16(dataOffset! + i * 2, Endian.little) / 32768.0;
    });
    return _WavData(sampleRate, samples);
  }

  double? _estimatePitch(List<double> samples, int sampleRate) {
    final frameLength = min(samples.length, sampleRate ~/ 2).toInt();
    if (frameLength < sampleRate ~/ 10) return null;
    final frame = samples.sublist(0, frameLength);
    final minLag = max(1, sampleRate ~/ 350).toInt();
    final maxLag = min(frame.length ~/ 2, sampleRate ~/ 70).toInt();
    var bestLag = 0;
    var best = 0.0;
    for (var lag = minLag; lag <= maxLag; lag++) {
      var sum = 0.0;
      for (var i = 0; i < frame.length - lag; i++) {
        sum += frame[i] * frame[i + lag];
      }
      if (sum > best) {
        best = sum;
        bestLag = lag;
      }
    }
    if (bestLag == 0) return null;
    return sampleRate / bestLag;
  }

  double _zeroCrossingRate(List<double> s) {
    if (s.length < 2) return 0;
    var crossings = 0;
    for (var i = 1; i < s.length; i++) {
      if ((s[i - 1] >= 0 && s[i] < 0) || (s[i - 1] < 0 && s[i] >= 0)) crossings++;
    }
    return crossings / (s.length - 1);
  }
}

class _WavData {
  const _WavData(this.sampleRate, this.samples);
  final int sampleRate;
  final List<double> samples;
}
