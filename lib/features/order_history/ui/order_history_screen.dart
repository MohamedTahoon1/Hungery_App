import 'package:flutter/material.dart';
import 'package:hungery/features/order_history/widgets/custome_history_card.dart';

class OrderHistory extends StatelessWidget {
  const OrderHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Order History',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView.builder(
                  itemCount: 10, // Example item count
                  itemBuilder: (context, index) {
                    return CustomCard(
                      title: 'Order food ${index + 1}',
                      subtitle: 'Placed on Jan 1, 2024',
                      trailing: 'Details',
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
