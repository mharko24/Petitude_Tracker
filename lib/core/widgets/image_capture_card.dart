import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/constants/app_spacing.dart';
import '../../core/di/providers.dart';

class ImageCaptureCard extends ConsumerWidget {
  const ImageCaptureCard({
    super.key,
    required this.imagePath,
    required this.busy,
    required this.onImageChanged,
    required this.onAnalyze,
    required this.analyzeLabel,
  });

  final String? imagePath;
  final bool busy;
  final ValueChanged<String> onImageChanged;
  final VoidCallback onAnalyze;
  final String analyzeLabel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preview = _preview(imagePath);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.secondaryContainer,
                    borderRadius: BorderRadius.circular(AppSpacing.controlRadius),
                    image: preview,
                  ),
                  child: preview == null
                      ? const Icon(LucideIcons.image, size: 28)
                      : null,
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    imagePath == null
                        ? 'Take or choose a photo to analyze.'
                        : 'Photo ready for analysis.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: AppSpacing.sm,
              children: [
                OutlinedButton.icon(
                  onPressed: busy ? null : () => _pick(ref, ImageSource.camera),
                  icon: const Icon(LucideIcons.camera, size: 18),
                  label: const Text('Camera'),
                ),
                OutlinedButton.icon(
                  onPressed: busy ? null : () => _pick(ref, ImageSource.gallery),
                  icon: const Icon(LucideIcons.image, size: 18),
                  label: const Text('Upload'),
                ),
                FilledButton.icon(
                  onPressed: busy || imagePath == null ? null : onAnalyze,
                  icon: const Icon(LucideIcons.sparkles, size: 18),
                  label: Text(busy ? 'Analyzing...' : analyzeLabel),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pick(WidgetRef ref, ImageSource source) async {
    final picked = await ImagePicker().pickImage(
      source: source,
      imageQuality: 85,
      maxWidth: 1600,
    );
    if (picked == null) return;
    final path = await ref.read(localMediaStoreProvider).saveImage(
          picked.path,
          prefix: 'analysis',
        );
    onImageChanged(path);
  }

  DecorationImage? _preview(String? value) {
    if (value == null || value.isEmpty) return null;
    final file = File(value);
    if (!file.existsSync()) return null;
    return DecorationImage(image: FileImage(file), fit: BoxFit.cover);
  }
}
