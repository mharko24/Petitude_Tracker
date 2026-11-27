import 'dart:io';

import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class PetAvatar extends StatelessWidget {
  const PetAvatar({
    super.key,
    required this.initials,
    this.imageUrl,
    this.color,
    this.radius = 28,
  });

  final String initials;
  final String? imageUrl;
  final Color? color;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final avatarColor = color ?? AppColors.petAvatars[0];
    final image = _resolveImage(imageUrl);
    return CircleAvatar(
      radius: radius,
      backgroundColor: avatarColor.withValues(alpha: 0.16),
      backgroundImage: image,
      child: image == null
          ? Text(
              initials,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: avatarColor,
                    fontWeight: FontWeight.w700,
                  ),
            )
          : null,
    );
  }

  ImageProvider? _resolveImage(String? value) {
    if (value == null || value.isEmpty) return null;
    if (value.contains('://')) return NetworkImage(value);
    final file = File(value);
    if (!file.existsSync()) return null;
    return FileImage(file);
  }
}
