class Exercise {
  final String id; // local id for list item updates (uuid or name-based)
  String name;
  String weight;
  String reps;
  String sets;
  bool isCompleted;

  Exercise({
    String? id,
    required this.name,
    required this.weight,
    required this.reps,
    required this.sets,
    this.isCompleted = false,
  }) : id = id ?? name; // fallback if you don’t generate uuids

  factory Exercise.fromFirestore(Map<String, dynamic> data) {
    return Exercise(
      id: data['id']?.toString() ?? data['name']?.toString() ?? '',
      name: data['name']?.toString() ?? '',
      weight: data['weight']?.toString() ?? '',
      reps: data['reps']?.toString() ?? '',
      sets: data['sets']?.toString() ?? '',
      isCompleted: (data['isCompleted'] as bool?) ?? false,
    );
  }

  get exercises => null;

  Map<String, dynamic> toFirestore() {
    return {
      'id': id,
      'name': name,
      'weight': weight,
      'reps': reps,
      'sets': sets,
      'isCompleted': isCompleted,
    };
  }
}
