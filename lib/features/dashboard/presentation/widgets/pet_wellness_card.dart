import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/router/route_names.dart';
import '../../../pets/domain/pet.dart';
import 'dashboard_components.dart';

class PetWellnessCard extends ConsumerWidget {
  const PetWellnessCard({super.key, required this.pets});

  final List<Pet> pets;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedId = ref.watch(activePetIdProvider);
    var index = pets.indexWhere((pet) => pet.id == selectedId);
    if (index < 0) index = 0;
    final pet = pets[index];
    final compact = MediaQuery.sizeOf(context).width < 360;
    final imageSize = compact ? 56.0 : 76.0;
    final ringSize = compact ? 56.0 : 76.0;

    return Column(
      children: [
        GlassCard(
          onTap: () => context.go(Routes.petDetailPath(pet.id)),
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _PetImage(pet: pet, size: imageSize),
              SizedBox(width: compact ? AppSpacing.sm : AppSpacing.lg),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            pet.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  color: AppColors.darkText,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.xs),
                        Icon(
                          pet.gender.toLowerCase() == 'female'
                              ? LucideIcons.venus
                              : LucideIcons.mars,
                          size: 16,
                          color: AppColors.mintSoft,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      pet.breed,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.darkTextSecondary,
                          ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    const _HealthyBadge(),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              _WellnessRing(size: ringSize),
            ],
          ),
        ),
        if (pets.length > 1) ...[
          const SizedBox(height: AppSpacing.md),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var i = 0; i < pets.length; i++)
                Semantics(
                  button: true,
                  label: 'Show ${pets[i].name}',
                  child: GestureDetector(
                    onTap: () => ref.read(activePetIdProvider.notifier).state =
                        pets[i].id,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 180),
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: i == index ? 18 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: i == index
                            ? AppColors.mint
                            : AppColors.darkTextMuted.withValues(alpha: 0.45),
                        borderRadius: BorderRadius.circular(6),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ],
    );
  }
}

class _PetImage extends StatelessWidget {
  const _PetImage({required this.pet, required this.size});

  final Pet pet;
  final double size;

  @override
  Widget build(BuildContext context) {
    final provider = _resolveImage(pet.imageUrl);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: const LinearGradient(
              colors: <Color>[AppColors.darkCardAlt, Color(0xFF12332F)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            border: Border.all(color: AppColors.mint.withValues(alpha: 0.25)),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(19),
            child: provider == null
                ? Icon(
                    LucideIcons.dog,
                    size: size * 0.5,
                    color: AppColors.mintSoft,
                  )
                : Image(
                    image: provider,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Icon(
                      LucideIcons.dog,
                      size: size * 0.5,
                      color: AppColors.mintSoft,
                    ),
                  ),
          ),
        ),
        Positioned(
          right: -4,
          bottom: -4,
          child: Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(
              color: AppColors.darkCardAlt,
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.darkBorder),
            ),
            child: const Icon(
              LucideIcons.camera,
              size: 13,
              color: AppColors.mintSoft,
            ),
          ),
        ),
      ],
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

class _HealthyBadge extends StatelessWidget {
  const _HealthyBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: AppColors.vividSuccess.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.vividSuccess.withValues(alpha: 0.24),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: const BoxDecoration(
              color: AppColors.vividSuccess,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 6),
          const Flexible(
            child: Text(
              'Healthy',
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: AppColors.vividSuccess,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _WellnessRing extends StatelessWidget {
  const _WellnessRing({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: size,
            height: size,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  value: 0.92,
                  strokeWidth: 7,
                  backgroundColor: AppColors.darkBorder,
                  color: AppColors.mint,
                ),
                FittedBox(
                  child: Text(
                    '92%',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.darkText,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Wellness Score',
            maxLines: 2,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.darkTextMuted,
                ),
          ),
        ],
      ),
    );
  }
}
