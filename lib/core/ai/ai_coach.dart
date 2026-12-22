abstract class AiCoach {
  Future<String> giveFeedback({
    required String exercise,
    required Map<String, Object?> measurements,
    String? transcript,
  });
}

/// Offline coach: deterministic guidance based only on locally measured signals.
class LocalAiCoach implements AiCoach {
  @override
  Future<String> giveFeedback({
    required String exercise,
    required Map<String, Object?> measurements,
    String? transcript,
  }) async {
    final db = (measurements['rmsDb'] as num?)?.toDouble() ?? -20;
    final pitch = (measurements['pitchHz'] as num?)?.toDouble();
    final tips = <String>[
      'Keep your throat relaxed and avoid forcing a deeper sound.',
      'Use a comfortable pace and finish each word clearly.',
    ];
    if (db < -32) tips.add('Check microphone distance and use a steady, natural speaking volume.');
    if (pitch != null) tips.add('Your approximate pitch estimate is ${pitch.toStringAsFixed(0)} Hz; compare similar exercises over time, not against a target number.');
    if (transcript != null && transcript.trim().isNotEmpty) {
      tips.add('Read the transcript and check whether it matches what you intended to say.');
    }
    return 'Offline coaching notes for "$exercise":\n\n${tips.map((e) => '• $e').join('\n')}\n\nThis basic offline mode does not understand speech meaning or provide phoneme-level pronunciation scoring.';
  }
}
