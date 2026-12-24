import 'package:flutter/material.dart';
import 'package:flutter_3d_controller/flutter_3d_controller.dart';

import '../core/app_theme.dart';
import '../models/planet.dart';
import '../widgets/circle_arrow_button.dart';
import '../widgets/space_header.dart';

/// Screen Two: in-depth information about the selected planet.
class PlanetDetailsScreen extends StatefulWidget {
  const PlanetDetailsScreen({super.key, required this.planet});

  final Planet planet;

  @override
  State<PlanetDetailsScreen> createState() => _PlanetDetailsScreenState();
}

class _PlanetDetailsScreenState extends State<PlanetDetailsScreen> {
  static const double _contentHeight = 1096;
  static const Duration _fadeDuration = Duration(milliseconds: 250);

  final Flutter3DController _controller = Flutter3DController();

  bool _modelLoaded = false;
  bool _modelFailed = false;

  void _onModelLoaded(String _) {
    if (!mounted) return;
    setState(() => _modelLoaded = true);
    // Slowly spin the planet so the 3D model is alive on screen.
    _controller.startRotation(rotationSpeed: 12);
  }

  void _onModelError(String _) {
    if (!mounted) return;
    setState(() => _modelFailed = true);
  }

  @override
  Widget build(BuildContext context) {
    final Planet planet = widget.planet;
    final bool showPlaceholder = !_modelLoaded || _modelFailed;

    return Scaffold(
      backgroundColor: AppColors.black,
      body: SingleChildScrollView(
        child: SizedBox(
          height: _contentHeight,
          width: double.infinity,
          child: Stack(
            children: [
              // App bar: image + gradient, back button, planet name and title.
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 144,
                child: SpaceHeader(
                  height: 144,
                  child: Stack(
                    children: [
                      Positioned(
                        top: 26,
                        left: 0,
                        right: 0,
                        child: IgnorePointer(
                          child: Text(
                            planet.name,
                            textAlign: TextAlign.center,
                            style: AppTextStyles.title,
                          ),
                        ),
                      ),
                      Positioned(
                        top: 101,
                        left: 18,
                        child: Text(planet.title, style: AppTextStyles.title),
                      ),
                      // Added last so it stays above the centered planet name
                      // and always receives taps.
                      Positioned(
                        top: 22,
                        left: 16,
                        child: CircleArrowButton(
                          key: const Key('back_button'),
                          pointingLeft: true,
                          semanticLabel: 'Back',
                          onPressed: () => Navigator.of(context).maybePop(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // 3D model of the selected planet.
              Positioned(
                top: 153,
                left: 16,
                right: 16,
                height: 343,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    AnimatedOpacity(
                      opacity: showPlaceholder ? 1 : 0,
                      duration: _fadeDuration,
                      child: Image.asset(
                        planet.imageAsset,
                        fit: BoxFit.contain,
                        excludeFromSemantics: true,
                      ),
                    ),
                    if (!_modelFailed)
                      Positioned.fill(
                        // Model viewer auto-frames the model to fill its
                        // canvas; the inset keeps the planet the same size as
                        // the globe in the design.
                        child: Padding(
                          padding: const EdgeInsets.all(10),
                          child: Flutter3DViewer(
                            key: ValueKey('planet_3d_${planet.name}'),
                            src: planet.modelAsset,
                            controller: _controller,
                            progressBarColor: Colors.transparent,
                            onLoad: _onModelLoaded,
                            onError: _onModelError,
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              // About section.
              const Positioned(
                top: 532,
                left: 18,
                child: Text('About', style: AppTextStyles.title),
              ),
              Positioned(
                top: 576,
                left: 18,
                right: 16,
                child: Text(planet.description, style: AppTextStyles.body),
              ),

              // Planet facts.
              for (int i = 0; i < planet.stats.length; i++)
                Positioned(
                  top: 811 + i * 36,
                  left: 18,
                  right: 16,
                  child: Text(planet.stats[i].text, style: AppTextStyles.stat),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
