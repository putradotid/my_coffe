import 'package:coffe_shop/customer-ui/pages/home_screen.dart';
import 'package:coffe_shop/customer-ui/pages/profile_screen.dart';
import 'package:coffe_shop/customer-ui/pages/shopping_screen.dart';
import 'package:iconsax/iconsax.dart';
// import 'package:flutter/material.dart';

// DATA MENU YANG SUDAH DIPERBARUI
final List<Map<String, dynamic>> menu = [
  {
    'icon_outline': Iconsax.home5, // Ikon Home (outline)
    'icon_solid': Iconsax.home_1, // Ikon Home (solid/terisi)
    'destination': const CoffeeAppHomeScreen(),
  },
  {
    'icon_outline': Iconsax.shopping_bag, // Ikon Shopping (outline)
    'icon_solid': Iconsax.shopping_bag5, // Ikon Shopping (solid/terisi)
    'destination': const ShoppingScreen(),
  },
  {
    'icon_outline': Iconsax.profile_2user5, // Ikon Profile (outline)
    'icon_solid': Iconsax.profile_2user, // Ikon Profile (solid/terisi)
    'destination': const ProfileScreen(),
  },
];
