import 'dart:io';
import 'package:about_app/data/models/person_model.dart';
import 'package:flutter/material.dart';

class PersonAvatar extends StatelessWidget {
  final Person person;

  const PersonAvatar({super.key, required this.person});

  @override
  Widget build(BuildContext context) {
    if (person.photo == null || person.photo!.isEmpty) {
      return const CircleAvatar(child: Icon(Icons.person_rounded));
    }

    final imageProvider = _resolveImage(person.photo!);

    return CircleAvatar(
      backgroundColor: Theme.of(context).colorScheme.surfaceContainer,
      child: ClipOval(
        child: Image(
          image: imageProvider,
          fit: BoxFit.cover,
          width: 40,
          height: 40,
          errorBuilder: (_, _, _) {
            return const Icon(Icons.person_rounded);
          },
        ),
      ),
    );
  }

  ImageProvider _resolveImage(String path) {
    if (path.startsWith("http")) {
      return NetworkImage(path);
    }

    if (path.startsWith("file://")) {
      return FileImage(File(path.replaceFirst("file://", "")));
    }

    return AssetImage(path);
  }
}
