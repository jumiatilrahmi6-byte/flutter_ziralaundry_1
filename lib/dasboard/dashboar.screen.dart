import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Zira Laundry Dashboard"),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Selamat datang di Zira Laundry!",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // ==========================
            // GRID MENU
            // ==========================
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                children: [
                  menuCard(
                    icon: Icons.people,
                    label: "Customers",
                    onTap: () => Navigator.pushNamed(context, "/customers"),
                  ),
                  menuCard(
                    icon: Icons.shopping_bag,
                    label: "Orders",
                    onTap: () => Navigator.pushNamed(context, "/orders"),
                  ),
                  menuCard(
                    icon: Icons.history,
                    label: "History",
                    onTap: () => Navigator.pushNamed(context, "/history"),
                  ),
                  menuCard(
                    icon: Icons.person,
                    label: "Profile",
                    onTap: () => Navigator.pushNamed(context, "/profile"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ===============================
  // Menu Card Component
  // ===============================
  Widget menuCard({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 6,
              offset: Offset(0, 3),
            )
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 50, color: Colors.blue),
            const SizedBox(height: 10),
            Text(
              label,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            )
          ],
        ),
      ),
    );
  }
}
