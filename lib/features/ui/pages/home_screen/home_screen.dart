import 'package:flutter/material.dart';
import 'widgets/banner_slider.dart';
import 'widgets/category_section.dart';
import 'widgets/product_card.dart';
import 'widgets/search_bar.dart';

class HomeScreen extends StatelessWidget {
   HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

               SearchBarWidget(),

               SizedBox(height: 20),

               BannerSlider(),

               SizedBox(height: 20),

               CategorySection(),

               SizedBox(height: 20),

               ProductCardGrid(),
            ],
          ),
        ),
      ),
    );
  }
}