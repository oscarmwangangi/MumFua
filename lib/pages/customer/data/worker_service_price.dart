class WorkerServicePrice {
  final String id;
  final String? workerServiceId;
  final String optionName;
  final int price;

  const WorkerServicePrice({
    required this.id,
    this.workerServiceId,
    required this.optionName,
    required this.price,
  });
}
