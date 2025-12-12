import 'package:flutter/material.dart'; 
import 'package:provider/provider.dart';

// =====================
// PROVIDERS
// =====================
import 'providers/auth_provider.dart';
import 'providers/customer_provider.dart';
import 'providers/order_provider.dart';

// =====================
// DATA PROVIDER
// =====================
import 'auth/data/order_data.dart'; 
import 'auth/data/customers_data.dart'; // 

// =====================
// SCREENS
// =====================
import 'auth/login_screen.dart';
import 'auth/register_screen.dart';

import 'dasboard/dashboar.screen.dart';

import 'customers/customers_screen.dart';

import 'auth/orders/order_list_screen.dart';
import 'auth/orders/add_order_screen.dart';
import 'auth/orders/order_detail_screen.dart';

import 'history/history_screen.dart';

import 'profile/profile_screen.dart';

void main() {
  runApp(const ZiraLaundryApp());
}

class ZiraLaundryApp extends StatelessWidget {
  const ZiraLaundryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => CustomerProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),

       
        ChangeNotifierProvider(create: (_) => OrderData()),
        ChangeNotifierProvider(create: (_) => CustomerData()), 
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Zira Laundry",
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.blue),

        // =====================
        // ROUTING
        // =====================
        initialRoute: '/login',
        routes: {
          '/login': (context) => const LoginScreen(),
          '/register': (context) => const RegisterScreen(),

          '/dashboard': (context) => const DashboardScreen(),

          '/customers': (context) => const CustomerScreen(),

          '/orders': (context) => const OrderListScreen(),
          '/add-order': (context) => const AddOrderScreen(),
          '/order-detail': (context) => const OrderDetailScreen(),

          '/history': (context) => const HistoryScreen(),

          '/profile': (context) => const ProfileScreen(),
        },
      ),
    );
  }
}
