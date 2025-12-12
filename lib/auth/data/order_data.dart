import 'package:flutter/material.dart';

class Order {
  final String pelanggan;
  final String layanan;
  final String berat;
  final String harga;
  final String status;
  final String tanggal;

  Order({
    required this.pelanggan,
    required this.layanan,
    required this.berat,
    required this.harga,
    required this.status,
    required this.tanggal,
  });
}

class OrderData extends ChangeNotifier {
  final List<Order> _orders = [];

  List<Order> get orders => _orders;

  void addOrder(Order order) {
    _orders.add(order);
    notifyListeners();
  }
}
