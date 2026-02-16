import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PaymentFooter extends StatelessWidget {
  final int total; // total acumulado de todas las máquinas
  final VoidCallback onCash; // acción botón efectivo
  final VoidCallback onCard; // acción botón tarjeta

  const PaymentFooter({
    super.key,
    required this.total,
    required this.onCash,
    required this.onCard,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      color: Colors.black87,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Total acumulado
          Text(
            'TOTAL: $total €',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFFFFF200), // amarillo fosforescente
              shadows: [
                Shadow(
                  color: Colors.orange,
                  offset: Offset(1, 1),
                  blurRadius: 3,
                ),
              ],
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 8),
          // Texto método de pago
          Text(
            'Seleccione método de pago',
            style: TextStyle(
              fontSize: 18,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 12),
          // Botones de pago
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // EFECTIVO
              OutlinedButton(
                onPressed: () {
                  // Navegar a la pantalla de pago en efectivo
                  context.push('/cash_payment', ); // reemplaza la ruta actual

                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.orange, width: 2),
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  backgroundColor: Colors.grey,
                ),
                child: Text(
                  'EFECTIVO',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(width: 16),
              // TARJETA
              OutlinedButton(
                onPressed: onCard,
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.orange, width: 2),
                  padding: EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                  backgroundColor: Colors.grey,
                ),
                child: Text(
                  'TARJETA',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}