import 'package:flutter/material.dart';

extension NavigationExtention on BuildContext {
 
  
  get navigator => Navigator.of(this);

  popNavigation() {
    if (navigator.canPop()) {
      navigator.pop();
    }
  }

 pushNavigation({required Widget screenToNavigate}) {
    navigator.push(
      MaterialPageRoute(
        builder: (context) => screenToNavigate,
      ),
    );
  }

  pushAndReplaceNavigation({required Widget screenToNavigate}) {
   navigator.pushAndReplace(
      MaterialPageRoute(
        builder: (context) => screenToNavigate,
      ),
    );  }

  pushAndRemoveUntilNavigation({required Widget screenToNavigate}) {
   navigator.pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (context) => screenToNavigate,
      ),
          (route) => false,
    );
  }
}