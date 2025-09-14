
import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:smart_shop/consts/app_const.dart';
import 'package:smart_shop/product/category_roundedwidget.dart';
import 'package:smart_shop/product/latest_arrival.dart';
import 'package:smart_shop/provider/theme_provider.dart';
import 'package:smart_shop/screens/widgets/app_name.dart';
import 'package:smart_shop/screens/widgets/title_text.dart';
import 'package:smart_shop/services/app_manager.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset(AssetsManager.shoppingCart),
        ),
        title: const AppNameTextWidget(fontSize: 20),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 15),
              SizedBox(
                height: size.height * 0.25,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(50),
                  child: Swiper(
                    autoplay: true,
                    itemBuilder: (BuildContext context, int index) {
                      return Image.asset(
                        AppConst.bannersImage[index],
                        fit: BoxFit.fill,
                      );
                    },
                    itemCount: AppConst.bannersImage.length,
                    pagination: SwiperPagination(
                      builder: DotSwiperPaginationBuilder(
                        activeColor: Colors.red,
                        color: Colors.white,
                      ),
                    ),
                    control: SwiperControl(),
                  ),
                ),
              ),
              SizedBox(height: 15),
              TitlesTextWidget(label: "Latest Arrivals"),
              SizedBox(height: 15.0),
          
              SizedBox(
                height: size.height * 0.2,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return LatestArrivalProductsWidget();
                  },
                ),
              ),
          
              SizedBox(height: 15.0),
              TitlesTextWidget(label: "Categories"),
              SizedBox(height: 15.0),
              GridView.count(
                crossAxisCount: 4,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
          
                children: List.generate(AppConst.CategoriesList.length, (index) {
                  return CategoryRoundedWidget(
                    image: AppConst.CategoriesList[index].image,
                    name: AppConst.CategoriesList[index].name,
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
