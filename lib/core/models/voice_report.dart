class VoiceReport {
  const VoiceReport({
    required this.durationSeconds,
    required this.rmsDb,
    required this.estimatedPitchHz,
    required this.speakingLevel,
    required this.clarityIndicator,
    required this.notes,
    required this.createdAt,
    required this.audioPath,
  });

  final double durationSeconds;
  final double rmsDb;
  final double? estimatedPitchHz;
  final String speakingLevel;
  final String clarityIndicator;
  final List<String> notes;
  final DateTime createdAt;
  final String audioPath;

  Map<String, Object?> toMap() => {
        'duration_seconds': durationSeconds,
        'rms_db': rmsDb,
        'estimated_pitch_hz': estimatedPitchHz,
        'speaking_level': speakingLevel,
        'clarity_indicator': clarityIndicator,
        'notes': notes.join('\n'),
        'created_at': createdAt.toIso8601String(),
        'audio_path': audioPath,
      };

  factory VoiceReport.fromMap(Map<String, Object?> map) => VoiceReport(
        durationSeconds: (map['duration_seconds'] as num).toDouble(),
        rmsDb: (map['rms_db'] as num).toDouble(),
        estimatedPitchHz: (map['estimated_pitch_hz'] as num?)?.toDouble(),
        speakingLevel: map['speaking_level'] as String,
        clarityIndicator: map['clarity_indicator'] as String,
        notes: (map['notes'] as String).split('\n').where((e) => e.isNotEmpty).toList(),
        createdAt: DateTime.parse(map['created_at'] as String),
        audioPath: map['audio_path'] as String,
      );
}
