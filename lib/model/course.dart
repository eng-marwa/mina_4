class Course {
  final String name;
  final String description;
  final double price;
  final int duration; // in hours
  final String instructor;

  Course({
    required this.name,
    required this.description,
    required this.price,
    required this.duration,
    required this.instructor,
  });

  Course copyWith({
    String? name,
    String? description,
    double? price,
    int? duration,
    String? instructor,
  }) {
    return Course(
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      duration: duration ?? this.duration,
      instructor: instructor ?? this.instructor,
    );
  }
}
