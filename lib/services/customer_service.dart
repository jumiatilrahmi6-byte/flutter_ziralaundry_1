import '../models/customer_model.dart';

class CustomerService {
  final List<CustomerModel> _customers = [];

  List<CustomerModel> getAll() {
    return _customers;
  }

  void add(CustomerModel customer) {
    _customers.add(customer);
  }

  void update(CustomerModel customer) {
    final index = _customers.indexWhere(
      (c) => c.customerId == customer.customerId,
    );
    if (index != -1) {
      _customers[index] = customer;
    }
  }

  void delete(String id) {
    _customers.removeWhere((c) => c.customerId == id);
  }
}
