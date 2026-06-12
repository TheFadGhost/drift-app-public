import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/audio_mixer.dart';
import '../design/glass_card.dart';
import '../design/theme.dart';
import '../screens/mixer_sheet.dart';

class NowPlayingBar extends StatelessWidget {
  const NowPlayingBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AudioMixer>(
      builder: (context, mixer, child) {
        if (!mixer.isPlaying) return const SizedBox.shrink();

        return Positioned(
          bottom: 24,
          left: 24,
          right: 24,
          child: GestureDetector(
            onTap: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (context) => const MixerSheet(),
              );
            },
            child: GlassCard(
              borderRadius: 99,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Row(
                children: [
                  const Icon(Icons.music_note, color: DriftTheme.accent),
                  const SizedBox(width: 16),
                  const Expanded(
                    child: Text(
                      'Your Mix',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  const Icon(Icons.expand_less, color: Colors.white54),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
