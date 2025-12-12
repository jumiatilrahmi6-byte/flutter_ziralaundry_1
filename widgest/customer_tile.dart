import 'package:flutter/material.dart';
import 'package:flutter_ziralaundry_1/models/customer_model.dart';

class CustomerTile extends StatelessWidget {
  final CustomerModel customer;
  final VoidCallback? onTap;

  const CustomerTile({super.key, required this.customer, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(child: Text(customer.name[0].toUpperCase())),
        title: Text(
          customer.name,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text("Telp: ${customer.phone}"),
        trailing: Text(
          "${customer.totalTransactions}x",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
      ),
    );
  }
}
