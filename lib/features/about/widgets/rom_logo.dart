import 'dart:io';
import 'package:flutter/material.dart';

class RomLogo extends StatelessWidget {
  final String? path;

  const RomLogo({super.key, this.path});

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme;

    if (path == null || path!.isEmpty) {
      return _fallback(color);
    }

    final imageProvider = _resolveImage(path!);

    return CircleAvatar(
      radius: 28,
      backgroundColor: color.primaryContainer,
      child: ClipOval(
        child: Image(
          image: imageProvider,
          fit: BoxFit.cover,
          width: 56,
          height: 56,
          errorBuilder: (_, _, _) => _fallback(color),
        ),
      ),
    );
  }

  Widget _fallback(ColorScheme color) {
    return CircleAvatar(
      radius: 28,
      backgroundColor: color.primaryContainer,
      child: Icon(Icons.android, size: 28, color: color.onPrimaryContainer),
    );
  }

  ImageProvider _resolveImage(String path) {
    if (path.startsWith("http")) {
      return NetworkImage(path);
    }

    if (path.startsWith("/")) {
      return FileImage(File(path));
    }

    return AssetImage(path);
  }
}
