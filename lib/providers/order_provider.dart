import 'package:flutter/material.dart';
import '../models/order_model.dart';
import '../services/order_service.dart';

class OrderProvider with ChangeNotifier {
  final OrderService _orderService = OrderService();

  List<OrderModel> _orders = [];
  List<OrderModel> get orders => _orders;

  // AMBIL SEMUA PESANAN (Local)
  void loadOrders() {
    _orders = _orderService.getAll();
    notifyListeners();
  }

  // TAMBAH PESANAN
  void addOrder(OrderModel order) {
    _orderService.add(order);
    loadOrders();
  }

  // UPDATE PESANAN
  void updateOrder(OrderModel order) {
    _orderService.update(order);
    loadOrders();
  }

  // UPDATE STATUS PESANAN
  void updateStatus(String id, String newStatus) {
    final index = _orders.indexWhere((o) => o.orderId == id);
    if (index != -1) {
      final updated = OrderModel(
        orderId: _orders[index].orderId,
        customerId: _orders[index].customerId,
        service: _orders[index].service,
        weight: _orders[index].weight,
        price: _orders[index].price,
        status: newStatus,
        createdAt: _orders[index].createdAt,
      );
      _orderService.update(updated);
      loadOrders();
    }
  }

  // HAPUS PESANAN
  void deleteOrder(String id) {
    _orderService.delete(id);
    loadOrders();
  }
}
