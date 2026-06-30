import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:solo_lifeeling/features/character/presentation/providers/character_provider.dart';
import 'package:solo_lifeeling/shared/widgets/xp_progress_bar.dart';

class CharacterHeader extends ConsumerWidget {
  const CharacterHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final characterAsync = ref.watch(characterProfileProvider);

    return characterAsync.when(
      data: (character) {
        if (character == null) return const SizedBox.shrink();

        return Container(
          padding: const EdgeInsets.all(16.0),
          color: Theme.of(context).colorScheme.surfaceContainerHighest,
          child: Column(
            children: [
              Row(
                children: [
                  const CircleAvatar(
                    radius: 24,
                    child: Icon(Icons.person),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Level ${character.level}',
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                        ),
                        Text('Total XP: ${character.currentXp}'),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              XpProgressBar(
                currentXp: character.currentLevelXp,
                targetXp: 100,
              ),
            ],
          ),
        );
      },
      loading: () => const SizedBox(height: 100, child: Center(child: CircularProgressIndicator())),
      error: (err, stack) => const SizedBox.shrink(),
    );
  }
}
