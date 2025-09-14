import 'dart:developer';
import 'dart:ui_web';

import 'package:dynamic_height_grid_view/dynamic_height_grid_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smart_shop/product/product_widget.dart';
import 'package:smart_shop/screens/widgets/title_text.dart';
import 'package:smart_shop/services/app_manager.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late TextEditingController searchController;
  @override
  void initState() {
    searchController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Image.asset(AssetsManager.shoppingBasket),
        title: TitlesTextWidget(label: "search products"),
      ),

      body: Column(
        children: [
          TextField(
            controller: searchController,

            decoration: InputDecoration(
              prefixIcon: Icon(Icons.search),

              suffixIcon: Icon(Icons.clear, color: Colors.red),
            ),

            onSubmitted: (value) {
              log("The search item is $value");
            },
          ),

          Expanded(
            child: DynamicHeightGridView(
              itemCount: 120,
              crossAxisCount: 2,
              crossAxisSpacing: 2,
              mainAxisSpacing: 10,
              builder: (ctx, index) {
                return ProductsWidget();
              },
            ),
          ),
        ],
      ),
    );
  }
}
