import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class EMyCarousel extends StatelessWidget {
  const EMyCarousel({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: CarouselSlider(
        options: CarouselOptions(
          height: 165,
          autoPlay: true,
          enlargeCenterPage: true,
        ),
        items: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Colors.red,
            ),
            child: const Center(child: Text('Slide 1')),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Colors.green,
            ),
            child: const Center(child: Text('Slide 2')),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Colors.blue,
            ),
            child: const Center(child: Text('Slide 3')),
          ),
        ],
      ),
    );
  }
}