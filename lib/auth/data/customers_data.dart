import 'package:flutter/material.dart';

class Customer {
  final String nama;
  final String telepon;

  Customer({required this.nama, required this.telepon});
}

class CustomerData extends ChangeNotifier {
  final List<Customer> _customers = [];

  List<Customer> get customers => _customers;

  void addCustomer(Customer customer) {
    _customers.add(customer);
    notifyListeners(); // 🔹 supaya UI otomatis update
  }
}
