import 'package:flutter/material.dart';




class CashPaymentScreen extends StatelessWidget {
  const CashPaymentScreen({super.key});

  static const name = 'cash_payment';


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Pago en efectivo',
          style: TextStyle(
            color: Colors.yellow,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: false,
        backgroundColor: Colors.black,
        elevation: 2,
      ),
      body: Column(
        children: [
          SizedBox(height: 24), // opcional: espacio arriba
          Text(
            'Pantalla de pago en efectivo',
            style: TextStyle(fontSize: 18),
          ),
        ],
      ),
    );
  }
}