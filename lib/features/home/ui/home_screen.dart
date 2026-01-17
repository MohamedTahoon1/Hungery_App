import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hungery/core/helpers/extension.dart';
import 'package:hungery/core/helpers/spacer.dart';
import 'package:hungery/core/theme/app_color.dart';
import 'package:hungery/features/home/widgets/app_bar.dart';
import 'package:hungery/features/home/widgets/card.dart';
import 'package:hungery/features/home/widgets/food_cat.dart';
import 'package:hungery/features/home/widgets/search.dart';
import 'package:hungery/features/product/ui/product_detailed_view.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<String> categories = ['All', 'Combos', 'Sliders', 'Classic'];
  int selectedCategoryIndex = 0;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              elevation: 0,
              pinned: true,
              floating: false,
              scrolledUnderElevation: 0,
              backgroundColor: AppColor.background,
              toolbarHeight: 100.h,
              automaticallyImplyLeading: false,
              flexibleSpace: Padding(
                padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 15.h),
                child: CustomeAppBar(),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Search(),
                    verticalSpace(20),
                    FoodCategories(
                      categories: categories,
                      selectedIndex: selectedCategoryIndex,
                    ),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(childCount: 6, (
                  context,
                  index,
                ) {
                  return GestureDetector(
                    child: CustomeCard(),
                    onTap: () => context.pushNavigation(
                      screenToNavigate: ProductDetailedView(),
                    ),
                  );
                }),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.71.w,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
