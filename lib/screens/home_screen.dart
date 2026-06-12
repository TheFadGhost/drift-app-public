import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../design/animated_background.dart';
import '../services/audio_mixer.dart';
import '../services/purchase_service.dart';
import '../data/sounds_data.dart';
import '../widgets/sound_card.dart';
import '../widgets/now_playing_bar.dart';
import 'premium_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          AnimatedBackground(
            child: SafeArea(
              child: CustomScrollView(
                physics: const BouncingScrollPhysics(),
                slivers: [
                  // Header
                  const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Text(
                              'Drift',
                              style: TextStyle(
                                fontSize: 28,
                                fontWeight: FontWeight.w200,
                                letterSpacing: 4,
                              ),
                            ),
                          ),
                          SizedBox(height: 32),
                          Text(
                            'Sounds',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Tap to layer your perfect mix',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.white54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Grid
                  SliverPadding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    sliver: SliverGrid(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 1,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final sound = SoundsData.allSounds[index];
                          return Consumer2<AudioMixer, PurchaseService>(
                            builder: (context, mixer, purchase, child) {
                              bool isPlaying = mixer.isSoundPlaying(sound.id);
                              bool isPremiumLocked = sound.isPremium && !purchase.isPremium;
                              
                              return SoundCard(
                                sound: sound,
                                isPlaying: isPlaying,
                                isPremiumLocked: isPremiumLocked,
                                onTap: () {
                                  if (isPremiumLocked) {
                                    showGeneralDialog(
                                      context: context,
                                      barrierDismissible: true,
                                      barrierLabel: 'Premium',
                                      barrierColor: Colors.black.withValues(alpha: 0.5),
                                      pageBuilder: (context, anim1, anim2) => const PremiumScreen(),
                                      transitionBuilder: (context, anim1, anim2, child) {
                                        return SlideTransition(
                                          position: Tween<Offset>(
                                            begin: const Offset(0, 1),
                                            end: Offset.zero,
                                          ).animate(CurvedAnimation(
                                            parent: anim1,
                                            curve: Curves.easeOutCubic,
                                          )),
                                          child: FadeTransition(
                                            opacity: anim1,
                                            child: child,
                                          ),
                                        );
                                      },
                                    );
                                  } else {
                                    mixer.toggleSound(sound);
                                  }
                                },
                              );
                            },
                          );
                        },
                        childCount: SoundsData.allSounds.length,
                      ),
                    ),
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 100)),
                ],
              ),
            ),
          ),
          const NowPlayingBar(),
        ],
      ),
    );
  }
}
