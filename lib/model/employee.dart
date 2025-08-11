class Employee {
  final String name;
  final String position;
  final String? phone;
  final String? email;
  final String? imageUrl;
  final String department;

  Employee({
    required this.name,
    required this.position,
    this.phone,
    this.email,
    this.imageUrl,
    required this.department,
  });
}
