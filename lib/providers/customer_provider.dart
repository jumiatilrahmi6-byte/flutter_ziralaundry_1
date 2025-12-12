import 'package:flutter/material.dart';
import '../models/customer_model.dart';
import '../services/customer_service.dart';

class CustomerProvider with ChangeNotifier {
  final CustomerService _customerService = CustomerService();

  List<CustomerModel> _customers = [];
  List<CustomerModel> get customers => _customers;

  // LOAD DATA
  void loadCustomers() {
    _customers = _customerService.getAll();
    notifyListeners();
  }

  // TAMBAH
  void addCustomer(CustomerModel customer) {
    _customerService.add(customer);
    loadCustomers();
  }

  // UPDATE
  void updateCustomer(CustomerModel customer) {
    _customerService.update(customer);
    loadCustomers();
  }

  // DELETE
  void deleteCustomer(String id) {
    _customerService.delete(id);
    loadCustomers();
  }
}
