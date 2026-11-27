import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/domain/sync_status.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/utils/date_time_x.dart';
import '../../../../core/utils/id_generator.dart';
import '../../../../core/widgets/async_gate.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/image_capture_card.dart';
import '../../domain/analysis_records.dart';
import '../providers/analysis_providers.dart';

class MoodAnalysisScreen extends ConsumerStatefulWidget {
  const MoodAnalysisScreen({super.key});

  @override
  ConsumerState<MoodAnalysisScreen> createState() => _MoodAnalysisScreenState();
}

class _MoodAnalysisScreenState extends ConsumerState<MoodAnalysisScreen> {
  final _formKey = GlobalKey<FormState>();
  final _mood = TextEditingController();
  final _score = TextEditingController();
  final _note = TextEditingController();

  String? _imagePath;
  Map<String, dynamic>? _analysisResult;
  double? _confidence;
  bool _analyzing = false;

  @override
  void dispose() {
    _mood.dispose();
    _score.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pet = ref.watch(selectedPetProvider);
    if (pet == null) {
      return EmptyState(
        icon: LucideIcons.brain,
        title: 'Choose a pet first',
        message: 'Mood entries belong to a pet profile.',
        actionLabel: 'Add a pet',
        onAction: () => context.go(Routes.petNew),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        100,
      ),
      children: [
        _OfflineNotice(),
        const SizedBox(height: AppSpacing.md),
        ImageCaptureCard(
          imagePath: _imagePath,
          busy: _analyzing,
          onImageChanged: (path) => setState(() => _imagePath = path),
          onAnalyze: _analyze,
          analyzeLabel: 'Analyze mood',
        ),
        if (_analysisResult != null) ...[
          const SizedBox(height: AppSpacing.md),
          _ResultCard(result: _analysisResult!, confidence: _confidence),
        ],
        const SizedBox(height: AppSpacing.md),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _mood,
                    decoration: const InputDecoration(labelText: 'Mood'),
                    validator: (value) => value == null || value.trim().isEmpty
                        ? 'Required'
                        : null,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    controller: _score,
                    decoration: const InputDecoration(
                      labelText: 'Mood score (1-10, optional)',
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextFormField(
                    controller: _note,
                    decoration: const InputDecoration(labelText: 'Notes'),
                    maxLines: 3,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  FilledButton.icon(
                    onPressed: _save,
                    icon: const Icon(LucideIcons.check, size: 18),
                    label: const Text('Save mood'),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        Text('History', style: Theme.of(context).textTheme.titleMedium),
        const SizedBox(height: AppSpacing.sm),
        AsyncGate<List<MoodAnalysisRecord>>(
          value: ref.watch(moodAnalysesProvider),
          empty: const EmptyState(
            icon: LucideIcons.brain,
            title: 'No mood entries',
            message: 'Manual entries will appear here.',
          ),
          builder: (records) => Card(
            child: Column(
              children: [
                for (final record in records)
                  ListTile(
                    leading: const Icon(LucideIcons.brain),
                    title: Text(record.mood),
                    subtitle: Text(
                      record.analysisResult['note'] as String? ?? 'Manual entry',
                    ),
                    trailing: Text(record.createdAt.timeAgo()),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _analyze() async {
    final imagePath = _imagePath;
    if (imagePath == null) return;
    setState(() => _analyzing = true);
    try {
      final draft = await ref.read(moodAnalyzerProvider).analyze(imagePath);
      if (!mounted) return;
      setState(() {
        _mood.text = draft.mood;
        _score.text = '${draft.moodScore}';
        _analysisResult = draft.result;
        _confidence = draft.confidence;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            draft.result['source'] == 'demo'
                ? 'Demo analysis ready. Add an AI key for live results.'
                : 'AI analysis ready.',
          ),
        ),
      );
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Analysis failed: $error')),
        );
      }
    } finally {
      if (mounted) setState(() => _analyzing = false);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    final now = DateTime.now();
    final record = MoodAnalysisRecord(
      id: IdGenerator.newId(),
      petId: ref.read(selectedPetProvider)!.id,
      mood: _mood.text.trim(),
      moodScore: int.tryParse(_score.text.trim()),
      confidenceScore: _confidence,
      analysisResult: <String, dynamic>{
        ...?_analysisResult,
        'note': _note.text.trim(),
        'source': _analysisResult?['source'] ?? 'manual',
      },
      imageUrl: _imagePath,
      createdAt: now,
      updatedAt: now,
      syncStatus: SyncStatus.pending,
      deletedAt: null,
    );
    await ref.read(analysisRepositoryProvider).saveMoodAnalysis(record);
    _mood.clear();
    _score.clear();
    _note.clear();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Mood saved locally')),
      );
    }
  }
}

class _OfflineNotice extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.secondaryContainer,
        borderRadius: BorderRadius.circular(AppSpacing.controlRadius),
      ),
      child: const Row(
        children: [
          Icon(LucideIcons.sparkles, size: 18),
          SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              'AI mood analysis uses a camera or uploaded photo. Set the API address in Settings.',
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.result, required this.confidence});

  final Map<String, dynamic> result;
  final double? confidence;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Analysis result',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(result['summary'] as String? ?? 'No summary available.'),
            if (confidence != null)
              Text('Confidence: ${(confidence! * 100).round()}%'),
            for (final entry in _entries('Signals', result['signals']))
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xs),
                child: Text('${entry.key}: ${entry.value}'),
              ),
            for (final entry in _entries('Recommendations', result['recommendations']))
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xs),
                child: Text('${entry.key}: ${entry.value}'),
              ),
            for (final entry in _entries('Warnings', result['warnings']))
              Padding(
                padding: const EdgeInsets.only(top: AppSpacing.xs),
                child: Text('${entry.key}: ${entry.value}'),
              ),
          ],
        ),
      ),
    );
  }

  List<MapEntry<String, String>> _entries(String label, dynamic value) {
    if (value is! List) return const <MapEntry<String, String>>[];
    return value
        .whereType<String>()
        .map((item) => MapEntry<String, String>(label, item))
        .toList();
  }
}
