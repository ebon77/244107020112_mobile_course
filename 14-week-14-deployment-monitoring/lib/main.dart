import 'dart:ui';

import 'package:flutter/material.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Telemetry Error Handler Setup (Firebase Crashlytics guard)
  FlutterError.onError = (errorDetails) {
    // Non-sensitive telemetry recording placeholder:
    // FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
    debugPrint('Crashlytics Fatal Error caught: ${errorDetails.exception}');
  };

  PlatformDispatcher.instance.onError = (error, stack) {
    // Non-sensitive telemetry recording placeholder:
    // FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
    debugPrint('Platform Error caught: $error');
    return true;
  };

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Deployment & Monitoring',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const DeploymentHomePage(),
    );
  }
}

class DeploymentHomePage extends StatefulWidget {
  const DeploymentHomePage({super.key});

  @override
  State<DeploymentHomePage> createState() => _DeploymentHomePageState();
}

class _DeploymentHomePageState extends State<DeploymentHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
    // Non-sensitive Analytics Event logging placeholder:
    // FirebaseAnalytics.instance.logEvent(
    //   name: 'beta_feedback_sent',
    //   parameters: {'screen_name': 'home', 'counter_value': _counter},
    // );
    debugPrint('Analytics Event: beta_feedback_sent (counter: $_counter)');
  }

  void _triggerTestError() {
    // Triggering a non-fatal test error for verification
    debugPrint('Triggering test telemetry error...');
    throw Exception('Simulated non-fatal telemetry test error');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Week 14 Deployment & Monitoring'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Candidate Release: v1.0.0+2'),
            const SizedBox(height: 12),
            Text(
              'Counter: $_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _triggerTestError,
              icon: const Icon(Icons.bug_report),
              label: const Text('Trigger Test Telemetry Error'),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
