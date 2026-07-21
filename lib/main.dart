// import 'package:coffe_shop/admin-ui/main_admin.dart';
// import 'package:coffe_shop/customer-ui/pages/app_main_screen.dart';
// import 'package:coffe_shop/customer-ui/pages/purchase_history_screen.dart';
import 'package:my_coffe/admin-ui/screens/login_page.dart';
import 'package:my_coffe/customer-ui/pages/login.dart';
// import 'package:coffe_shop/customer-ui/pages/splash_screen.dart';
import 'package:my_coffe/customer-ui/provider/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main(List<String> args) {
  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const CoffeShop(),
    ),
  );
}

class CoffeShop extends StatelessWidget {
  const CoffeShop({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: LoginScreen(), debugShowCheckedModeBanner: false);
  }
}
