import 'package:flutter/material.dart';
import 'package:hungery/features/product/widgets/toppings_bar.dart';

class ListOfFoods extends StatelessWidget {
  const ListOfFoods({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(5, (index) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: ToppingCard(
            imageUrl: "assets/images/topping.png",
            title: "Bacons",
            onAdd: () {},
          ),
        );
      }),
    );
  }
}
