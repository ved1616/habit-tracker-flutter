import 'package:flutter/material.dart';

class StreakBadge extends StatelessWidget {
  final int streak;

  const StreakBadge({super.key, required this.streak});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.orange,
        borderRadius:
        BorderRadius.circular(30),
      ),
      child: Text(
        "🔥 $streak",
        style: const TextStyle(
            color: Colors.white),
      ),
    );
  }
}
