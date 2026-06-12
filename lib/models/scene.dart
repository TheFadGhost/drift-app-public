import 'sound_mix.dart';

class Scene {
  final String id;
  final String name;
  final List<SoundMix> mixes;

  const Scene({
    required this.id,
    required this.name,
    required this.mixes,
  });

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'mixes': mixes.map((m) => m.toJson()).toList(),
  };

  factory Scene.fromJson(Map<String, dynamic> json) => Scene(
    id: json['id'],
    name: json['name'],
    mixes: (json['mixes'] as List).map((m) => SoundMix.fromJson(m)).toList(),
  );
}
