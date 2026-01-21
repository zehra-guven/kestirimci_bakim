class Machine {
  final String id;
  final String name;
  final String status;
  final int health;
  final double temp;
  final int speed;
  final int spindleLoad;
  final int vibration;
  final String imagePath;

  Machine({
    required this.id,
    required this.name,
    required this.status,
    required this.health,
    required this.temp,
    required this.speed,
    required this.spindleLoad,
    required this.vibration,
    required this.imagePath,
  });

  factory Machine.fromJson(Map<String, dynamic> json) {
    return Machine(
      id: json['id'],
      name: json['name'],
      status: json['status'],
      health: json['health'],
      temp: (json['temp'] as num).toDouble(),
      speed: json['speed'],
      spindleLoad: json['spindleLoad'],
      vibration: json['vibration'],
      imagePath: json['imagePath'],
    );
  }
}
