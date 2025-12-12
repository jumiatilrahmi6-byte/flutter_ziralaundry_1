import '../models/order_model.dart';

class OrderService {
  final List<OrderModel> _orders = [];

  List<OrderModel> getAll() {
    return _orders;
  }

  void add(OrderModel order) {
    _orders.add(order);
  }

  void update(OrderModel order) {
    final index = _orders.indexWhere((o) => o.orderId == order.orderId);
    if (index != -1) {
      _orders[index] = order;
    }
  }

  void delete(String id) {
    _orders.removeWhere((o) => o.orderId == id);
  }
}
