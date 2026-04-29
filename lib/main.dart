import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:pushnotification/formpage.dart';




/// 🔹 Local notification plugin

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

/// 🔹 Navigator key (important for navigation from notification)
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

/// 🔹 Background handler (MUST be top-level)
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  print("🔹 Background message: ${message.messageId}");
}

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// 🔹 Initialize Firebase
  await Firebase.initializeApp();

  /// 🔹 Background messages
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  /// 🔹 Init notifications
  await initNotifications();

  runApp(const MyApp());
}

/// 🔹 Initialize notification setup
Future<void> initNotifications() async {
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  /// 🔹 Permission
  await messaging.requestPermission();

  /// 🔹 Get token
  String? token = await messaging.getToken();
  print("🔥 FCM Token: $token");

  /// 🔹 Local notification setup
  const AndroidInitializationSettings androidInit =
      AndroidInitializationSettings('@mipmap/ic_launcher');

  const InitializationSettings initSettings = InitializationSettings(
    android: androidInit,
  );

  await flutterLocalNotificationsPlugin.initialize(
    settings: initSettings,
    onDidReceiveNotificationResponse: (response) {
      navigatorKey.currentState?.push(
        MaterialPageRoute(builder: (_) => Formpage()),
      );
    },
  );

  /// 🔹 Foreground notification
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    showNotification(message);
  });

  /// 🔹 Background click
  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
    navigatorKey.currentState?.push(
      MaterialPageRoute(builder: (_) => Formpage()),
    );
  });

  /// 🔹 Terminated state click
  RemoteMessage? initialMessage = await FirebaseMessaging.instance
      .getInitialMessage();

  if (initialMessage != null) {
    navigatorKey.currentState?.push(
      MaterialPageRoute(builder: (_) => Formpage()),
    );
  }
}

/// 🔹 Show notification
Future<void> showNotification(RemoteMessage message) async {
  const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
    'high_importance_channel',
    'High Importance Notifications',
    channelDescription: 'Used for important notifications',
    importance: Importance.max,
    priority: Priority.high,
  );

  const NotificationDetails notificationDetails = NotificationDetails(
    android: androidDetails,
  );

  await flutterLocalNotificationsPlugin.show(
  id: message.hashCode,
  title: message.notification?.title ?? "No Title",
  body: message.notification?.body ?? "No Body",
  notificationDetails: notificationDetails,
  payload: "data_payload",
);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: Formpage(),
    );
  }
}
