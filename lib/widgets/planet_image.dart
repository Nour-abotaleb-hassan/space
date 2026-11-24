import 'package:flutter/material.dart';

class PlanetImage extends StatelessWidget {
  const PlanetImage({super.key, required this.path, required this.size});

  final String path;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(path, width: size, height: size, fit: BoxFit.contain);
  }
}
