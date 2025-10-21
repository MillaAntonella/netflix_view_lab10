import 'package:flutter/material.dart';

class TrendingSection extends StatelessWidget {
  const TrendingSection({super.key});

  final List<String> trendingImages = const [
    'https://image.tmdb.org/t/p/w500/trending1.jpg',
    'https://image.tmdb.org/t/p/w500/trending2.jpg',
    'https://image.tmdb.org/t/p/w500/trending3.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: trendingImages.length,
        itemBuilder: (context, index) {
          return Card(
            color: Colors.transparent,
            child: Image.network(trendingImages[index]),
          );
        },
      ),
    );
  }
}
