import 'package:flutter/material.dart';
import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';

class BannerSlider extends StatelessWidget {
  BannerSlider({super.key});

  final List<String> images = [
    "assets/images/9.png",
    "assets/images/10.png",
    "assets/images/11.png"
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: ImageSlideshow(
        indicatorColor: Colors.blue,
        indicatorBackgroundColor: Colors.grey,
        autoPlayInterval: 3000,
        isLoop: true,
        children: images.map((image) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              image,
              fit: BoxFit.cover,
            ),
          );
        }).toList(),
      ),
    );
  }
}