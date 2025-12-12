class CustomerModel {
  final String customerId;
  final String name;
  final String phone;
  final int totalTransactions;

  CustomerModel({
    required this.customerId,
    required this.name,
    required this.phone,
    required this.totalTransactions,
  });

  factory CustomerModel.fromMap(Map<String, dynamic> map) {
    return CustomerModel(
      customerId: map['customerId'] ?? '',
      name: map['name'] ?? '',
      phone: map['phone'] ?? '',
      totalTransactions: map['totalTransactions'] ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'customerId': customerId,
      'name': name,
      'phone': phone,
      'totalTransactions': totalTransactions,
    };
  }
}
