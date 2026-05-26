// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:overmorrow/main.dart';
import 'package:overmorrow/services/preferences_service.dart';

void main() {
  testWidgets('App loads smoke test', (WidgetTester tester) async {
    // Initialize mock preferences
    SharedPreferences.setMockInitialValues({
      'Language': 'English',
      'Temperature': '˚C',
      'Precipitation': 'mm',
      'Wind': 'm/s',
      'Time mode': '12 hour',
      'Radar haptics': true,
      'Image source': 'network',
      'Search provider': 'weatherapi',
      'Layout order': ['sunstatus', 'rain indicator', 'hourly', 'alerts', 'radar', 'daily', 'air quality'],
      'Text scale': 1.0,
      'LastPlaceN': 'New York',
      'LastCord': '40.7128, -74.0060',
    });

    await PreferenceUtils.init();

    final commonProviders = [
      ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ChangeNotifierProvider(create: (_) => SettingsProvider()),
    ];

    // Build our app and trigger a frame.
    await tester.pumpWidget(
      MultiProvider(
        providers: commonProviders,
        child: const MyApp(),
      ),
    );

    // Verify that MyApp is successfully pumped
    expect(find.byType(MyApp), findsOneWidget);
  });
}

