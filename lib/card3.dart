import 'package:flutter/material.dart';
import 'package:myapp/fooderlich_theme.dart';

class Card3 extends StatelessWidget {
  const Card3({super.key});

  // 1
  final String category = 'Editor\'s Choice';
  final String title = 'The Art of Dough';
  final String description = 'Learn to make the perfect bread.';
  final String chef = 'Ray Wenderlich';

  // 2
  @override
  Widget build(BuildContext context) {
    // 3
  return Center(
  child: Container(
    padding: const EdgeInsets.all(16),
    constraints: const BoxConstraints.expand(width: 350, height: 450),
    decoration: const BoxDecoration(
      image: DecorationImage(
        image: AssetImage('assets/images/padthai.jpg'),
        fit: BoxFit.cover,
      ),
      borderRadius: BorderRadius.all(Radius.circular(10.0)),
    ), // End of BoxDecoration
    
    // MOVE THE CHILD HERE
    child: Stack(
      children: [
        Text(category, style: FooderlichTheme.darkTextTheme.bodyLarge!.copyWith(color: const Color.fromARGB(255, 134, 0, 0))),
        Positioned(
          top: 20,
          child: Text(title, style: FooderlichTheme.darkTextTheme.titleLarge!.copyWith(color: const Color.fromARGB(255, 155, 0, 0))),
        ),
        Positioned(
          bottom: 30,
          right: 0,
          child: Text(description, style: FooderlichTheme.darkTextTheme.bodyLarge!.copyWith(color: const Color.fromARGB(255, 128, 0, 0))),
        ),
        Positioned(
          bottom: 10,
          right: 0,
          child: Text(chef, style: FooderlichTheme.darkTextTheme.bodyLarge!.copyWith(color: const Color.fromARGB(255, 124, 0, 0))),
        )
      ],
    ),
  ),
);
  }
}