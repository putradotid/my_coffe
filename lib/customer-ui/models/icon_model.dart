import 'package:my_coffe/customer-ui/pages/home_screen.dart';
import 'package:my_coffe/customer-ui/pages/profile_screen.dart';
import 'package:my_coffe/customer-ui/pages/shopping_screen.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
// import 'package:flutter/material.dart';

// DATA MENU YANG SUDAH DIPERBARUI
final List<Map<String, dynamic>> menu = [
  {
    'icon_outline': Iconsax.home, // Ikon Home (outline)
    'icon_solid': Iconsax.home_1, // Ikon Home (solid/terisi)
    'destination': const CoffeeAppHomeScreen(),
  },
  {
    'icon_outline': Iconsax.shopping_bag, // Ikon Shopping (outline)
    'icon_solid': Iconsax.shopping_bag, // Ikon Shopping (solid/terisi)
    'destination': const ShoppingScreen(),
  },
  {
    'icon_outline': Iconsax.profile_2user, // Ikon Profile (outline)
    'icon_solid': Iconsax.profile_2user, // Ikon Profile (solid/terisi)
    'destination': const ProfileScreen(),
  },
];
