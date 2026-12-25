import 'package:flutter/material.dart';

class Brand {
  final String name;
  final IconData icon;
  final List<Color> colors;

  const Brand(this.name, this.icon, this.colors);
}

/// Example shops. None of them is a partner of this app.
const sampleBrands = [
  Brand('Amazon', Icons.shopping_cart, [Color(0xFFFF9A56), Color(0xFFFF6A43)]),
  Brand('Starbucks', Icons.local_cafe, [Color(0xFF00C851), Color(0xFF007E33)]),
  Brand('Nike', Icons.sports_basketball, [
    Color(0xFF434343),
    Color(0xFF000000),
  ]),
  Brand('Apple', Icons.phone_iphone, [Color(0xFFBDBDBD), Color(0xFF616161)]),
  Brand('Target', Icons.local_grocery_store, [
    Color(0xFFE53935),
    Color(0xFFB71C1C),
  ]),
];
