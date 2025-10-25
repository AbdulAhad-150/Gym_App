// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:fitness_tracking_app/firebase_options.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';

// class NotificationService {
//   static final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//       FlutterLocalNotificationsPlugin();
//   static final FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;

//   // handles messages when the app is in the background or terminated
//   @pragma('vm:entry-point')
//   static Future<void> firebaseMessagingBackgroundHandler(
//     RemoteMessage message,
//   ) async {
//     // firebase must be initialized in background isolate
//     await Firebase.initializeApp(
//       options: DefaultFirebaseOptions.currentPlatform,
//     );
//     // print('Handling a background message: ${message.messageId}');

//     await _initializeLocalNotifications();
//     await _showFlutterNotification(message);
//   }

//   // Initializes Firebase Messaging and local notifications
//   static Future<void> initializeNotification() async {
//     await _initializeLocalNotifications();
//     await firebaseMessaging.requestPermission();

//     // Foreground messages
//     FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
//       await _showFlutterNotification(message);
//     });

//     // When the app is opened via notification from background
//     FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
//       print('App opened from background notification: ${message.data}');
//     });

//     await _getFcmToken();
//     await _getInitialMessage();
//   }

//   // Fetches and prints FCM token (optional)
//   static Future<void> _getFcmToken() async {
//     String? token = await firebaseMessaging.getToken();
//     print("✅ FCM Token: $token");
//   }

//   //  shows local notification when a message is received
//   static Future<void> _showFlutterNotification(RemoteMessage message) async {
//     RemoteNotification? notification = message.notification;
//     Map<String, dynamic>? data = message.data;

//     String title = notification?.title ?? data['title'] ?? 'No Title';
//     String body = notification?.body ?? data['body'] ?? 'No Body';

//     // Android notification config
//     AndroidNotificationDetails androidDetails =
//         const AndroidNotificationDetails(
//           'CHANNEL_ID', // Must be unique
//           'CHANNEL_NAME',
//           channelDescription: 'Notification channel for basic tests',
//           priority: Priority.high,
//           importance: Importance.high,
//         );

//     // iOS notification config
//     DarwinNotificationDetails iosDetails = const DarwinNotificationDetails(
//       presentAlert: true,
//       presentBadge: true,
//       presentSound: true,
//     );

//     // Combine platform-specific settings
//     NotificationDetails notificationDetails = NotificationDetails(
//       android: androidDetails,
//       iOS: iosDetails,
//     );

//     // Initialize FlutterLocalNotificationsPlugin
//     FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//         FlutterLocalNotificationsPlugin();

//     // Show the notification
//     await flutterLocalNotificationsPlugin.show(
//       0, // Notification ID
//       title,
//       body,
//       notificationDetails,
//     );
//   }

//   // initializes local notifications system (both Android and iOS)
//   static Future<void> _initializeLocalNotifications() async {
//     const AndroidInitializationSettings androidSettings =
//         AndroidInitializationSettings('@mipmap/ic_launcher');

//     const DarwinInitializationSettings ioSInit = DarwinInitializationSettings();

//     const InitializationSettings initSettings = InitializationSettings(
//       android: androidSettings,
//       iOS: ioSInit,
//     );

//     await flutterLocalNotificationsPlugin.initialize(
//       initSettings,
//       onDidReceiveNotificationResponse: (NotificationResponse response) {
//         print("User tapped on notification: ${response.payload}");
//       },
//     );
//   }

//   // handles notifications tapped when the app is terminated
//   static Future<void> _getInitialMessage() async {
//     RemoteMessage? message = await firebaseMessaging.getInitialMessage();

//     if (message != null) {
//       print(
//         "App Launched from terminated state via notification : ${message.data}",
//       );
//     }
//   }
// }
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:fitness_tracking_app/firebase_options.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  static final FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;

  // Handles messages when the app is in the background or terminated
  @pragma('vm:entry-point')
  static Future<void> firebaseMessagingBackgroundHandler(
    RemoteMessage message,
  ) async {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );

    await _initializeLocalNotifications();
    await _showFlutterNotification(message);
  }

  // Initializes Firebase Messaging and local notifications
  static Future<void> initializeNotification() async {
    // 🔹 Request iOS permission first
    await firebaseMessaging.requestPermission();

    // 🔹 Request Android 13+ notification permission explicitly
    if (await Permission.notification.isDenied ||
        await Permission.notification.isPermanentlyDenied) {
      await Permission.notification.request();
    }

    await _initializeLocalNotifications();
    await _createDefaultNotificationChannel();

    // Foreground messages
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      await _showFlutterNotification(message);
    });

    // When the app is opened via notification from background
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('📲 App opened from background notification: ${message.data}');
    });

    await _getFcmToken();
    await _getInitialMessage();
  }

  // Fetches and prints FCM token (optional)
  static Future<void> _getFcmToken() async {
    String? token = await firebaseMessaging.getToken();
    print("✅ FCM Token: $token");
  }

  // Shows local notification when a message is received
  static Future<void> _showFlutterNotification(RemoteMessage message) async {
    RemoteNotification? notification = message.notification;
    Map<String, dynamic>? data = message.data;

    String title = notification?.title ?? data['title'] ?? 'No Title';
    String body = notification?.body ?? data['body'] ?? 'No Body';

    const AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
          'CHANNEL_ID', // Must be unique
          'CHANNEL_NAME',
          channelDescription: 'Notification channel for basic tests',
          priority: Priority.high,
          importance: Importance.high,
        );

    const DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await flutterLocalNotificationsPlugin.show(
      0, // Notification ID
      title,
      body,
      notificationDetails,
    );
  }

  // Initializes local notifications system (both Android and iOS)
  static Future<void> _initializeLocalNotifications() async {
    const AndroidInitializationSettings androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings iosInit = DarwinInitializationSettings();

    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosInit,
    );

    await flutterLocalNotificationsPlugin.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        print("👆 User tapped on notification: ${response.payload}");
      },
    );
  }

  // Creates default channel for Android (important for Android 8+)
  static Future<void> _createDefaultNotificationChannel() async {
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'CHANNEL_ID',
      'CHANNEL_NAME',
      description: 'Default channel for fitness app notifications',
      importance: Importance.high,
    );

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);
  }

  // Handles notifications tapped when the app is terminated
  static Future<void> _getInitialMessage() async {
    RemoteMessage? message = await firebaseMessaging.getInitialMessage();

    if (message != null) {
      print(
        "🚀 App launched from terminated state via notification: ${message.data}",
      );
    }
  }
}
