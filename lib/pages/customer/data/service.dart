class Service {
  final int id;
  final String name;
  final String? description;
  final bool isActive;

  const Service({
    required this.id,
    required this.name,
    this.description,
    this.isActive = true,
  });
}