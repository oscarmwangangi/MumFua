class Service {
  final int id;
  final String name;
  final String priceUnit; // 'basket', 'item', 'room', 'service'
  final String? description;
  final bool isActive;

  const Service({
    required this.id,
    required this.name,
    this.priceUnit = 'service',
    this.description,
    this.isActive = true,
  });
}
