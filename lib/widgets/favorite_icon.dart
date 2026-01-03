import 'package:design/widgets/circular_icon.dart';
import 'package:flutter/material.dart';

class FavoriteIcon extends StatefulWidget {
  const FavoriteIcon({super.key});

  @override
  State<FavoriteIcon> createState() => _FavoriteIconState();
}

class _FavoriteIconState extends State<FavoriteIcon> {
  bool isFav = true;

  @override
  Widget build(BuildContext context) {
    return CircularIcon(
      icon: Icons.favorite,
      color: isFav ? Colors.red : Colors.black,
      onPressed: () {
        setState(() {
          isFav = !isFav;
        });
      },
    );
  }
}
