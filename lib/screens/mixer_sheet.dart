import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/audio_mixer.dart';
import '../data/sounds_data.dart';
import '../widgets/volume_slider.dart';
import '../design/glass_card.dart';
import '../design/theme.dart';

class MixerSheet extends StatelessWidget {
  const MixerSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.4,
      maxChildSize: 0.9,
      builder: (context, scrollController) {
        return GlassCard(
          borderRadius: 32,
          blur: 60,
          child: Consumer<AudioMixer>(
            builder: (context, mixer, child) {
              final activeSounds = SoundsData.allSounds
                  .where((s) => mixer.isSoundPlaying(s.id))
                  .toList();

              return Column(
                children: [
                  const SizedBox(height: 12),
                  // Drag Handle
                  Container(
                    width: 36,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Mixer',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('Add Sound'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: ListView.builder(
                      controller: scrollController,
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      itemCount: activeSounds.length,
                      itemBuilder: (context, index) {
                        final sound = activeSounds[index];
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 48,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: sound.iconGradient,
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(sound.icon, color: Colors.white, size: 24),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: Text(
                                      sound.name,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.close, color: Colors.white54),
                                    onPressed: () => mixer.toggleSound(sound),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              VolumeSlider(
                                value: mixer.getVolume(sound.id),
                                onChanged: (val) => mixer.setVolume(sound.id, val),
                                accentColors: sound.iconGradient,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  if (activeSounds.length >= 2)
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: GlassCard(
                          borderRadius: 28,
                          child: TextButton(
                            onPressed: () {
                              // TODO: Save scene
                            },
                            child: const Text(
                              'Save as Scene',
                              style: TextStyle(
                                color: DriftTheme.textPrimary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
