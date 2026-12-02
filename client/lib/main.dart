import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

import 'services/notification_service.dart';
import 'screens/guest_mode/guest_mode_dashboard.dart';
import 'services/database_helper.dart';
import 'screens/app_gatekeeper.dart';

import 'package:firebase_messaging/firebase_messaging.dart';

import 'services/web_listener_stub.dart'
    if (dart.library.js) 'services/web_listener.dart';

/// Application entry point and foreground notification synchronization setup.
///
/// Initializes local storage on native platforms and attaches a Firebase Cloud
/// Messaging listener to persist incoming alerts and reports into [DatabaseHelper].
///
void initializeNotificationDatabaseSync() async {
  // Initialise the local database on non-web platforms before processing notifications.
  if (!kIsWeb) {
    await DatabaseHelper.instance.database;
  }

  // Listen for incoming notifications while the app is in the foreground.
  FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
    try {
      if (message.data != null) {
        final Map<String, dynamic> cleanData = Map<String, dynamic>.from(
          message.data,
        );
        if (cleanData.isNotEmpty) {
          print(
            "Foreground raw payload sanitized safely. Ingesting row entries...",
          );
          await DatabaseHelper.instance.insertNotification(cleanData);
        }
      }
    } catch (e) {
      print("Intercepted a foreground payload extraction issue safely: $e");
    }
  });

  // Initialise the web-specific message listener.
  initWebMessageListener();
}

// Application entry point: initialise Flutter and Firebase before launching the app.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await NotificationService.initFirebase();
  initializeNotificationDatabaseSync();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
      ),
      home: Builder(
        builder: (context) {
          // Configure push notifications using the application context.
          NotificationService.setupPushNotifications(context);
          return const AppGatekeeper();
        },
      ),
    );
  }
}
