import 'package:flutter/material.dart';
import 'package:hungery/core/root/custome_bottom_nav.dart';
import 'package:hungery/core/theme/app_color.dart';
import 'package:hungery/features/cart/ui/cart_screen.dart';
import 'package:hungery/features/home/ui/home_screen.dart';
import 'package:hungery/features/order_history/ui/order_history_screen.dart';
import 'package:hungery/features/profile/ui/profile.dart';

class Root extends StatefulWidget {
  const Root({super.key});

  @override
  State<Root> createState() => _RootState();
}

class _RootState extends State<Root> {
  late PageController pageController;
  late List<Widget> screens;
  int currentIndex = 0;
  @override
  void initState() {
    pageController = PageController(initialPage: 0);

    screens = [HomeScreen(), CartScreen(), OrderHistory(), Profile()];

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: PageView(controller: pageController, children: screens),

        bottomNavigationBar: Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: AppColor.primary,
            borderRadius: BorderRadius.lerp(
              BorderRadius.only(
                topLeft: Radius.circular(2),
                topRight: Radius.circular(2),
              ),
              BorderRadius.zero,
              0.5,
            ),
          ),
          child: CustomeBottomNav(
            currentIndex: currentIndex,
            onTap: (index) {
              setState(() {
                currentIndex = index;
                pageController.jumpToPage(index);
              });
            },
          ),
        ),
      ),
    );
  }
}
