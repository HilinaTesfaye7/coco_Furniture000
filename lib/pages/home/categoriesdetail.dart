import 'package:flutter/material.dart';
import 'package:projectone/pages/home/All.dart';
import 'package:projectone/pages/home/bed.dart';
import 'package:projectone/pages/home/chair.dart';
import 'package:projectone/pages/home/sofa.dart';

class CategoryDetailPage extends StatelessWidget {
  final String categoryName;

  const CategoryDetailPage({super.key, required this.categoryName});

  @override
  Widget build(BuildContext context) {
    switch (categoryName) {
      case "Bed":
        return const Bed();
      case "Chair":
        return const Chair();
      case "Sofa":
        return const sofa();
      // case "Storage":
      //   return const All();
      // case "Table":
      //   return const Bed();

      default:
        return const All();
    }
  }
}
