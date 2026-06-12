import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';
import 'package:audio_session/audio_session.dart';
import '../models/sound.dart';

class AudioMixer with ChangeNotifier {
  final Map<String, AudioPlayer> _activePlayers = {};
  final Map<String, double> _volumes = {};
  
  Timer? _sleepTimer;
  int? _sleepTimerSecondsRemaining;

  bool get isPlaying => _activePlayers.isNotEmpty;
  int? get sleepTimerSecondsRemaining => _sleepTimerSecondsRemaining;

  AudioMixer() {
    _initAudioSession();
  }

  Future<void> _initAudioSession() async {
    final session = await AudioSession.instance;
    await session.configure(const AudioSessionConfiguration.music());
  }

  bool isSoundPlaying(String soundId) => _activePlayers.containsKey(soundId);
  double getVolume(String soundId) => _volumes[soundId] ?? 0.5;

  Future<void> toggleSound(Sound sound) async {
    if (_activePlayers.containsKey(sound.id)) {
      await _stopSound(sound.id);
    } else {
      if (_activePlayers.length >= 4) {
        // Limit to 4 sounds
        return;
      }
      await _startSound(sound);
    }
    notifyListeners();
  }

  Future<void> _startSound(Sound sound) async {
    final player = AudioPlayer();
    try {
      await player.setAsset('assets/${sound.assetPath}');
      await player.setLoopMode(LoopMode.one);
      
      double volume = _volumes[sound.id] ?? 0.5;
      await player.setVolume(0); // Start at 0 for fade in
      
      _activePlayers[sound.id] = player;
      _volumes[sound.id] = volume;
      
      await player.play();
      // Fade in
      player.setVolume(volume); // Simplified fade in for now
    } catch (e) {
      debugPrint('Error playing sound: $e');
    }
  }

  Future<void> _stopSound(String soundId) async {
    final player = _activePlayers[soundId];
    if (player != null) {
      await player.stop();
      await player.dispose();
      _activePlayers.remove(soundId);
    }
  }

  Future<void> setVolume(String soundId, double volume) async {
    _volumes[soundId] = volume;
    final player = _activePlayers[soundId];
    if (player != null) {
      await player.setVolume(volume);
    }
    notifyListeners();
  }

  Future<void> stopAll() async {
    for (var player in _activePlayers.values) {
      await player.stop();
      await player.dispose();
    }
    _activePlayers.clear();
    _sleepTimer?.cancel();
    _sleepTimerSecondsRemaining = null;
    notifyListeners();
  }

  void setSleepTimer(int minutes) {
    _sleepTimer?.cancel();
    _sleepTimerSecondsRemaining = minutes * 60;
    _sleepTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_sleepTimerSecondsRemaining! > 0) {
        _sleepTimerSecondsRemaining = _sleepTimerSecondsRemaining! - 1;
        notifyListeners();
      } else {
        stopAll();
      }
    });
    notifyListeners();
  }

  void cancelSleepTimer() {
    _sleepTimer?.cancel();
    _sleepTimerSecondsRemaining = null;
    notifyListeners();
  }

  @override
  void dispose() {
    stopAll();
    super.dispose();
  }
}
