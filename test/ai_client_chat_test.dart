import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:pettitude_tracker/core/network/ai_client.dart';

void main() {
  test('chat sends history and parses the backend answer', () async {
    final client = MockClient((request) async {
      expect(request.url.path, '/api/v1/ai/chat');
      final body = jsonDecode(request.body) as Map<String, dynamic>;
      expect(body['message'], 'Is this food safe?');
      expect(body['petName'], 'Buddy');
      expect((body['history'] as List).length, 2);

      return http.Response(
        jsonEncode(<String, dynamic>{
          'answer': 'Check the ingredient list first.',
          'source': 'ai',
        }),
        200,
      );
    });

    final ai = AiClient(baseUrl: 'http://localhost:4001', client: client);
    final response = await ai.chat(
      message: 'Is this food safe?',
      petName: 'Buddy',
      history: const <AiChatMessage>[
        AiChatMessage(role: 'user', content: 'Hello'),
        AiChatMessage(role: 'assistant', content: 'Hi!'),
      ],
    );

    expect(response.answer, 'Check the ingredient list first.');
    expect(response.source, 'ai');
    ai.close();
  });
}
