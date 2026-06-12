class SoundMix {
  final String soundId;
  final double volume;

  const SoundMix({
    required this.soundId,
    required this.volume,
  });

  Map<String, dynamic> toJson() => {
    'soundId': soundId,
    'volume': volume,
  };

  factory SoundMix.fromJson(Map<String, dynamic> json) => SoundMix(
    soundId: json['soundId'],
    volume: json['volume'].toDouble(),
  );
}
