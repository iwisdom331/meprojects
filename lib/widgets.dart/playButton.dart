import 'package:flutter/material.dart';

class PlayButton extends StatelessWidget {
  final bool isPlaying;
  final VoidCallback onPressed;
  const PlayButton(
      {super.key, required this.isPlaying, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      iconSize: 40,
      icon: Icon(
        isPlaying
            ? Icons.pause_circle_filled_rounded
            : Icons.play_circle_fill_rounded,
        color: Theme.of(context).colorScheme.primary,
      ),
      onPressed: onPressed,
    );
  }
}
