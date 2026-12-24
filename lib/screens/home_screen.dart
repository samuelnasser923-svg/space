import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../data/planets.dart';
import '../models/planet.dart';
import '../widgets/circle_arrow_button.dart';
import '../widgets/primary_button.dart';
import '../widgets/space_header.dart';
import 'planet_details_screen.dart';

/// Screen One: swipe between the planets and open the selected one.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  /// The page view is endless in both directions so the carousel wraps
  /// around from Neptune to Mercury and back. The offset keeps Earth as the
  /// first planet shown while still allowing backward swipes.
  static const int _initialPage = 8000 + initialPlanetIndex;
  static const Duration _pageDuration = Duration(milliseconds: 350);

  late final PageController _pageController;
  int _currentIndex = initialPlanetIndex;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _initialPage);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _showPreviousPlanet() {
    _pageController.previousPage(
      duration: _pageDuration,
      curve: Curves.easeInOut,
    );
  }

  void _showNextPlanet() {
    _pageController.nextPage(
      duration: _pageDuration,
      curve: Curves.easeInOut,
    );
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentIndex = page % planets.length;
    });
  }

  void _openPlanetDetails() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PlanetDetailsScreen(planet: planets[_currentIndex]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Planet planet = planets[_currentIndex];
    final double bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: AppColors.black,
      body: Stack(
        children: [
          // App bar: image + gradient, "Explore" title and the subtitle.
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SpaceHeader(
              height: 237,
              child: Stack(
                children: [
                  Positioned(
                    top: 26,
                    left: 0,
                    right: 0,
                    child: Text(
                      'Explore',
                      textAlign: TextAlign.center,
                      style: AppTextStyles.title,
                    ),
                  ),
                  const Positioned(
                    top: 165,
                    left: 20,
                    child: Text(
                      'Which planet\nwould you like to explore?',
                      style: AppTextStyles.title,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Focus area: horizontally swipeable planets.
          Positioned(
            top: 261,
            left: 16,
            right: 16,
            height: 339,
            child: PageView.builder(
              key: const Key('planets_page_view'),
              controller: _pageController,
              onPageChanged: _onPageChanged,
              itemBuilder: (BuildContext context, int index) {
                final Planet pagePlanet = planets[index % planets.length];
                return Image.asset(pagePlanet.imageAsset, fit: BoxFit.contain);
              },
            ),
          ),

          // Selected planet name flanked by the previous / next buttons.
          Positioned(
            top: 638,
            left: 16,
            right: 16,
            height: 43,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: CircleArrowButton(
                    key: const Key('previous_planet_button'),
                    pointingLeft: true,
                    semanticLabel: 'Previous planet',
                    onPressed: _showPreviousPlanet,
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: CircleArrowButton(
                    key: const Key('next_planet_button'),
                    semanticLabel: 'Next planet',
                    onPressed: _showNextPlanet,
                  ),
                ),
                Text(planet.name, style: AppTextStyles.title),
              ],
            ),
          ),

          // Explore button for the planet currently in focus.
          Positioned(
            left: 16,
            right: 16,
            bottom: 22 + bottomInset,
            child: PrimaryButton(
              key: const Key('home_explore_button'),
              label: 'Explore ${planet.name}',
              onPressed: _openPlanetDetails,
            ),
          ),
        ],
      ),
    );
  }
}
