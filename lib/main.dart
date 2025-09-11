import 'package:ecommerce_app/pages/account_page.dart';
import 'package:ecommerce_app/pages/cart_itemsaples.dart';
import 'package:ecommerce_app/pages/chat_feature.dart';
import 'package:ecommerce_app/pages/home_page_cart.dart';
import 'package:ecommerce_app/pages/sign_up.dart';
import 'package:flutter/material.dart';
import 'pages/login_page.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: 'LoginPage',
      routes: {
        'LoginPage': (context) => const LoginPage(),
        'AccountPage': (context) => const ProfilePage(),
        'CartPage': (context) => const CartPage(),
        'HomePage': (context) => const HomePage(),
        'ChatFeature': (context) => const HomePageScreen(),
        'Register': (context) => const RegisterPage(),




      },
    );
  }
}
