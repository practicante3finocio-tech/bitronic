import 'package:bitronic/presentation/screens/cash_exchange.dart';
import 'package:bitronic/presentation/screens/get_coin_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:bitronic/presentation/screens.dart';
import 'package:bitronic/presentation/screens/loading_screen.dart';


final appRouter = GoRouter(
  initialLocation: '/intro_screen',
  routes: [
    GoRoute(
      path: '/intro_screen',
      name: IntroScreen.name,
      builder: (context, state) => const IntroScreen(),
    ),
    GoRoute(
      path: '/home_screen',
      name: HomeScreen.name,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/loading_screen',
      name: LoadingScreen.name,
      builder: (context, state) => const LoadingScreen(),
    ),
    GoRoute(
      path: '/get_coin',
      name: GetCoinScreen.name,
      builder: (context, state) => const GetCoinScreen(),
    ),

    GoRoute(
      path: '/cash_exchange',
      name: CashExchange.name,
      builder: (context, state) => const CashExchange(),
    ),

    GoRoute(
      path: '/cash_payment',
      name: CashPaymentScreen.name,
      builder: (context, state) => const CashPaymentScreen(),
    ),
  ],
);
