import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/widgets/async_gate.dart';
import '../../../accounts/domain/account.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeId = ref.watch(activeAccountIdProvider);
    final pending = ref.watch(pendingSyncCountProvider);
    final accounts = ref.watch(accountsProvider);

    return ListView(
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
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: Theme.of(context).colorScheme.primaryContainer,
                  child: Icon(
                    LucideIcons.userRound,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Offline mode',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Active account: $activeId',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Card(
          child: ListTile(
            leading: const Icon(LucideIcons.cloudUpload),
            title: const Text('Sync queue'),
            subtitle: Text(
              pending.when(
                data: (count) => count == 0
                    ? 'No changes waiting'
                    : '$count local changes waiting',
                loading: () => 'Checking...',
                error: (error, stack) => 'Unavailable',
              ),
            ),
            trailing: TextButton(
              onPressed: () => ref.read(syncEngineProvider).synchronize(),
              child: const Text('Sync now'),
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        const _AiEndpointCard(),
        const SizedBox(height: AppSpacing.md),
        _PlaceholderTile(
          icon: LucideIcons.bell,
          title: 'Reminders',
          subtitle: 'Local notification scheduling comes next.',
        ),
        _PlaceholderTile(
          icon: LucideIcons.userRound,
          title: 'Google Sign-In',
          subtitle: 'Multi-account sign-in needs Firebase configuration.',
        ),
        _PlaceholderTile(
          icon: LucideIcons.shieldCheck,
          title: 'Privacy',
          subtitle: 'All records currently stay on this device.',
        ),
        const SizedBox(height: AppSpacing.xl),
        Text(
          'Accounts on this device',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: AppSpacing.sm),
        AsyncGate<List<Account>>(
          value: accounts,
          builder: (items) => Card(
            child: Column(
              children: [
                for (final account in items)
                  ListTile(
                    leading: const Icon(LucideIcons.userRound),
                    title: Text(account.displayName),
                    subtitle: Text(account.id),
                    selected: account.id == activeId,
                    onTap: () async {
                      await ref
                          .read(appDatabaseProvider)
                          .setActiveAccount(account.id);
                      ref.read(activeAccountIdProvider.notifier).state =
                          account.id;
                    },
                  ),
              ],
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Center(
          child: Text(
            'Pettitude Tracker · local-first build',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
        ),
      ],
    );
  }
}

class _PlaceholderTile extends StatelessWidget {
  const _PlaceholderTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(LucideIcons.info, size: 18),
      ),
    );
  }
}

class _AiEndpointCard extends ConsumerStatefulWidget {
  const _AiEndpointCard();

  @override
  ConsumerState<_AiEndpointCard> createState() => _AiEndpointCardState();
}

class _AiEndpointCardState extends ConsumerState<_AiEndpointCard> {
  late final TextEditingController _controller;
  bool _initialized = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final endpoint = ref.watch(aiBaseUrlProvider);
    if (!_initialized && endpoint.hasValue) {
      _controller.text = endpoint.value!;
      _initialized = true;
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(LucideIcons.sparkles),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'AI service address',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        'Use the backend host, for example https://petitude-tracker-api.pudizan.duckdns.org.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Base URL',
                prefixIcon: Icon(LucideIcons.link),
              ),
              keyboardType: TextInputType.url,
            ),
            const SizedBox(height: AppSpacing.sm),
            Align(
              alignment: Alignment.centerRight,
              child: FilledButton.icon(
                onPressed: _saving ? null : _save,
                icon: const Icon(LucideIcons.check, size: 18),
                label: Text(_saving ? 'Saving...' : 'Save address'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    try {
      await ref.read(appDatabaseProvider).setAiBaseUrl(_controller.text);
      ref.invalidate(aiBaseUrlProvider);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('AI service address saved')),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }
}
