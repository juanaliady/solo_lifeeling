import 'package:flutter/material.dart';

class XpProgressBar extends StatelessWidget {
  final int currentXp;
  final int targetXp;

  const XpProgressBar({
    super.key,
    required this.currentXp,
    required this.targetXp,
  });

  @override
  Widget build(BuildContext context) {
    final double progress = targetXp == 0 ? 0 : currentXp / targetXp;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('XP Progress'),
            Text('$currentXp / $targetXp XP'),
          ],
        ),
        const SizedBox(height: 8),
        LinearProgressIndicator(
          value: progress,
          minHeight: 12,
          borderRadius: BorderRadius.circular(6),
          backgroundColor: Colors.grey.shade800,
          color: Theme.of(context).colorScheme.primary,
        ),
      ],
    );
  }
}
