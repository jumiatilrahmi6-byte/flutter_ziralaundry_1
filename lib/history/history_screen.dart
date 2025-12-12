import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../auth/data/order_data.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = Provider.of<OrderData>(context).orders;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Riwayat Pesanan"),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: orders.isEmpty
          ? const Center(child: Text("Belum ada riwayat pesanan"))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: orders.length,
              itemBuilder: (context, index) {
                final order = orders[index];
                Color statusColor;
                switch (order.status) {
                  case "Selesai":
                    statusColor = Colors.green;
                    break;
                  case "Diambil":
                    statusColor = Colors.blue;
                    break;
                  case "Proses":
                    statusColor = Colors.orange;
                    break;
                  default:
                    statusColor = Colors.grey;
                }

                return HistoryItem(
                  nama: order.pelanggan,
                  layanan: order.layanan,
                  tanggal: order.tanggal.split("T")[0], // ambil tanggal saja
                  berat: order.berat,
                  harga: order.harga,
                  status: order.status,
                  color: statusColor,
                );
              },
            ),
    );
  }
}

class HistoryItem extends StatelessWidget {
  final String nama;
  final String layanan;
  final String tanggal;
  final String berat;
  final String harga;
  final String status;
  final Color color;

  const HistoryItem({
    super.key,
    required this.nama,
    required this.layanan,
    required this.tanggal,
    required this.berat,
    required this.harga,
    required this.status,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            nama,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Layanan: $layanan"),
              Text(tanggal),
            ],
          ),
          const SizedBox(height: 4),
          Text("Berat: $berat"),
          Text("Harga: $harga"),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Chip(
                label: Text(
                  status,
                  style: const TextStyle(color: Colors.white),
                ),
                backgroundColor: color,
              ),
              TextButton(
                onPressed: () {
                  // nanti bisa ditambahkan detail order
                },
                child: const Text("Detail"),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
