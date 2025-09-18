  import 'package:flutter/material.dart';
  import 'package:ticket_app/bukti_pembayaran.dart';
  import 'package:ticket_app/landing_page.dart';
  import 'package:ticket_app/dashboard_page.dart';
  import 'package:ticket_app/pay_page.dart';

  void main() {
    runApp(const MyApp());
  }

  class MyApp extends StatelessWidget {
    const MyApp({super.key});

    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        title: 'Ticket App',
        debugShowCheckedModeBanner: false,
        initialRoute: '/',
        routes: {
          '/': (context) => const LandingPage(),
          '/dashboard': (context) => const DashboardPage(),
          '/pay': (context) => const PayPage(),
          '/bukti_pembayaran': (context) => const BuktiPembayaran(),
        },
      );
    }
  }
