import 'package:flutter/material.dart';

class CustomeCard extends StatelessWidget {
  const CustomeCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(5),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(child: Image.asset('assets/images/food.png')),
            const ListTile(
              title: Text('Hamburger'),
              subtitle: Text('Veggie Burger'),
            ),
            Text("⭐ 4.8"),
          ],
        ),
      ),
    );
  }
}
