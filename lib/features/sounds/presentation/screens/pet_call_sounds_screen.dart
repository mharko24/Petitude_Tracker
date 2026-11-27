import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/domain/sync_status.dart';
import '../../../../core/utils/id_generator.dart';
import '../../../../core/widgets/async_gate.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../domain/pet_call_sound.dart';
import '../providers/call_sounds_providers.dart';

class PetCallSoundsScreen extends ConsumerStatefulWidget {
  const PetCallSoundsScreen({super.key, required this.petId});

  final String petId;

  @override
  ConsumerState<PetCallSoundsScreen> createState() => _PetCallSoundsScreenState();
}

class _PetCallSoundsScreenState extends ConsumerState<PetCallSoundsScreen> {
  final AudioRecorder _recorder = AudioRecorder();
  final AudioPlayer _player = AudioPlayer();
  final TextEditingController _name = TextEditingController();
  final Stopwatch _stopwatch = Stopwatch();

  String? _recordingPath;
  int? _recordingDurationMs;
  String? _playingId;
  bool _recording = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _player.playerStateStream.listen((state) {
      if (state.processingState == ProcessingState.completed && mounted) {
        setState(() => _playingId = null);
      }
    });
  }

  @override
  void dispose() {
    _name.dispose();
    _recorder.dispose();
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final soundsAsync = ref.watch(petCallSoundsProvider(widget.petId));

    return Scaffold(
      appBar: AppBar(title: const Text('Call sounds')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.lg,
          AppSpacing.lg,
          100,
        ),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Record a call',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const Text(
                    'Use a phrase or sound your pet already responds to. Recordings stay on this device.',
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextField(
                    controller: _name,
                    decoration: const InputDecoration(
                      labelText: 'Sound name',
                      hintText: 'Come here',
                      prefixIcon: Icon(LucideIcons.pencil),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Wrap(
                    spacing: AppSpacing.sm,
                    children: [
                      FilledButton.icon(
                        onPressed: _recording
                            ? _stopRecording
                            : _startRecording,
                        icon: Icon(
                          _recording ? LucideIcons.square : LucideIcons.mic,
                        ),
                        label: Text(_recording ? 'Stop' : 'Record'),
                      ),
                      if (_recordingPath != null)
                        OutlinedButton.icon(
                          onPressed: _saving ? null : _saveRecording,
                          icon: const Icon(LucideIcons.check, size: 18),
                          label: Text(_saving ? 'Saving...' : 'Save sound'),
                        ),
                    ],
                  ),
                  if (_recordingPath != null) ...[
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'Recording ready (${_durationLabel(_recordingDurationMs)}).',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text('Saved sounds', style: Theme.of(context).textTheme.titleMedium),
          const SizedBox(height: AppSpacing.sm),
          AsyncGate<List<PetCallSound>>(
            value: soundsAsync,
            empty: const EmptyState(
              icon: LucideIcons.mic,
              title: 'No call sounds',
              message: 'Record a sound to start training recall.',
            ),
            builder: (sounds) => Card(
              child: Column(
                children: [
                  for (final sound in sounds)
                    ListTile(
                      leading: Icon(
                        sound.isFavorite
                            ? LucideIcons.star
                            : LucideIcons.volume2,
                      ),
                      title: Text(sound.name),
                      subtitle: Text(
                        sound.durationMs == null
                            ? 'Saved on this device'
                            : _durationLabel(sound.durationMs),
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: Icon(
                              _playingId == sound.id
                                  ? LucideIcons.square
                                  : LucideIcons.play,
                            ),
                            onPressed: () => _playingId == sound.id
                                ? _stopPlayback()
                                : _play(sound),
                          ),
                          IconButton(
                            icon: const Icon(LucideIcons.star),
                            onPressed: () => ref
                                .read(callSoundsRepositoryProvider)
                                .setFavorite(
                                  sound.id,
                                  isFavorite: !sound.isFavorite,
                                ),
                          ),
                          IconButton(
                            icon: const Icon(LucideIcons.trash2),
                            onPressed: () => _delete(sound),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _startRecording() async {
    if (!await _recorder.hasPermission()) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Microphone permission is required.')),
        );
      }
      return;
    }

    final directory = await getApplicationDocumentsDirectory();
    final audioDirectory =
        Directory(p.join(directory.path, 'pettitude_media', 'audio'));
    if (!await audioDirectory.exists()) {
      await audioDirectory.create(recursive: true);
    }
    final path = p.join(
      audioDirectory.path,
      'recording_${DateTime.now().microsecondsSinceEpoch}.m4a',
    );

    try {
      await _recorder.start(
        const RecordConfig(encoder: AudioEncoder.aacLc, numChannels: 1),
        path: path,
      );
      _stopwatch
        ..reset()
        ..start();
      setState(() {
        _recording = true;
        _recordingPath = null;
        _recordingDurationMs = null;
      });
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not start recording: $error')),
        );
      }
    }
  }

  Future<void> _stopRecording() async {
    final path = await _recorder.stop();
    _stopwatch.stop();
    if (!mounted) return;
    setState(() {
      _recording = false;
      _recordingPath = path;
      _recordingDurationMs = _stopwatch.elapsedMilliseconds;
    });
  }

  Future<void> _saveRecording() async {
    final path = _recordingPath;
    if (path == null) return;
    setState(() => _saving = true);
    try {
      final storedPath = await ref.read(localMediaStoreProvider).saveAudio(
            path,
            prefix: 'call',
          );
      final sound = PetCallSound(
        id: IdGenerator.newId(),
        petId: widget.petId,
        name: _name.text.trim().isEmpty
            ? 'Pet call'
            : _name.text.trim(),
        localPath: storedPath,
        mimeType: 'audio/m4a',
        durationMs: _recordingDurationMs,
        isFavorite: false,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        syncStatus: SyncStatus.pending,
        deletedAt: null,
      );
      await ref.read(callSoundsRepositoryProvider).save(sound);
      await File(path).delete();
      _name.clear();
      setState(() {
        _recordingPath = null;
        _recordingDurationMs = null;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Call sound saved locally')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Future<void> _play(PetCallSound sound) async {
    try {
      await _player.stop();
      await _player.setFilePath(sound.localPath);
      await _player.play();
      if (mounted) setState(() => _playingId = sound.id);
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not play sound: $error')),
        );
      }
    }
  }

  Future<void> _stopPlayback() async {
    await _player.stop();
    if (mounted) setState(() => _playingId = null);
  }

  Future<void> _delete(PetCallSound sound) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text('Delete ${sound.name}?'),
        content: const Text('This recording will be removed from this device.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    await ref.read(callSoundsRepositoryProvider).delete(sound.id);
    await ref.read(localMediaStoreProvider).delete(sound.localPath);
  }

  String _durationLabel(int? milliseconds) {
    if (milliseconds == null) return 'Saved on this device';
    final seconds = (milliseconds / 1000).round();
    final minutes = seconds ~/ 60;
    final remainder = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainder.toString().padLeft(2, '0')}';
  }
}
