import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:latlong2/latlong.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/utils/id_generator.dart';
import '../../../../core/widgets/async_gate.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../services/domain/service_place.dart';
import '../../../services/presentation/providers/clinic_providers.dart';

class ClinicFinderScreen extends ConsumerStatefulWidget {
  const ClinicFinderScreen({super.key});

  @override
  ConsumerState<ClinicFinderScreen> createState() => _ClinicFinderScreenState();
}

class _ClinicFinderScreenState extends ConsumerState<ClinicFinderScreen> {
  static const LatLng _defaultCenter = LatLng(14.5995, 120.9842);

  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _address = TextEditingController();
  final _phone = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _address.dispose();
    _phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final positionAsync = ref.watch(currentPositionProvider);
    final position = positionAsync.valueOrNull;
    final center = LatLng(
      position?.latitude ?? _defaultCenter.latitude,
      position?.longitude ?? _defaultCenter.longitude,
    );
    final clinicsAsync = ref.watch(clinicsProvider);
    final savedClinics = clinicsAsync.valueOrNull ?? const <ServicePlace>[];
    final nearbyAsync = ref.watch(nearbyPlacesProvider(center));
    final nearbyPlaces = nearbyAsync.valueOrNull ?? const <ServicePlace>[];

    final markers = <Marker>[
      Marker(
        point: center,
        width: 32,
        height: 32,
        child: const Icon(Icons.my_location, color: Colors.blue, size: 30),
      ),
      for (final place in savedClinics)
        if (place.latitude != null && place.longitude != null)
          _placeMarker(place, false),
      for (final place in nearbyPlaces)
        if (place.latitude != null && place.longitude != null)
          _placeMarker(place, true),
    ];

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        100,
      ),
      children: [
        TextField(
          decoration: const InputDecoration(
            hintText: 'Search saved clinics',
            prefixIcon: Icon(LucideIcons.search),
          ),
          onChanged: (value) =>
              ref.read(clinicSearchProvider.notifier).state = value,
        ),
        const SizedBox(height: AppSpacing.md),
        Align(
          alignment: Alignment.centerRight,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              OutlinedButton.icon(
                onPressed: () => ref.invalidate(currentPositionProvider),
                icon: const Icon(LucideIcons.navigation, size: 18),
                label: const Text('Locate me'),
              ),
              const SizedBox(width: AppSpacing.sm),
              OutlinedButton.icon(
                onPressed: _showAddClinic,
                icon: const Icon(LucideIcons.plus, size: 18),
                label: const Text('Add clinic'),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        if (position == null)
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.secondaryContainer,
              borderRadius: BorderRadius.circular(AppSpacing.controlRadius),
            ),
            child: const Row(
              children: [
                Icon(LucideIcons.mapPin, size: 18),
                SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    'Location unavailable. Showing clinics around a sample area.',
                  ),
                ),
              ],
            ),
          ),
        if (position == null) const SizedBox(height: AppSpacing.md),
        SizedBox(
          height: 320,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.controlRadius),
            child: FlutterMap(
              key: ValueKey(center),
              options: MapOptions(
                initialCenter: center,
                initialZoom: 14,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.diot.pettitude_tracker',
                ),
                MarkerLayer(markers: markers),
                const SimpleAttributionWidget(
                  source: Text('OpenStreetMap contributors'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text('Nearby clinics and stores', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        AsyncGate<List<ServicePlace>>(
          value: nearbyAsync,
          empty: const EmptyState(
            icon: LucideIcons.mapPin,
            title: 'No nearby places',
            message: 'Nearby clinics and stores will appear on the map.',
          ),
          builder: (places) => Card(
            child: Column(
              children: [
                for (final place in places)
                  ListTile(
                    leading: Icon(
                      place.type == 'clinic'
                          ? LucideIcons.cross
                          : LucideIcons.store,
                    ),
                    title: Text(place.name),
                    subtitle: Text(place.address ?? 'Nearby OpenStreetMap place'),
                    onTap: () => _showPlaceDetails(place),
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text('Saved clinics', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        AsyncGate<List<ServicePlace>>(
          value: clinicsAsync,
          empty: const EmptyState(
            icon: LucideIcons.store,
            title: 'No clinics saved',
            message: 'Add a clinic or clear the search to see saved places.',
          ),
          builder: (clinics) => Card(
            child: Column(
              children: [
                for (final clinic in clinics)
                  ListTile(
                    leading: Icon(
                      clinic.emergencySupported
                          ? LucideIcons.cross
                          : LucideIcons.store,
                    ),
                    title: Text(clinic.name),
                    subtitle: Text(
                      [
                        clinic.address,
                        clinic.contactNumber,
                        if (clinic.rating != null) '${clinic.rating} ★',
                      ].whereType<String>().join(' · '),
                    ),
                    trailing: clinic.latitude != null && clinic.longitude != null
                        ? const Icon(LucideIcons.navigation)
                        : null,
                    onTap: () => _showPlaceDetails(clinic),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Marker _placeMarker(ServicePlace place, bool nearby) {
    return Marker(
      point: LatLng(place.latitude!, place.longitude!),
      width: 36,
      height: 36,
      child: GestureDetector(
        onTap: () => _showPlaceDetails(place),
        child: Icon(
          place.type == 'clinic' ? LucideIcons.cross : LucideIcons.store,
          color: nearby ? Colors.deepOrange : Theme.of(context).colorScheme.primary,
          size: 30,
        ),
      ),
    );
  }

  void _showPlaceDetails(ServicePlace place) {
    showModalBottomSheet<void>(
      context: context,
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              place.name,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(place.type == 'clinic' ? 'Veterinary clinic' : 'Pet store'),
            if (place.address != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(place.address!),
            ],
            if (place.contactNumber != null) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(place.contactNumber!),
            ],
          ],
        ),
      ),
    );
  }

  void _showAddClinic() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => Padding(
        padding: EdgeInsets.only(
          left: AppSpacing.lg,
          right: AppSpacing.lg,
          top: AppSpacing.lg,
          bottom:
              MediaQuery.of(sheetContext).viewInsets.bottom + AppSpacing.lg,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Add clinic',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.lg),
              TextFormField(
                controller: _name,
                decoration: const InputDecoration(labelText: 'Clinic name'),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Required'
                    : null,
              ),
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                controller: _address,
                decoration: const InputDecoration(labelText: 'Address'),
              ),
              const SizedBox(height: AppSpacing.md),
              TextFormField(
                controller: _phone,
                decoration: const InputDecoration(labelText: 'Phone'),
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: AppSpacing.lg),
              FilledButton(
                onPressed: _save,
                child: const Text('Save clinic'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final position = ref.read(currentPositionProvider).valueOrNull;
    final place = ServicePlace(
      id: IdGenerator.newId(),
      name: _name.text.trim(),
      type: 'clinic',
      address: _address.text.trim().isEmpty ? null : _address.text.trim(),
      contactNumber: _phone.text.trim().isEmpty ? null : _phone.text.trim(),
      latitude: position?.latitude,
      longitude: position?.longitude,
      rating: null,
      emergencySupported: false,
    );
    await ref.read(servicesRepositoryProvider).save(place);
    _name.clear();
    _address.clear();
    _phone.clear();
    if (mounted) Navigator.pop(context);
  }
}
