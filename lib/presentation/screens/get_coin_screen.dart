import 'package:flutter/material.dart';
import 'package:bitronic/presentation/screens.dart'; // Asegúrate de tener MachineItem, PaymentFooter, HomeFooter

class GetCoinScreen extends StatefulWidget {
  const GetCoinScreen({super.key});

  static const name = 'get_coin';

  @override
  State<GetCoinScreen> createState() => _GetCoinScreenState();
}

class _GetCoinScreenState extends State<GetCoinScreen> {
  // Lista de 7 máquinas
  final List<Map<String, dynamic>> machines = [
    {'name': 'VR Super Racing', 'imagePath': 'assets/images/vr_1.png', 'price': 5.0},
    {'name': 'Guitar Smasher', 'imagePath': 'assets/images/guitar_smasher.png', 'price': 2.0},
    {'name': 'Crazy guitar II', 'imagePath': 'assets/images/crazy_guitar.png', 'price': 3.0},
    {'name': 'Zombie Frenzy', 'imagePath': 'assets/images/zombie_frenzy.png', 'price': 4.0},
    {'name': 'VR Paraglider', 'imagePath': 'assets/images/vr_paraglider.png', 'price': 3.0},
    {'name': 'VR BeatStar', 'imagePath': 'assets/images/vr_beat.png', 'price': 2.0},
    {'name': 'VR Car Combat', 'imagePath': 'assets/images/vr_car.png', 'price': 3.0},
  ];

  // Cantidades de cada máquina
  final Map<int, int> quantities = {};

  // Calcula el total acumulado de todas las máquinas
  double get totalAllMachines {
    double total = 0;
    for (int i = 0; i < machines.length; i++) {
      int qty = quantities[i] ?? 0;
      total += machines[i]['price'] * qty;
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Obtener monedas')),
      body: Column(
        children: [
          // Lista de máquinas
          Expanded(
            child: ListView.builder(
              itemCount: machines.length,
              itemBuilder: (context, index) {
                final machine = machines[index];
                final qty = quantities[index] ?? 0;
                return MachineItem(
                  name: machine['name'],
                  imagePath: machine['imagePath'],
                  price: machine['price'],
                  quantity: qty,
                  onQuantityChanged: (newQty) {
                    setState(() {
                      quantities[index] = newQty;
                    });
                  },
                );
              },
            ),
          ),

          // Footer 1: Total y botones de pago
          PaymentFooter(
            total: totalAllMachines.toInt(),
            onCash: () {
              // Aquí puedes integrar la lógica de pago en efectivo
              print('Pago en efectivo: ${totalAllMachines.toInt()} €');
            },
            onCard: () {
              // Aquí puedes integrar la lógica de pago con tarjeta
              print('Pago con tarjeta: ${totalAllMachines.toInt()} €');
            },
          ),

          // Footer 2: banner / branding
          HomeFooter(), // tu widget footer existente
        ],
      ),
    );
  }
}