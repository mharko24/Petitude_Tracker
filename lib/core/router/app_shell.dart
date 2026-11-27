import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/di/providers.dart';
import 'route_names.dart';

class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.child});

  final Widget child;

  static const List<String> _paths = <String>[
    Routes.dashboard,
    Routes.pets,
    Routes.reports,
    Routes.settings,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final path = GoRouterState.of(context).uri.path;
    final index = _selectedIndex(path);
    final hideAppBar = path == Routes.dashboard || path == Routes.assistant;
    final hideChrome = path == Routes.assistant;
    final pending = ref.watch(pendingSyncCountProvider).valueOrNull ?? 0;

    return Scaffold(
      appBar: hideAppBar
          ? null
          : AppBar(
              title: Text(_titleForPath(path)),
              centerTitle: false,
              actions: [
                IconButton(
                  tooltip: 'Settings',
                  icon: const Icon(LucideIcons.settings),
                  onPressed: () => context.go(Routes.settings),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.md),
                  child: IconButton(
                    tooltip: '$pending items waiting to sync',
                    icon: Badge(
                      isLabelVisible: pending > 0,
                      label: Text('$pending'),
                      child: const Icon(LucideIcons.cloudUpload),
                    ),
                    onPressed: () => context.go(Routes.settings),
                  ),
                ),
              ],
            ),
      body: child,
      floatingActionButton: hideChrome
          ? null
          : FloatingActionButton(
              onPressed: () => _showAddMenu(context),
              tooltip: 'Add or log',
              backgroundColor: AppColors.mint,
              foregroundColor: AppColors.darkCanvas,
              shape: const CircleBorder(),
              child: const Icon(LucideIcons.plus),
            ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: hideChrome
          ? null
          : SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md,
                  0,
                  AppSpacing.md,
                  AppSpacing.sm,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.darkCard.withValues(alpha: 0.96),
                    borderRadius: BorderRadius.circular(28),
                    border: Border.all(color: AppColors.darkBorder),
                  ),
                  child: NavigationBar(
                    selectedIndex: index,
                    onDestinationSelected: (value) => context.go(_paths[value]),
                    backgroundColor: Colors.transparent,
                    surfaceTintColor: Colors.transparent,
                    indicatorColor: AppColors.mint.withValues(alpha: 0.16),
                    elevation: 0,
                    overlayColor: WidgetStateProperty.all(Colors.transparent),
                    labelTextStyle: WidgetStateProperty.resolveWith((states) {
                      return TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 11,
                        fontWeight: states.contains(WidgetState.selected)
                            ? FontWeight.w600
                            : FontWeight.w500,
                        color: states.contains(WidgetState.selected)
                            ? AppColors.mintSoft
                            : AppColors.darkTextMuted,
                      );
                    }),
                    destinations: [
                      _destination(
                        icon: LucideIcons.home,
                        label: 'Home',
                        active: index == 0,
                      ),
                      _destination(
                        icon: LucideIcons.pawPrint,
                        label: 'Pets',
                        active: index == 1,
                      ),
                      _destination(
                        icon: LucideIcons.chartNoAxesColumn,
                        label: 'Reports',
                        active: index == 2,
                      ),
                      _destination(
                        icon: LucideIcons.userRound,
                        label: 'Profile',
                        active: index == 3,
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }

  NavigationDestination _destination({
    required IconData icon,
    required String label,
    required bool active,
  }) {
    final color = active ? AppColors.mintSoft : AppColors.darkTextMuted;
    return NavigationDestination(
      icon: Icon(icon, color: color),
      selectedIcon: Icon(icon, color: color),
      label: label,
    );
  }

  void _showAddMenu(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.darkCardAlt,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.sm,
            AppSpacing.lg,
            AppSpacing.lg,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'What would you like to add?',
                style: Theme.of(
                  sheetContext,
                ).textTheme.titleMedium?.copyWith(color: AppColors.darkText),
              ),
              const SizedBox(height: AppSpacing.md),
              _addOption(
                sheetContext,
                LucideIcons.pawPrint,
                'Add a pet',
                Routes.petNew,
              ),
              _addOption(
                sheetContext,
                LucideIcons.activity,
                'Log an activity',
                Routes.behavior,
              ),
              _addOption(
                sheetContext,
                LucideIcons.brain,
                'Check mood',
                Routes.mood,
              ),
              _addOption(
                sheetContext,
                LucideIcons.utensils,
                'Check food',
                Routes.food,
              ),
              _addOption(
                sheetContext,
                LucideIcons.botMessageSquare,
                'Ask AI assistant',
                Routes.assistant,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _addOption(
    BuildContext context,
    IconData icon,
    String label,
    String route,
  ) {
    return ListTile(
      leading: Icon(icon, color: AppColors.mint),
      title: Text(label, style: const TextStyle(color: AppColors.darkText)),
      trailing: const Icon(
        LucideIcons.chevronRight,
        size: 18,
        color: AppColors.darkTextMuted,
      ),
      onTap: () {
        Navigator.of(context).pop();
        context.go(route);
      },
    );
  }

  int _selectedIndex(String path) {
    if (path.startsWith(Routes.pets)) return 1;
    if (path == Routes.reports) return 2;
    if (path == Routes.settings) return 3;
    return 0;
  }

  String _titleForPath(String path) {
    if (path.startsWith(Routes.pets)) return 'Pets';
    if (path == Routes.health) return 'Health';
    if (path == Routes.reports) return 'Reports';
    if (path == Routes.behavior || path == Routes.mood || path == Routes.food) {
      return 'Behavior';
    }
    if (path == Routes.clinics) return 'Clinics';
    if (path == Routes.settings) return 'Settings';
    return 'Dashboard';
  }
}
