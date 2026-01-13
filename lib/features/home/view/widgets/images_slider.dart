import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class ImagesSlider extends StatefulWidget {
  const ImagesSlider({super.key});

  @override
  State<ImagesSlider> createState() => _ImagesSliderState();
}

class _ImagesSliderState extends State<ImagesSlider> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          options: CarouselOptions(
            onPageChanged: (index, reason) {
              selectedIndex = index;
              setState(() {});
            },
            initialPage: 0,
            enlargeCenterPage: true,

            height: 160,
            scrollDirection: Axis.horizontal,
          ),
          items: [
            Image.asset("assets/images/img1.png"),
            Image.asset("assets/images/img1.png"),
            Image.asset("assets/images/img1.png"),
          ],
        ),
        AnimatedSmoothIndicator(activeIndex: selectedIndex, count: 3),
      ],
    );
  }
}
