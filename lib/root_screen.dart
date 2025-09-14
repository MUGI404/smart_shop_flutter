import 'package:flutter/material.dart';
import 'package:iconly/iconly.dart';
import 'package:smart_shop/screens/cart_screen.dart';
import 'package:smart_shop/screens/home_screen.dart';
import 'package:smart_shop/screens/profile_screen.dart';
import 'package:smart_shop/screens/search_screen.dart';

class RootScreen extends StatefulWidget {
  const RootScreen({super.key});

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {

  late List<Widget> screens;
  int currentScreen =0;

  late PageController controller;

  @override
  void initState() {
    // TODO: implement initState

    screens = [
      HomeScreen(), SearchScreen(), CartScreen(), ProfileScreen()

    ];
    controller = PageController(initialPage: currentScreen);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(

        physics: NeverScrollableScrollPhysics(),
        controller: controller,
        children: screens,
      ),

      bottomNavigationBar: NavigationBar(
        selectedIndex: currentScreen,


        onDestinationSelected: (index){
          setState(() {
            currentScreen =index;
          });
          controller.jumpToPage(currentScreen);

        },
        destinations: [
          NavigationDestination(icon: Icon(Icons.home), label: "Home"),

          NavigationDestination(
            selectedIcon: Icon(IconlyBold.activity),
            icon: Icon(IconlyLight.search),
            label: "Search",
          ),

          NavigationDestination(
            selectedIcon: Icon(IconlyBold.activity),
            icon: Icon(Icons.shopping_bag),
            label: "Cart",
          ),

          NavigationDestination(
            selectedIcon: Icon(IconlyBold.activity),
            icon: Icon(Icons.person),
            label: "Person",
          ),
        ],
      ),
    );
  }
}
