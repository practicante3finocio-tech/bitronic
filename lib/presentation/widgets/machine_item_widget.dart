import 'package:flutter/material.dart';

class MachineItem extends StatefulWidget {
  final String name;
  final String imagePath; // Imagen de la máquina
  final double price;
  final int quantity;
  final ValueChanged<int> onQuantityChanged;

  const MachineItem({
    super.key,
    required this.name,
    required this.imagePath,
    required this.price,
    required this.quantity,
    required this.onQuantityChanged,
  });

  @override
  State<MachineItem> createState() => _MachineItemState();
}

class _MachineItemState extends State<MachineItem> {
  int quantity = 0;

  @override
  Widget build(BuildContext context) {
    int total = (widget.price * quantity).toInt();
    int priceInt = widget.price.toInt();

    return Container(
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: [Colors.yellow, Colors.orange, Colors.yellow],
          stops: [0.0, 0.5, 1.0],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: EdgeInsets.all(6), // grosor del borde
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: [Colors.white, Colors.black],
              stops: [0.0, 0.25],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            children: [
              // Precio € en esquina superior izquierda
              _PriceTag(price: priceInt),
              // Fila principal: imagen, nombre, cantidad y total
              Padding(
                padding: const EdgeInsets.only(top: 36.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Imagen + nombre (texto completo)
                    _MachineImageAndName(
                      imagePath: widget.imagePath,
                      name: widget.name,
                    ),
                    Spacer(), // empuja cantidad + total a la derecha
                    // Selector de cantidad
                    _QuantitySelector(
                      quantity: quantity,
                      onIncrement: () {
                        setState(() => quantity++);
                        widget.onQuantityChanged(quantity); // <--- actualizar al padre
                      },
                      onDecrement: () {
                        if (quantity >= 1) {
                          setState(() => quantity--);
                          widget.onQuantityChanged(quantity); // <--- actualizar al padre
                        }
                      },
                    ),
                    SizedBox(width: 12),
                    // Total
                    _TotalContainer(total: total),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Sub-widget Precio € en esquina superior izquierda
class _PriceTag extends StatelessWidget {
  final int price;

  const _PriceTag({required this.price});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      child: Stack(
        children: [
          Text(
            '$price €',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              foreground: Paint()
                ..style = PaintingStyle.stroke
                ..strokeWidth = 3
                ..color = Colors.orange,
            ),
          ),
          Text(
            '$price €',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFFFFF200),
            ),
          ),
        ],
      ),
    );
  }
}

/// Sub-widget Imagen + Nombre
class _MachineImageAndName extends StatelessWidget {
  final String imagePath;
  final String name;

  const _MachineImageAndName({
    required this.imagePath,
    required this.name,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min, // no ocupa todo el Row
      children: [
        Image.asset(imagePath, width: 100, height: 100),
        SizedBox(width: 12),
        Flexible(
          child: Text(
            name,
            style: TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
      ],
    );
  }
}

/// Sub-widget Selector de cantidad
class _QuantitySelector extends StatelessWidget {
  final int quantity;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  const _QuantitySelector({
    required this.quantity,
    required this.onIncrement,
    required this.onDecrement,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.yellow),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: onDecrement,
            icon: Icon(Icons.remove),
            iconSize: 20,
            padding: EdgeInsets.zero,
            constraints: BoxConstraints(),
          ),
          SizedBox(width: 4),
          Text(quantity.toString(), style: TextStyle(fontSize: 16)),
          SizedBox(width: 4),
          IconButton(
            onPressed: onIncrement,
            icon: Icon(Icons.add),
            iconSize: 20,
            padding: EdgeInsets.zero,
            constraints: BoxConstraints(),
          ),
        ],
      ),
    );
  }
}

/// Sub-widget Total
class _TotalContainer extends StatelessWidget {
  final int total;

  const _TotalContainer({required this.total});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.yellow),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        'TOTAL $total €',
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    );
  }
}