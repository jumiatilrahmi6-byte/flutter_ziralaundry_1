import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/order_data.dart';

class AddOrderScreen extends StatefulWidget {
  const AddOrderScreen({super.key});

  @override
  State<AddOrderScreen> createState() => _AddOrderScreenState();
}

class _AddOrderScreenState extends State<AddOrderScreen> {
  final TextEditingController pelangganController = TextEditingController();
  final TextEditingController beratController = TextEditingController();

  String? selectedLayanan;

  final List<String> layananList = [
    "Cuci Lipat",
    "Cuci Setrika",
    "Setrika Saja",
    "Express"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tambah Pesanan"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: pelangganController,
              decoration: InputDecoration(
                labelText: "Nama Pelanggan",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: beratController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Berat (kg)",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 12),

            DropdownButtonFormField(
              decoration: InputDecoration(
                labelText: "Pilih Layanan",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              items: layananList
                  .map((item) => DropdownMenuItem(
                        value: item,
                        child: Text(item),
                      ))
                  .toList(),
              onChanged: (value) => setState(() => selectedLayanan = value),
            ),

            const Spacer(),

            // Tombol Simpan
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  if (pelangganController.text.isEmpty ||
                      beratController.text.isEmpty ||
                      selectedLayanan == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Lengkapi semua data!")),
                    );
                    return;
                  }

                  // ===== LOGIKA HARGA BERBEDA TIAP LAYANAN =====
                  int hargaPerKg;
                  switch (selectedLayanan) {
                    case "Cuci Lipat":
                      hargaPerKg = 10000;
                      break;
                    case "Cuci Setrika":
                      hargaPerKg = 12000;
                      break;
                    case "Setrika Saja":
                      hargaPerKg = 8000;
                      break;
                    case "Express":
                      hargaPerKg = 15000;
                      break;
                    default:
                      hargaPerKg = 10000;
                  }

                  double berat = double.parse(beratController.text);
                  int totalHarga = (berat * hargaPerKg).toInt();

                  // ===== BUAT ORDER =====
                  final order = Order(
                    pelanggan: pelangganController.text,
                    layanan: selectedLayanan!,
                    berat: "$berat kg",
                    harga: "Rp $totalHarga",
                    status: "Baru",
                    tanggal: DateTime.now().toIso8601String(),
                  );

                  // ===== SIMPAN KE PROVIDER =====
                  Provider.of<OrderData>(context, listen: false).addOrder(order);

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Pesanan berhasil ditambahkan!")),
                  );

                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text(
                  "Simpan Pesanan",
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
