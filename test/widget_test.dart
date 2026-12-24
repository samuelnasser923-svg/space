import 'package:flutter/material.dart';
import 'package:flutter_inappwebview_platform_interface/flutter_inappwebview_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:space/main.dart';

/// Minimal stand-in for the native web view used by `flutter_3d_controller`.
/// Widget tests run on the host, where no InAppWebView implementation exists.
class _FakeInAppWebViewPlatform extends InAppWebViewPlatform {
  @override
  PlatformInAppWebViewWidget createPlatformInAppWebViewWidget(
    PlatformInAppWebViewWidgetCreationParams params,
  ) {
    return _FakeInAppWebViewWidget(params);
  }
}

class _FakeInAppWebViewWidget extends PlatformInAppWebViewWidget {
  _FakeInAppWebViewWidget(super.params) : super.implementation();

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();

  @override
  void dispose() {}

  @override
  T controllerFromPlatform<T>(PlatformInAppWebViewController controller) {
    throw UnimplementedError();
  }
}

Future<void> _pumpApp(WidgetTester tester) async {
  // The design is laid out for a 375 x 812 phone screen.
  tester.view.physicalSize = const Size(375, 812);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(const SpaceApp());
}

Future<void> _openHome(WidgetTester tester) async {
  await _pumpApp(tester);
  await tester.tap(find.byKey(const Key('login_explore_button')));
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(() {
    InAppWebViewPlatform.instance = _FakeInAppWebViewPlatform();
  });

  testWidgets('Login screen shows the title and the Explore button', (
    WidgetTester tester,
  ) async {
    await _pumpApp(tester);

    expect(find.text('Explore\nThe\nUniverse'), findsOneWidget);
    expect(find.byKey(const Key('login_explore_button')), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
  });

  testWidgets('Explore opens Home with Earth in focus', (
    WidgetTester tester,
  ) async {
    await _openHome(tester);

    expect(
      find.text('Which planet\nwould you like to explore?'),
      findsOneWidget,
    );
    expect(find.byKey(const Key('planets_page_view')), findsOneWidget);
    expect(find.text('Earth'), findsOneWidget);
    expect(find.text('Explore Earth'), findsOneWidget);
  });

  testWidgets('Arrow buttons change the planet in focus', (
    WidgetTester tester,
  ) async {
    await _openHome(tester);

    await tester.tap(find.byKey(const Key('next_planet_button')));
    await tester.pumpAndSettle();
    expect(find.text('Mars'), findsOneWidget);
    expect(find.text('Explore Mars'), findsOneWidget);

    await tester.tap(find.byKey(const Key('previous_planet_button')));
    await tester.pumpAndSettle();
    expect(find.text('Earth'), findsOneWidget);

    await tester.tap(find.byKey(const Key('previous_planet_button')));
    await tester.pumpAndSettle();
    expect(find.text('Venus'), findsOneWidget);
    expect(find.text('Explore Venus'), findsOneWidget);
  });

  testWidgets('Swiping the planet carousel changes the planet in focus', (
    WidgetTester tester,
  ) async {
    await _openHome(tester);

    await tester.fling(
      find.byKey(const Key('planets_page_view')),
      const Offset(-300, 0),
      1000,
    );
    await tester.pumpAndSettle();
    expect(find.text('Mars'), findsOneWidget);
    expect(find.text('Explore Mars'), findsOneWidget);
  });

  testWidgets('Explore planet opens its details screen and back returns', (
    WidgetTester tester,
  ) async {
    await _openHome(tester);

    await tester.tap(find.byKey(const Key('home_explore_button')));
    await tester.pumpAndSettle();

    expect(find.text('Earth: Our Blue Marble'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
    expect(
      find.textContaining('Earth is the only known planet'),
      findsOneWidget,
    );
    expect(find.text('Distance from Sun (km) : 149598026'), findsOneWidget);
    expect(find.text('Surface Area (km²) : 5.10 × 10⁸'), findsOneWidget);
    expect(find.byKey(const Key('back_button')), findsOneWidget);

    await tester.tap(find.byKey(const Key('back_button')));
    await tester.pumpAndSettle();
    expect(find.text('Explore Earth'), findsOneWidget);
  });
}
