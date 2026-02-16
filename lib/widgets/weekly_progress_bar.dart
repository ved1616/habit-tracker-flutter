import 'package:flutter/material.dart';

class WeeklyProgressBar extends StatelessWidget {
  final int count;

  const WeeklyProgressBar({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    double progress = count / 7;

    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        Text(
          "Weekly Progress: $count / 7",
          style: const TextStyle(
              color: Colors.white),
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius:
          BorderRadius.circular(10),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 10,
            backgroundColor:
            Colors.white.withOpacity(0.3),
            valueColor:
            const AlwaysStoppedAnimation(
                Colors.white),
          ),
        ),
      ],
    );
  }
}
