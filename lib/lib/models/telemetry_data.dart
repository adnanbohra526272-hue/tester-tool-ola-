class TelemetryData {
  final double speed;
  final int batteryLevel;
  final double temperature;
  final DateTime timestamp;

  TelemetryData({
    required this.speed,
    required this.batteryLevel,
    required this.temperature,
    required this.timestamp,
  });

  factory TelemetryData.fromJson(Map<String, dynamic> json) {
    return TelemetryData(
      speed: (json['speed'] as num).toDouble(),
      batteryLevel: json['battery'] as int,
      temperature: (json['temp'] as num).toDouble(),
      timestamp: DateTime.now(),
    );
  }
}
