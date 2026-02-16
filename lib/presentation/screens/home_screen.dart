import 'package:flutter/material.dart';
import '../widgets/home_action_button.dart';
import '../widgets/home_header.dart';
import '../widgets/home_footer.dart';
import '../widgets/home_appbar.dart';

class HomeScreen extends StatelessWidget {
  static const name = 'home_screen';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> buttons = [
      {
        'text': 'Obtener Fichas',
        'icon': Icons.casino,
        'color': Colors.blue,
        'route': '/get_coin',
      },
      {
        'text': 'Cambiar Efectivo',
        'icon': Icons.euro_symbol,
        'color': Colors.green,
        'route': '/cash_exchange',
      },
    ];

    return Scaffold(
      body: Column(
        children: [
          const HomeHeader(),
          const HomeAppBar(),
          Expanded(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: buttons
                    .map((b) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: HomeActionButton(
                    text: b['text'],
                    icon: b['icon'],
                    color: b['color'],
                    route: b['route'],
                  ),
                ))
                    .toList(),
              ),
            ),
          ),
          const HomeFooter(),
        ],
      ),
    );
  }
}