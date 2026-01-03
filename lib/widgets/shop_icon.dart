import 'package:flutter/material.dart';

class ShopIcon extends StatelessWidget {
  const ShopIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Icon(Icons.shopping_bag_rounded, color: Colors.black),
        Positioned(
          top: 0,
          right: 0,
          child: CircleAvatar(radius: 5, backgroundColor: Colors.pinkAccent),
        ),
      ],
    );
  }
}

class ShopIcon2 extends StatelessWidget {
  final bool isSelected;
  const ShopIcon2({super.key, required this.isSelected});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Icon(
          Icons.shopping_bag_rounded,
          color: isSelected ? Colors.pinkAccent : Colors.grey,
          size: 30,
        ),
        Positioned(
          top: 0,
          right: 0,
          child: CircleAvatar(
            radius: 8,
            backgroundColor: Colors.pinkAccent,
            child: Text(
              '2',
              style: TextStyle(color: Colors.white, fontSize: 10),
            ),
          ),
        ),
      ],
    );
  }
}
