import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomeBottomNav extends StatefulWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  CustomeBottomNav({Key? key, required this.currentIndex, required this.onTap})
    : super(key: key);

  @override
  State<CustomeBottomNav> createState() => _CustomeBottomNavState();
}

class _CustomeBottomNavState extends State<CustomeBottomNav> {
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      onTap: widget.onTap,
      currentIndex: widget.currentIndex,
      elevation: 0,
      backgroundColor: Colors.transparent,
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.white,
      unselectedItemColor: Colors.white54,
      items: const [
        BottomNavigationBarItem(icon: Icon(CupertinoIcons.home), label: 'Home'),
        BottomNavigationBarItem(icon: Icon(CupertinoIcons.cart), label: 'Cart'),
        BottomNavigationBarItem(
          icon: Icon(Icons.local_dining),
          label: 'OrderHistory',
        ),
        BottomNavigationBarItem(
          icon: Icon(CupertinoIcons.profile_circled),
          label: 'Profile',
        ),
      ],
    );
  }
}
