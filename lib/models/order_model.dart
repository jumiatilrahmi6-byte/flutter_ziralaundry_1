class OrderModel {
  final String orderId;
  final String customerId;
  final String service;
  final double weight;
  final double price;
  final String status;
  final DateTime createdAt;

  OrderModel({
    required this.orderId,
    required this.customerId,
    required this.service,
    required this.weight,
    required this.price,
    required this.status,
    required this.createdAt,
  });

  factory OrderModel.fromMap(Map<String, dynamic> map) {
    return OrderModel(
      orderId: map['orderId'] ?? '',
      customerId: map['customerId'] ?? '',
      service: map['service'] ?? '',
      weight: (map['weight'] ?? 0).toDouble(),
      price: (map['price'] ?? 0).toDouble(),
      status: map['status'] ?? 'Baru',
      createdAt: DateTime.tryParse(map['createdAt'] ?? '') ?? DateTime.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'orderId': orderId,
      'customerId': customerId,
      'service': service,
      'weight': weight,
      'price': price,
      'status': status,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}
