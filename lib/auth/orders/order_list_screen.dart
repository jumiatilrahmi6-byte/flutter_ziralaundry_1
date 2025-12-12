import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/order_data.dart';

class OrderListScreen extends StatelessWidget {
  const OrderListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = Provider.of<OrderData>(context).orders;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Pesanan"),
        backgroundColor: Colors.blue,
      ),
      body: orders.isEmpty
          ? const Center(
              child: Text(
                "Belum ada pesanan",
                style: TextStyle(fontSize: 16),
              ),
            )
          : ListView.builder(
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    title: Text(order.pelanggan),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Layanan: ${order.layanan}"),
                        Text("Berat: ${order.berat}"),
                        Text("Tanggal: ${order.tanggal.split("T")[0]}"),
                        Text("Status: ${order.status}"),
                      ],
                    ),
                    trailing: Text(order.harga,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, color: Colors.green)),
                    onTap: () {
                      // Bisa tambah navigasi ke Order Detail nanti
                      Navigator.pushNamed(context, '/order-detail',
                          arguments: order);
                    },
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, '/add-order');
        },
        backgroundColor: Colors.blue,
        child: const Icon(Icons.add),
      ),
    );
  }
}
