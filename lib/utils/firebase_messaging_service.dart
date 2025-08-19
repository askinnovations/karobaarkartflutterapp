import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:karobarkart/utils/utils.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';

import '../main.dart' hide message;

class FirebaseNotificationService {
  static FirebaseMessaging firebaseMessaging = FirebaseMessaging.instance;
  static FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();
  static BigPictureStyleInformation? bigPictureStyleInformation;
  static StreamController<String?> selectNotificationStream =
      StreamController<String?>.broadcast();
  static String navigationActionId = 'id_3';
  final StreamController<ReceivedNotification>
      didReceiveLocalNotificationStream =
      StreamController<ReceivedNotification>.broadcast();
  static String darwinNotificationCategoryText = 'textCategory';
  String? selectedNotificationPayload;
  static String darwinNotificationCategoryPlain = 'plainCategory';

  Future initializeLocalService() async {
    final NotificationAppLaunchDetails? notificationAppLaunchDetails =
        await flutterLocalNotificationsPlugin.getNotificationAppLaunchDetails();
    // String initialRoute = HomePage.routeName;
    if (notificationAppLaunchDetails?.didNotificationLaunchApp ?? false) {
      selectedNotificationPayload =
          notificationAppLaunchDetails!.notificationResponse?.payload;
      // initialRoute = SecondPage.routeName;
    }

    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    final List<DarwinNotificationCategory> darwinNotificationCategories =
        <DarwinNotificationCategory>[
      DarwinNotificationCategory(
        darwinNotificationCategoryText,
        actions: <DarwinNotificationAction>[
          DarwinNotificationAction.text(
            'text_1',
            'Action 1',
            buttonTitle: 'Send',
            placeholder: 'Placeholder',
          ),
        ],
      ),
      DarwinNotificationCategory(
        darwinNotificationCategoryPlain,
        actions: <DarwinNotificationAction>[
          DarwinNotificationAction.plain('id_1', 'Action 1'),
          DarwinNotificationAction.plain(
            'id_2',
            'Action 2 (destructive)',
            options: <DarwinNotificationActionOption>{
              DarwinNotificationActionOption.destructive,
            },
          ),
          DarwinNotificationAction.plain(
            navigationActionId,
            'Action 3 (foreground)',
            options: <DarwinNotificationActionOption>{
              DarwinNotificationActionOption.foreground,
            },
          ),
          DarwinNotificationAction.plain(
            'id_4',
            'Action 4 (auth required)',
            options: <DarwinNotificationActionOption>{
              DarwinNotificationActionOption.authenticationRequired,
            },
          ),
        ],
        options: <DarwinNotificationCategoryOption>{
          DarwinNotificationCategoryOption.hiddenPreviewShowTitle,
        },
      )
    ];

    /// Note: permissions aren't requested here just to demonstrate that can be
    /// done later
    final DarwinInitializationSettings initializationSettingsDarwin =
        DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
      defaultPresentAlert: false,
      // onDidReceiveLocalNotification: (int id, String? title, String? body, String? payload) async {
      //   didReceiveLocalNotificationStream.add(
      //     ReceivedNotification(
      //       id: id,
      //       title: title,
      //       body: body,
      //       payload: payload,
      //     ),
      //   );
      // },
      notificationCategories: darwinNotificationCategories,
    );
    final LinuxInitializationSettings initializationSettingsLinux =
        LinuxInitializationSettings(
      defaultActionName: 'Open notification',
      defaultIcon: AssetsLinuxIcon('icons/app_icon.png'),
    );
    final InitializationSettings initializationSettings =
        InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsDarwin,
      macOS: initializationSettingsDarwin,
      linux: initializationSettingsLinux,
    );
    await flutterLocalNotificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse:
          (NotificationResponse notificationResponse) {
        switch (notificationResponse.notificationResponseType) {
          case NotificationResponseType.selectedNotification:
            selectNotificationStream.add(notificationResponse.payload);
            break;
          case NotificationResponseType.selectedNotificationAction:
            if (notificationResponse.actionId == navigationActionId) {
              selectNotificationStream.add(notificationResponse.payload);
            }
            break;
        }
      },
      onDidReceiveBackgroundNotificationResponse: notificationTapBackground,
    );
  }

  static notificationTapBackground(NotificationResponse notificationResponse) {
    // ignore: avoid_print
    print('notification(${notificationResponse.id}) action tapped: '
        '${notificationResponse.actionId} with'
        ' payload: ${notificationResponse.payload}');
    if (notificationResponse.input?.isNotEmpty ?? false) {
      // ignore: avoid_print
      print(
          'notification action tapped with input: ${notificationResponse.input}');
    }
  }

  // static Future<void> requestPermissions() async {
  //   // Request notification permissions
  //   if (!(await Permission.notification.isGranted)) {
  //     await Permission.notification.request();
  //   }
  //
  //   // Request background permission if needed for alarms
  //   if (!(await Permission.manageExternalStorage.isGranted)) {
  //     await Permission.manageExternalStorage.request();
  //   }
  // }

  static initializeService() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      print("------- REMOTE ${message.notification?.apple?.imageUrl}");
      print("------- REMOTE ${message.data}");
      print("------- REMOTE ${message.notification?.toMap()}");
      print("------- REMOTE ${message.notification}");
      if (!(await Permission.notification.isGranted)) {
        Permission.notification.request();
      }
      flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();
      if (Platform.isAndroid) {
        flutterLocalNotificationsPlugin
            .resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin>()
            ?.requestNotificationsPermission();
        flutterLocalNotificationsPlugin
            .resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin>()
            ?.requestExactAlarmsPermission();
        flutterLocalNotificationsPlugin
            .resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin>()
            ?.pendingNotificationRequests();
      }
      if (Platform.isIOS) {
        flutterLocalNotificationsPlugin
            .resolvePlatformSpecificImplementation<
                IOSFlutterLocalNotificationsPlugin>()
            ?.requestPermissions(
              alert: false,
              badge: true,
              sound: false,
            );
      }

      if (message.notification != null) {
        PushNotificationModel model = PushNotificationModel();
        model.title = message.notification!.title;
        model.body = message.notification!.body;
        if ((message.notification?.android?.imageUrl?.isNotEmpty ?? false) &&
            message.notification?.android?.imageUrl != null) {
          final http.Response response = await http
              .get(Uri.parse(message.notification?.android?.imageUrl ?? ''));

          bigPictureStyleInformation = BigPictureStyleInformation(
            ByteArrayAndroidBitmap.fromBase64String(
                base64Encode(response.bodyBytes)),
            largeIcon: ByteArrayAndroidBitmap.fromBase64String(
                base64Encode(response.bodyBytes)),
          );
          // showLog('Image Image ${message.data}');
          showLog('Image Image ${message.notification?.android?.imageUrl}');
        }
        showNotification(model, message);
      } else {
        PushNotificationModel model = PushNotificationModel();
        model.title = message.data["title"];
        model.body = message.data["body"];
        if ((message.notification?.android?.imageUrl?.isNotEmpty ?? false) &&
            message.notification?.android?.imageUrl != null) {
          final http.Response response = await http
              .get(Uri.parse(message.notification?.android?.imageUrl ?? ''));

          bigPictureStyleInformation = BigPictureStyleInformation(
            ByteArrayAndroidBitmap.fromBase64String(
                base64Encode(response.bodyBytes)),
            largeIcon: ByteArrayAndroidBitmap.fromBase64String(
                base64Encode(response.bodyBytes)),
          );
          // showLog('Image Image ${message.data}');
          showLog('Image Image ${message.notification?.android?.imageUrl}');
        }
        showNotification(model, message);
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((event) {
      ///Handle tap here event.data["id"]
      handleFirebaseMessage(event.data);
      showLog("notificationdata :::::: ${event.data}");
    });
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
    firebaseMessaging.requestPermission(
        sound: true, badge: true, alert: true, provisional: true);
    if (!isNotEmptyString(getFcmToken())) {
      firebaseMessaging.getToken().then((String? token) {
        showLog("FCM-TOKEN $token");
        assert(token != null);
        showLog("FCM-TOKEN $token");
        setFcmToken(token!);
        // showSnackBar(title: "fcm token", message: getFcmToken());
      });
    } else {
      // showSnackBar(title: "fcm token", message: getFcmToken());
      showLog("FCM TOKE IS ::::::: ${getFcmToken()}");
    }
  }

  static void handleFirebaseMessage(Map<String, dynamic> data,
      {bool? noNavigate}) async {
    dynamic page;

    final login = getIsLogin();
    getPreference.write(PrefConstants.isBusinessUser, false);
    if (login) {
      // await kHomeController.getUserAppointmentApiCall(() {});
      // Get.offAllAll(() => const HomeScreen());
    } else {
      // Get.offAllAll(() => const SelectCountyScreen());
    }

    if (data.containsKey("appointmentData")) {
      // GetUserAppointmentData appointmentData = GetUserAppointmentData.fromJson(jsonDecode(data["appointmentData"]));
      // kHomeController.selectedAppointment.value = appointmentData;
      // Get.to(() => const AppointmentDetailScreen());
    }
  }

  static showNotification(
      PushNotificationModel data, RemoteMessage notification) async {
    AndroidNotificationDetails android = AndroidNotificationDetails(
      'news_world_channel_id',
      'news_world_channel_name',
      channelDescription: 'news_world_channel_description',
      playSound: true,
      sound: const UriAndroidNotificationSound(
          "android/app/src/main/res/raw/tiwa_ringtone.mp3"),
      // sound: const RawResourceAndroidNotificationSound('tiwa_ringtone'),
      // sound: const RawResourceAndroidNotificationSound("android/app/src/main/res/raw/tiwa_ringtone.mp3"),
      priority: Priority.high,
      importance: Importance.max,
      largeIcon: bigPictureStyleInformation?.bigPicture,
      styleInformation: bigPictureStyleInformation,
      icon: '@mipmap/ic_launcher',
    );

    final documentDirectory = await getApplicationDocumentsDirectory();
    final DateTime date = DateTime.now();
    final file =
        File('${documentDirectory.path}/${date.millisecondsSinceEpoch}.jpg');
    if (notification.notification?.apple?.imageUrl != null &&
        notification.notification?.apple?.imageUrl != '') {
      final response = await http
          .get(Uri.parse(notification.notification?.apple?.imageUrl ?? ''));
      await file.writeAsBytes(response.bodyBytes);
      showLog('iOS Image ===>>>>${notification.notification?.apple?.imageUrl}');
    }
    DarwinNotificationDetails iOS = DarwinNotificationDetails(
      sound: 'tiwa_ringtone.aiff',
      interruptionLevel: InterruptionLevel.timeSensitive,
      attachments: (notification.notification?.apple?.imageUrl != null &&
              notification.notification?.apple?.imageUrl != '')
          ? <DarwinNotificationAttachment>[
              DarwinNotificationAttachment(file.path, hideThumbnail: false)
            ]
          : [],
    );
    NotificationDetails platform =
        NotificationDetails(android: android, iOS: iOS);
    var jsonData = jsonEncode(data);

    // showLog('jsonData jsonData $jsonData');
    // showLog('jsonData jsonData ${data.body}');
    // showLog('jsonData jsonData ${data.title}');
    // showLog('jsonData jsonData ${notification.data}');
    // showLog('jsonData jsonData ${notification.notification?.apple?.imageUrl}');
    await flutterLocalNotificationsPlugin
        .show(Random().nextInt(9999), data.title, data.body, platform,
            payload: jsonData)
        .then((value) {
      handleFirebaseMessage(notification.data);
    });
  }

  static Future<void> _firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    await Firebase.initializeApp();

    print("------- REMOTE BACKGROUND 000 ===> ${message.toMap()}");
    print(
        "------- REMOTE BACKGROUND 000 ===> ${message.notification?.apple?.toMap()}");
    print(
        "------- REMOTE BACKGROUND 111 ===> ${message.notification?.apple?.imageUrl}");
    print("------- REMOTE BACKGROUND 222 ===> ${message.toMap()}");
    print("------- REMOTE BACKGROUND 333 ===> ${message.data}");
    print(
        "------- REMOTE BACKGROUND 444 ===> ${message.notification?.toMap()}");

    // showLog('Handling a background message ${message.messageId}');
    // showSnackBar(title: "Notification", message: "Notification message");
  }
}

class NotificationResponseModel {
  NotificationResponseModel({
    this.status,
    this.success,
    this.message,
  });

  int? status;
  bool? success;
  String? message;

  NotificationResponseModel.fromJson(dynamic json) {
    status = json['status'];
    success = json['success'];
    message = json['message'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['status'] = status;
    map['success'] = success;
    map['message'] = message;
    return map;
  }
}

/*
@JsonSerializable(explicitToJson: true)
class NotificationResponseData {
  NotificationResponseData({
    this.id,
    this.userId,
    this.type,
    this.isRead,
    this.refId,
    this.title,
    this.description,
    this.image,
    this.updatedAt,
    this.createdAt,
    this.isSelected,
  });

  int? id;
  int? userId;
  int? type;
  int? isRead;
  @JsonKey(name: 'ref_id')
  String? refId;
  String? title;
  String? description;
  String? image;
  @JsonKey(name: 'updated_at')
  DateTime? updatedAt;
  @JsonKey(name: 'created_at')
  DateTime? createdAt;

  ///For Developer Use Only
  bool? isSelected;

  factory NotificationResponseData.fromJson(Map<String, dynamic> json) => _$NotificationResponseDataFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationResponseDataToJson(this);
}
*/

class PushNotificationModel {
  PushNotificationModel({this.title, this.body, this.data});

  String? title;
  String? body;
  PushNotificationData? data;

  PushNotificationModel.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    body = json['body'];
    data = json['data'] != null
        ? PushNotificationData.fromJson(json['data'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['title'] = title;
    map['body'] = body;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    return map;
  }
}

class PushNotificationData {
  PushNotificationData(
      {this.id,
      this.title,
      this.createdat,
      this.description,
      this.image,
      this.url});

  int? id;
  String? title;
  String? description;
  String? url;
  String? image;
  String? createdat;

  PushNotificationData.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    url = json['url'];
    image = json['image'];
    createdat = json['createdat'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['title'] = title;
    map['description'] = description;
    map['url'] = url;
    map['image'] = image;
    map['createdat'] = createdat;
    return map;
  }
}

class ReceivedNotification {
  ReceivedNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.payload,
  });

  final int id;
  final String? title;
  final String? body;
  final String? payload;
}
