class MoodAnalysisDraft {
  const MoodAnalysisDraft({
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

class FoodAnalysisDraft {
  const FoodAnalysisDraft({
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

/// Future camera/gallery + cloud AI implementation plugs in here.
abstract interface class MoodAnalyzer {
  Future<MoodAnalysisDraft> analyze(String imagePath);
}

/// Future OCR + cloud AI implementation plugs in here.
abstract interface class FoodLabelAnalyzer {
  Future<FoodAnalysisDraft> analyze(String imagePath);
}
