// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// /// 🔹 Global notification plugin
// final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//     FlutterLocalNotificationsPlugin();

// /// 🔹 Background handler (MUST be top-level)
// Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   await Firebase.initializeApp();
//   print("🔴 Background message: ${message.notification?.title}");
// }

// void main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   await Firebase.initializeApp();

//   /// 🔹 Register background handler
//   FirebaseMessaging.onBackgroundMessage(
//       firebaseMessagingBackgroundHandler);

//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: HomePage(),
//     );
//   }
// }

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   String fcmToken = "Fetching token...";

//   @override
//   void initState() {
//     super.initState();
//     initNotifications();
//   }

//   /// 🔹 MAIN NOTIFICATION FUNCTION
//   Future<void> initNotifications() async {
//     FirebaseMessaging messaging = FirebaseMessaging.instance;

//     // 🔹 Request permission
//     NotificationSettings settings = await messaging.requestPermission(
//       alert: true,
//       badge: true,
//       sound: true,
//     );

//     print("Permission: ${settings.authorizationStatus}");

//     // 🔹 Get token
//     String? token = await messaging.getToken();
//     setState(() {
//       fcmToken = token ?? "No Token";
//     });

//     print("🔥 FCM Token: $token");

//     // 🔹 Token refresh
//     FirebaseMessaging.instance.onTokenRefresh.listen((newToken) {
//       setState(() {
//         fcmToken = newToken;
//       });
//       print("🔄 New Token: $newToken");
//     });

//     /// 🔹 ANDROID NOTIFICATION CHANNEL
//     const AndroidNotificationChannel channel = AndroidNotificationChannel(
//       'high_importance_channel',
//       'High Importance Notifications',
//       description: 'Used for important notifications',
//       importance: Importance.max,
//     );

//     /// 🔹 INIT LOCAL NOTIFICATIONS
//     const AndroidInitializationSettings androidInit =
//         AndroidInitializationSettings('@mipmap/ic_launcher');

//     const InitializationSettings initSettings =
//         InitializationSettings(android: androidInit);

//     await flutterLocalNotificationsPlugin.initialize(settings: initSettings);

//     /// 🔹 CREATE CHANNEL
//     await flutterLocalNotificationsPlugin
//         .resolvePlatformSpecificImplementation<
//             AndroidFlutterLocalNotificationsPlugin>()
//         ?.createNotificationChannel(channel);

//     /// 🔹 iOS FOREGROUND SETTINGS
//     await FirebaseMessaging.instance
//         .setForegroundNotificationPresentationOptions(
//       alert: true,
//       badge: true,
//       sound: true,
//     );

//     /// 🔹 FOREGROUND MESSAGE
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) {
//       print("🟢 Foreground: ${message.notification?.title}");
//       showNotification(message);
//     });

//     /// 🔹 CLICKED NOTIFICATION
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       print("🟡 Notification clicked!");
//     });

//     /// 🔹 TERMINATED STATE
//     RemoteMessage? initialMessage =
//         await FirebaseMessaging.instance.getInitialMessage();

//     if (initialMessage != null) {
//       print("🚀 Opened from terminated state");
//     }
//   }

//   /// 🔹 SHOW LOCAL NOTIFICATION
//   // Future<void> showNotification(RemoteMessage message) async {
//   //   const AndroidNotificationDetails androidDetails =
//   //       AndroidNotificationDetails(
//   //     'high_importance_channel',
//   //     'High Importance Notifications',
//   //     channelDescription: 'Used for important notifications',
//   //     importance: Importance.max,
//   //     priority: Priority.high,
//   //     icon: '@mipmap/ic_launcher',
//   //   );

//   //   const NotificationDetails notificationDetails =
//   //       NotificationDetails(android: androidDetails);

//   //   await flutterLocalNotificationsPlugin.show(
//   //     message.hashCode,
//   //     message.notification?.title ?? "No Title",
//   //     message.notification?.body ?? "No Body",
//   //     notificationDetails, id: ,
//   //   );
//   // }
// Future<void> showNotification(RemoteMessage message) async {
//   const AndroidNotificationDetails androidDetails =
//       AndroidNotificationDetails(
//     'high_importance_channel',
//     'High Importance Notifications',
//     channelDescription: 'Used for important notifications',
//     importance: Importance.max,
//     priority: Priority.high,
//     icon: '@mipmap/ic_launcher',
//   );

//   const NotificationDetails notificationDetails =
//       NotificationDetails(android: androidDetails);

//   await flutterLocalNotificationsPlugin.show(
//     message.hashCode,
//     message.notification?.title ?? "No Title",
//     message.notification?.body ?? "No Body",
//     notificationDetails,
//   );
// }
//   /// 🔹 TEST BUTTON
//   void testNotification() {
//     showNotification(
//       RemoteMessage(
//         notification: const RemoteNotification(
//           title: "Test Notification",
//           body: "This is a manual test 🚀",
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Push Notification"),
//         centerTitle: true,
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             const SizedBox(height: 20),

//             const Icon(Icons.notifications_active,
//                 size: 80, color: Colors.blue),

//             const SizedBox(height: 20),

//             const Text(
//               "Firebase Push Notifications",
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             ),

//             const SizedBox(height: 20),

//             const Text("FCM Token:",
//                 style: TextStyle(fontWeight: FontWeight.bold)),

//             const SizedBox(height: 10),

//             SelectableText(
//               fcmToken,
//               textAlign: TextAlign.center,
//               style: const TextStyle(fontSize: 12),
//             ),

//             const SizedBox(height: 30),

//             ElevatedButton.icon(
//               onPressed: testNotification,
//               icon: const Icon(Icons.send),
//               label: const Text("Test Notification"),
//             ),

//             const SizedBox(height: 20),

//             const Text(
//               "Use this token in Firebase Console to send notification",
//               textAlign: TextAlign.center,
//               style: TextStyle(color: Colors.grey),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:firebase_messaging/firebase_messaging.dart';

class PushNotification {
  FirebaseMessaging messaging=FirebaseMessaging.instance;
  void requestNotificationPermission() async{
    NotificationSettings settings=await messaging.requestPermission(
      alert: true,
      badge: true,
      criticalAlert: true,
      sound: true);
      if(settings.authorizationStatus==AuthorizationStatus.authorized){
        print("permission granted by user");
      }
    else if(settings.authorizationStatus==AuthorizationStatus.provisional){
      print('permission granted provisionally');
    }
    else{
      print('permission denied by user');
    }
  }
  Future<String> getFcmTocken()async{
    String?tocken=await messaging.getToken();
    print('Tocken:$tocken');
    return tocken!;
  }
}