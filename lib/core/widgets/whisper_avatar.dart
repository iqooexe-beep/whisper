import 'package:flutter/material.dart';

class WhisperAvatar extends StatelessWidget {
  const WhisperAvatar({super.key, required this.alias, this.size = 42});
  final String alias;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: size, height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * .36),
        gradient: LinearGradient(colors: [colors.primary.withValues(alpha: .9), const Color(0xFF43BFA8)]),
      ),
      alignment: Alignment.center,
      child: Text(alias.isEmpty ? 'W' : alias[0].toUpperCase(),
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: size * .42)),
    );
  }
}
