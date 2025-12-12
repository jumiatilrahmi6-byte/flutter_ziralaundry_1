import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../auth/data/customers_data.dart';
import 'add_customers_screen.dart';

class CustomerScreen extends StatelessWidget {
  const CustomerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final customers = Provider.of<CustomerData>(context).customers;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Pelanggan"),
        backgroundColor: Colors.blue,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AddCustomerScreen()),
              );
            },
          )
        ],
      ),
      body: customers.isEmpty
          ? const Center(child: Text("Belum ada pelanggan"))
          : ListView.builder(
              itemCount: customers.length,
              itemBuilder: (context, index) {
                final customer = customers[index];
                return ListTile(
                  title: Text(customer.nama),
                  subtitle: Text(customer.telepon),
                  onTap: () {
                    
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Klik ${customer.nama}")),
                    );
                  },
                );
              },
            ),
    );
  }
}
