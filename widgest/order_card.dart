import 'package:flutter/material.dart';
import 'package:flutter_ziralaundry_1/models/order_model.dart';

class OrderCard extends StatelessWidget {
  final OrderModel order;
  final VoidCallback? onTap;

  const OrderCard({super.key, required this.order, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      elevation: 2,
      child: ListTile(
        onTap: onTap,
        title: Text(order.service),
        subtitle: Text("Berat: ${order.weight} kg • Status: ${order.status}"),
        trailing: Text(
          "Rp ${order.price}",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
