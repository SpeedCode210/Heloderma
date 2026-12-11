import 'dart:io';

import 'package:flutter/material.dart';
import 'package:heloderma/core/theme/colors.dart' as HelodermaColors;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class ProfileAvatar extends StatelessWidget {
  final String? avatarPath;
  final String name;
  final double radius;

  const ProfileAvatar({
    super.key,
    required this.avatarPath,
    required this.name,
    this.radius = 28,
  });

  Future<ImageProvider?> _loadImage() async {
    final path = avatarPath;
    if (path == null || path.isEmpty) return null;

    File file;
    if (p.isAbsolute(path)) {
      file = File(path);
    } else {
      final base = await getApplicationDocumentsDirectory();
      file = File(p.join(base.path, path));
    }
    if (await file.exists()) return FileImage(file);
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final initial = name.trim().isEmpty ? '?' : name.trim()[0].toUpperCase();

    return FutureBuilder<ImageProvider?>(
      future: _loadImage(),
      builder: (context, snapshot) {
        final image = snapshot.data;
        return CircleAvatar(
          radius: radius,
          backgroundColor: HelodermaColors.bgPink,
          backgroundImage: image,
          child: image == null
              ? Text(
                  initial,
                  style: TextStyle(
                    color: HelodermaColors.darkPink,
                    fontSize: radius * 0.7,
                    fontWeight: FontWeight.w700,
                  ),
                )
              : null,
        );
      },
    );
  }
}
