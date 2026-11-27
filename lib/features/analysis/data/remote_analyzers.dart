import '../../../core/network/ai_client.dart';
import '../domain/analyzers.dart';

class GeminiMoodAnalyzer implements MoodAnalyzer {
  const GeminiMoodAnalyzer(this._client, {this.petName = 'Pettitude pet'});

  final AiClient _client;
  final String petName;

  @override
  Future<MoodAnalysisDraft> analyze(String imagePath) async {
    try {
      final response = await _client.analyzeBehavior(
        imagePath: imagePath,
        petName: petName,
      );
      final result = Map<String, dynamic>.from(response.result);
      result.putIfAbsent('source', () => 'ai');
      return MoodAnalysisDraft(
        mood: response.mood,
        moodScore: _clamp(response.moodScore, 1, 10, 6),
        confidence: _clampDouble(response.confidence, 0, 1, 0.6),
        result: result,
      );
    } catch (_) {
      return _demo(imagePath);
    }
  }

  MoodAnalysisDraft _demo(String imagePath) {
    final seed = imagePath.hashCode.abs();
    const moods = <String>['relaxed', 'playful', 'alert', 'calm', 'curious'];
    final mood = moods[seed % moods.length];
    return MoodAnalysisDraft(
      mood: mood,
      moodScore: 5 + (seed % 5),
      confidence: 0.55,
      result: <String, dynamic>{
        'source': 'demo',
        'summary': 'Demo behavior result from the uploaded photo.',
        'signals': <String>[
          'Body posture',
          'Facial expression',
          'Activity level',
        ],
        'recommendations': <String>[
          'Log repeated behaviors over several days',
          'Ask a veterinarian if the behavior changes suddenly',
        ],
        'warnings': <String>['Demo result only; not a medical diagnosis.'],
      },
    );
  }
}

class GeminiFoodAnalyzer implements FoodLabelAnalyzer {
  const GeminiFoodAnalyzer(this._client, {this.petName = 'Pettitude pet'});

  final AiClient _client;
  final String petName;

  @override
  Future<FoodAnalysisDraft> analyze(String imagePath) async {
    try {
      final response = await _client.analyzeFood(
        imagePath: imagePath,
        petName: petName,
      );
      final result = Map<String, dynamic>.from(response.result);
      result.putIfAbsent('source', () => 'ai');
      return FoodAnalysisDraft(
        productName: response.productName,
        foodScore: _clamp(response.foodScore, 1, 10, 6),
        riskLevel: response.riskLevel,
        result: result,
      );
    } catch (_) {
      return _demo(imagePath);
    }
  }

  FoodAnalysisDraft _demo(String imagePath) {
    final seed = imagePath.hashCode.abs();
    const risks = <String>['low', 'medium', 'high'];
    return FoodAnalysisDraft(
      productName: 'Analyzed food package',
      foodScore: 5 + (seed % 5),
      riskLevel: risks[seed % risks.length],
      result: <String, dynamic>{
        'source': 'demo',
        'summary': 'Demo food-label result from the uploaded photo.',
        'ingredients': <String>[],
        'recommendations': <String>[
          'Check the ingredient list on the package',
          'Introduce new foods gradually',
        ],
        'warnings': <String>[
          'Demo result only; confirm dietary advice with a veterinarian.',
        ],
      },
    );
  }
}

int _clamp(int value, int min, int max, int fallback) {
  if (value < min || value > max) return fallback;
  return value;
}

double _clampDouble(double value, double min, double max, double fallback) {
  if (value < min || value > max) return fallback;
  return value;
}
