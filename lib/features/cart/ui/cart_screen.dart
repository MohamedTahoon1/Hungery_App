import 'package:flutter/material.dart';
import 'package:hungery/core/helpers/extension.dart';
import 'package:hungery/core/widgets/custome_total_btm.dart';
import 'package:hungery/features/cart/widgets/custome_card.dart';
import 'package:hungery/features/checkout/ui/check_out_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // Mock product prices for 6 items
  final List<double> prices = [25, 30, 15, 10, 20, 40];

  // Each card’s quantity
  List<int> counts = List.generate(6, (_) => 1);

  // Calculate total
  double get total {
    double sum = 0;
    for (int i = 0; i < counts.length; i++) {
      sum += counts[i] * prices[i];
    }
    return sum;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: 6,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: CustomeCard_Cart(
                      count: counts[index],
                      onAdd: () {
                        setState(() {
                          counts[index]++;
                        });
                      },
                      onremove: () {
                        setState(() {
                          if (counts[index] > 1) counts[index]--;
                        });
                      },
                    ),
                  );
                },
              ),
            ),
            CustomTotalBtm(
              price: "\$${total.toStringAsFixed(2)}",
              onPressed: () =>
                  context.pushNavigation(screenToNavigate: CheckOutScreen()),
            ),
          ],
        ),
      ),
    );
  }
}
