import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.orange,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          Text(
            "Bitronic",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            children: [
              Icon(Icons.remove_circle_outline,
                  size: 18, color: Colors.black54),
              SizedBox(width: 4),
              Text(
                "sin demo",
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
            ],
          ),
          Row(
            children: [
              Icon(Icons.location_on, size: 18, color: Colors.black54),
              SizedBox(width: 4),
              Text(
                "Calle 123",
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
            ],
          ),
          Row(
            children: [
              Icon(Icons.info_outline, size: 18, color: Colors.black54),
              SizedBox(width: 4),
              Text(
                "v1.0.0",
                style: TextStyle(fontSize: 14, color: Colors.black54),
              ),
            ],
          ),
        ],
      ),
    );
  }
}