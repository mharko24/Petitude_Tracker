import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/domain/sync_status.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/utils/date_time_x.dart';
import '../../../../core/utils/id_generator.dart';
import '../../../../core/widgets/pet_avatar.dart';
import '../../../pets/domain/pet.dart';

class PetFormScreen extends ConsumerStatefulWidget {
  const PetFormScreen({super.key, this.petId});

  final String? petId;

  @override
  ConsumerState<PetFormScreen> createState() => _PetFormScreenState();
}

class _PetFormScreenState extends ConsumerState<PetFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _species = TextEditingController(text: 'Dog');
  final _breed = TextEditingController();
  final _gender = TextEditingController(text: 'Unknown');
  final _weight = TextEditingController(text: '0');
  final _color = TextEditingController();
  final _notes = TextEditingController();

  DateTime? _birthday;
  String? _imagePath;
  Pet? _existing;
  bool _pickingImage = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _loadExisting();
  }

  Future<void> _loadExisting() async {
    final petId = widget.petId;
    if (petId == null) return;
    final pet = await ref.read(petRepositoryProvider).find(petId);
    if (!mounted || pet == null) return;
    setState(() {
      _existing = pet;
      _name.text = pet.name;
      _species.text = pet.species;
      _breed.text = pet.breed;
      _gender.text = pet.gender;
      _weight.text = pet.weight == 0 ? '' : pet.weight.toString();
      _color.text = pet.color;
      _notes.text = pet.notes;
      _birthday = pet.birthday;
      _imagePath = pet.imageUrl;
    });
  }

  @override
  void dispose() {
    _name.dispose();
    _species.dispose();
    _breed.dispose();
    _gender.dispose();
    _weight.dispose();
    _color.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_existing == null ? 'Add pet' : 'Edit ${_existing!.name}'),
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft),
          onPressed: () => context.go(Routes.pets),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.lg,
            AppSpacing.lg,
            100,
          ),
          children: [
            Center(
              child: Stack(
                children: [
                  PetAvatar(
                    initials: _name.text.trim().isEmpty
                        ? '?'
                        : _name.text.trim().substring(0, 1).toUpperCase(),
                    imageUrl: _imagePath,
                    radius: 48,
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: CircleAvatar(
                      radius: 16,
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        icon: const Icon(
                          LucideIcons.camera,
                          size: 16,
                          color: Colors.white,
                        ),
                        onPressed: _pickingImage ? null : () => _pickImage(ImageSource.camera),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: AppSpacing.sm,
              children: [
                OutlinedButton.icon(
                  onPressed: _pickingImage
                      ? null
                      : () => _pickImage(ImageSource.camera),
                  icon: const Icon(LucideIcons.camera, size: 18),
                  label: const Text('Camera'),
                ),
                OutlinedButton.icon(
                  onPressed: _pickingImage
                      ? null
                      : () => _pickImage(ImageSource.gallery),
                  icon: const Icon(LucideIcons.image, size: 18),
                  label: const Text('Gallery'),
                ),
                if (_imagePath != null)
                  TextButton.icon(
                    onPressed: () => setState(() => _imagePath = null),
                    icon: const Icon(LucideIcons.trash2, size: 18),
                    label: const Text('Remove photo'),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Pet name'),
              textCapitalization: TextCapitalization.words,
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Enter a name'
                  : null,
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _species,
              decoration: const InputDecoration(labelText: 'Species'),
              validator: (value) => value == null || value.trim().isEmpty
                  ? 'Enter a species'
                  : null,
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _breed,
              decoration: const InputDecoration(labelText: 'Breed'),
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _gender,
              decoration: const InputDecoration(labelText: 'Gender'),
            ),
            const SizedBox(height: AppSpacing.md),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Birthday'),
              subtitle: Text(
                _birthday == null ? 'Optional' : _birthday!.formatDate(),
              ),
              trailing: IconButton(
                icon: const Icon(LucideIcons.calendarDays),
                onPressed: _pickBirthday,
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _weight,
              decoration: const InputDecoration(labelText: 'Weight (kg)'),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _color,
              decoration: const InputDecoration(labelText: 'Color / markings'),
            ),
            const SizedBox(height: AppSpacing.md),
            TextFormField(
              controller: _notes,
              decoration: const InputDecoration(labelText: 'Notes'),
              maxLines: 4,
            ),
            const SizedBox(height: AppSpacing.xl),
            FilledButton.icon(
              onPressed: _saving ? null : _save,
              icon: const Icon(LucideIcons.check),
              label: Text(_saving ? 'Saving...' : 'Save pet'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickBirthday() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _birthday ?? DateTime(now.year - 1, now.month, now.day),
      firstDate: DateTime(1900),
      lastDate: now,
    );
    if (picked != null) setState(() => _birthday = picked);
  }

  Future<void> _pickImage(ImageSource source) async {
    setState(() => _pickingImage = true);
    try {
      final picked = await ImagePicker().pickImage(
        source: source,
        imageQuality: 85,
        maxWidth: 1600,
      );
      if (picked == null) return;
      final path = await ref.read(localMediaStoreProvider).saveImage(
            picked.path,
            prefix: 'pet',
          );
      if (mounted) setState(() => _imagePath = path);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not add photo: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _pickingImage = false);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);

    final now = DateTime.now();
    final pet = Pet(
      id: _existing?.id ?? IdGenerator.newId(),
      ownerId: _existing?.ownerId ?? ref.read(activeAccountIdProvider),
      name: _name.text.trim(),
      species: _species.text.trim(),
      breed: _breed.text.trim(),
      gender: _gender.text.trim().isEmpty ? 'Unknown' : _gender.text.trim(),
      birthday: _birthday,
      weight: double.tryParse(_weight.text.trim()) ?? 0,
      color: _color.text.trim(),
      notes: _notes.text.trim(),
      imageUrl: _imagePath,
      createdAt: _existing?.createdAt ?? now,
      updatedAt: now,
      syncStatus: SyncStatus.pending,
      deletedAt: null,
    );

    await ref.read(petRepositoryProvider).save(pet);
    if (!mounted) return;
    context.go(Routes.petDetailPath(pet.id));
  }
}
