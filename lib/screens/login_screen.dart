import 'package:flutter/material.dart';

import '../core/app_theme.dart';
import '../data/planets.dart';
import '../models/planet.dart';
import '../widgets/primary_button.dart';
import '../widgets/space_header.dart';
import 'home_screen.dart';

/// Screen Zero: the "Explore The Universe" landing screen.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  static const String _planetAsset = 'assets/images/login_planet.webp';

  bool _precacheStarted = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Warm the image cache while the user is still on the landing screen so
    // the Home carousel and header appear without a flash of empty space.
    if (_precacheStarted) return;
    _precacheStarted = true;
    for (final String asset in <String>[
      SpaceHeader.imageAsset,
      for (final Planet planet in planets) planet.imageAsset,
    ]) {
      precacheImage(AssetImage(asset), context);
    }
  }

  void _openHome(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      backgroundColor: AppColors.black,
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          // The design was drawn at 375px width; scale the artwork with the
          // screen width so its crop stays the same on every phone.
          final double scale = constraints.maxWidth / 375;

          return Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              // Layer one: planet artwork.
              Positioned(
                left: -398 * scale,
                top: 33 * scale,
                width: 740 * scale,
                height: 746 * scale,
                child: Image.asset(
                  _planetAsset,
                  fit: BoxFit.fill,
                  excludeFromSemantics: true,
                ),
              ),
              // Layer two: page title, centered in the screen.
              const Positioned(
                left: 16,
                top: 319,
                child: Text(
                  'Explore\nThe\nUniverse',
                  style: AppTextStyles.loginTitle,
                ),
              ),
              // Layer three: button at the bottom of the screen.
              Positioned(
                left: 16,
                right: 16,
                bottom: 22 + bottomInset,
                child: PrimaryButton(
                  key: const Key('login_explore_button'),
                  label: 'Explore',
                  onPressed: () => _openHome(context),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
