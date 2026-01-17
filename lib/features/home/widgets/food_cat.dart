// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:hungery/core/theme/app_color.dart';
import 'package:hungery/features/home/widgets/tab_bar.dart';

// ignore: must_be_immutable
class FoodCategories extends StatefulWidget {
  final List categories;
  late int selectedIndex;
  FoodCategories({
    Key? key,
    required this.categories,
    required this.selectedIndex,
  }) : super(key: key);

  @override
  State<FoodCategories> createState() => _FoodCategoriesState();
}

class _FoodCategoriesState extends State<FoodCategories> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(widget.categories.length, (index) {
          return GestureDetector(
            onTap: () {
              setState(() {
                widget.selectedIndex = index;
              });
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 1.5),
              child: CustomeTabBar(
                category: "${widget.categories[index]}",
                backgroundColor: widget.selectedIndex == index
                    ? AppColor.primary
                    : Colors.grey.shade300,
              ),
            ),
          );
        }),
      ),
    );
  }
}
