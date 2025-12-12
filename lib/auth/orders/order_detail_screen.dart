import 'package:flutter/material.dart';
import '../data/order_data.dart';

class OrderDetailScreen extends StatelessWidget {
  const OrderDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Ambil data pesanan dari arguments
    final order = ModalRoute.of(context)!.settings.arguments as Order;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Pesanan"),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Nama Pelanggan: ${order.pelanggan}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text("Layanan: ${order.layanan}", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text("Berat: ${order.berat}", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text("Harga: ${order.harga}", style: const TextStyle(fontSize: 16, color: Colors.green, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text("Status: ${order.status}", style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 8),
            Text("Tanggal: ${order.tanggal.split('T')[0]}", style: const TextStyle(fontSize: 16)),
            
            const SizedBox(height: 30),

            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 30),
                ),
                child: const Text("Kembali", style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
