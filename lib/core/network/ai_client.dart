import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

class BehaviorAnalysisResponse {
  const BehaviorAnalysisResponse({
    required this.mood,
    required this.moodScore,
    required this.confidence,
    required this.result,
  });

  final String mood;
  final int moodScore;
  final double confidence;
  final Map<String, dynamic> result;
}

class FoodAnalysisResponse {
  const FoodAnalysisResponse({
    required this.productName,
    required this.foodScore,
    required this.riskLevel,
    required this.result,
  });

  final String productName;
  final int foodScore;
  final String riskLevel;
  final Map<String, dynamic> result;
}

class AiChatMessage {
  const AiChatMessage({required this.role, required this.content});

  final String role;
  final String content;

  Map<String, dynamic> toJson() => <String, dynamic>{
    'role': role,
    'content': content,
  };
}

class AiChatResponse {
  const AiChatResponse({required this.answer, required this.source});

  final String answer;
  final String source;
}

class AiClient {
  AiClient({required String baseUrl, http.Client? client})
    : _baseUrl = baseUrl.replaceAll(RegExp(r'/+$'), ''),
      _client = client ?? http.Client();

  final String _baseUrl;
  final http.Client _client;

  Future<BehaviorAnalysisResponse> analyzeBehavior({
    required String imagePath,
    required String petName,
    String notes = '',
  }) async {
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('$_baseUrl/api/v1/ai/analyze-behavior'),
    );
    request.fields['petName'] = petName;
    request.fields['notes'] = notes;
    request.files.add(await http.MultipartFile.fromPath('file', imagePath));

    final response = await _send(request);
    return BehaviorAnalysisResponse(
      mood: _text(response['mood'], 'relaxed'),
      moodScore: _int(response['moodScore'], 6),
      confidence: _double(response['confidence'], 0.6),
      result: _map(response['result']),
    );
  }

  Future<FoodAnalysisResponse> analyzeFood({
    required String imagePath,
    required String petName,
    String productHint = '',
    String notes = '',
  }) async {
    final request = http.MultipartRequest(
      'POST',
      Uri.parse('$_baseUrl/api/v1/ai/analyze-food'),
    );
    request.fields['petName'] = petName;
    request.fields['productHint'] = productHint;
    request.fields['notes'] = notes;
    request.files.add(await http.MultipartFile.fromPath('file', imagePath));

    final response = await _send(request);
    return FoodAnalysisResponse(
      productName: _text(response['productName'], 'Analyzed food package'),
      foodScore: _int(response['foodScore'], 6),
      riskLevel: _text(response['riskLevel'], 'medium').toLowerCase(),
      result: _map(response['result']),
    );
  }

  Future<AiChatResponse> chat({
    required String message,
    String petName = '',
    List<AiChatMessage> history = const <AiChatMessage>[],
  }) async {
    final uri = Uri.parse('$_baseUrl/api/v1/ai/chat');
    final response = await _client
        .post(
          uri,
          headers: <String, String>{'Content-Type': 'application/json'},
          body: jsonEncode(<String, dynamic>{
            'message': message,
            'petName': petName,
            'history': history.map((turn) => turn.toJson()).toList(),
          }),
        )
        .timeout(const Duration(seconds: 35));

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw HttpException(
        'AI service returned ${response.statusCode}',
        uri: uri,
      );
    }
    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('AI service returned an invalid response');
    }
    return AiChatResponse(
      answer: _text(decoded['answer'], 'No answer returned.'),
      source: _text(decoded['source'], 'demo'),
    );
  }

  void close() => _client.close();

  Future<Map<String, dynamic>> _send(http.MultipartRequest request) async {
    final streamed = await _client
        .send(request)
        .timeout(const Duration(seconds: 35));
    final response = await http.Response.fromStream(streamed);
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw HttpException(
        'AI service returned ${response.statusCode}',
        uri: request.url,
      );
    }
    final decoded = jsonDecode(utf8.decode(response.bodyBytes));
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('AI service returned an invalid response');
    }
    return decoded;
  }

  String _text(dynamic value, String fallback) =>
      value is String && value.trim().isNotEmpty ? value.trim() : fallback;

  int _int(dynamic value, int fallback) {
    final number = value is num ? value.round() : int.tryParse('$value');
    return number ?? fallback;
  }

  double _double(dynamic value, double fallback) {
    final number = value is num ? value.toDouble() : double.tryParse('$value');
    return number ?? fallback;
  }

  Map<String, dynamic> _map(dynamic value) {
    if (value is Map<String, dynamic>) return value;
    if (value is Map) return Map<String, dynamic>.from(value);
    return <String, dynamic>{};
  }
}
