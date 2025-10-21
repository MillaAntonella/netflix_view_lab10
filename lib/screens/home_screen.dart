import 'package:flutter/material.dart';
import '../widgets/hero_section.dart';
import '../widgets/trending_section.dart';
import '../widgets/features_section.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: const [
          HeroSection(),
          TrendingSection(),
          FeaturesSection(),
        ],
      ),
    );
  }
}
