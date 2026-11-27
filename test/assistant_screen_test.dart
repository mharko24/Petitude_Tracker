import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pettitude_tracker/core/theme/app_theme.dart';
import 'package:pettitude_tracker/features/assistant/domain/ai_chat.dart';
import 'package:pettitude_tracker/features/assistant/presentation/providers/assistant_providers.dart';
import 'package:pettitude_tracker/features/assistant/presentation/screens/assistant_screen.dart';

void main() {
  testWidgets('assistant screen fits a small screen without overflow', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 640));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          aiChatHistoryProvider.overrideWith(
            (ref) => Stream<List<AiChatEntry>>.value(const <AiChatEntry>[]),
          ),
          aiChatRepositoryProvider.overrideWithValue(_FakeAiChatRepository()),
        ],
        child: MaterialApp(
          theme: AppTheme.dark(),
          home: const AssistantScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('AI Assistant'), findsOneWidget);
    expect(find.text('Ask Pettitude anything'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

class _FakeAiChatRepository implements AiChatRepository {
  @override
  Stream<List<AiChatEntry>> watchHistory({String? petId}) =>
      Stream<List<AiChatEntry>>.value(const <AiChatEntry>[]);

  @override
  Future<void> save(AiChatEntry entry) async {}

  @override
  Future<void> clear({String? petId}) async {}
}
