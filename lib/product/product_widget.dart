import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:smart_shop/consts/app_const.dart';
import 'package:smart_shop/screens/widgets/subtitle_text.dart';
import 'package:smart_shop/screens/widgets/title_text.dart';

class ProductsWidget extends StatelessWidget {
  const ProductsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(50),

            child: FancyShimmerImage(imageUrl: AppConst.imageurl),
          ),
          SizedBox(height: 10),
          Row(
            children: [
              Flexible(
                flex: 2,
                child: TitlesTextWidget(
                  label: "Airforce" ,
                  fontSize: 18,
                  maxLines: 2,
                ),
              ),

              Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    flex: 5,
                    child: SubtitleTextWidget(
                      label: "1550\$",
                      fontWeight: FontWeight.w600,
                      color: Colors.blue,
                    ),
                  ),
              Flexible(
                 child: Material(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.lightBlue,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(12),
                      
                        onTap: () {},
                      
                        splashColor: Colors.red,
                      
                        child: Icon(Icons.add_shopping_cart_outlined),
                ),
              ),
              ),
            
            ],
              ),
          ),
        ],
      ),
        ]
      )
    );
  }
}
