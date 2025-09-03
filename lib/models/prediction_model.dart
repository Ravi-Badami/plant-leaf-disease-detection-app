class PredictionResult {
  final String prediction;
  final double confidence;
  final String? description;
  final String? treatment;
  final DateTime timestamp;
  final String imagePath;
  final String deviceName;

  PredictionResult({
    required this.prediction,
    required this.confidence,
    this.description,
    this.treatment,
    required this.timestamp,
    required this.imagePath,
    required this.deviceName,
  });

  factory PredictionResult.fromJson(Map<String, dynamic> json) {
    return PredictionResult(
      prediction: json['prediction'] ?? 'Unknown',
      confidence: (json['confidence'] ?? 0.0).toDouble(),
      description: json['description'],
      treatment: json['treatment'],
      timestamp: json['timestamp'] != null
          ? DateTime.parse(json['timestamp'])
          : DateTime.now(),
      imagePath: json['image_path'] ?? '',
      deviceName: json['device_name'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'prediction': prediction,
      'confidence': confidence,
      'description': description,
      'treatment': treatment,
      'timestamp': timestamp.toIso8601String(),
      'image_path': imagePath,
      'device_name': deviceName,
    };
  }
}
