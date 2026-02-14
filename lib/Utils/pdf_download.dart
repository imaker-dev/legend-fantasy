import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path/path.dart' as path;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:open_file/open_file.dart';

class PDFDownloader {
  static final FlutterLocalNotificationsPlugin _notifications = FlutterLocalNotificationsPlugin();
  static bool _isInitialized = false;
  static final Map<int, String> _downloadedFiles = {}; // Store notification ID -> file path
  static int _nextNotificationId = 0;

  static Future<void> _initializeNotifications() async {
    if (_isInitialized) return;

    const initializationSettingsAndroid = AndroidInitializationSettings('@mipmap/icon_legend');
    const initializationSettingsIOS = DarwinInitializationSettings();
    const initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsIOS,
    );

    await _notifications.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        _handleNotificationTap(response);
      },
    );

    _isInitialized = true;
  }

  static void _handleNotificationTap(NotificationResponse response) async {
    final notificationId = int.tryParse(response.payload ?? '');
    if (notificationId != null && _downloadedFiles.containsKey(notificationId)) {
      final filePath = _downloadedFiles[notificationId];
      if (filePath != null) {
        await OpenFile.open(filePath);
      }
    }
  }

  static String _getUniqueFileName(String directory, String fileName) {
    String uniqueFileName = fileName;
    int counter = 1;
    while (File(path.join(directory, uniqueFileName)).existsSync()) {
      final extension = path.extension(fileName);
      final nameWithoutExtension = path.basenameWithoutExtension(fileName);
      uniqueFileName = '$nameWithoutExtension($counter)$extension';
      counter++;
    }
    return uniqueFileName;
  }

  static Future<String?> downloadPDF(String pdfUrl, String fileName) async {
    final notificationId = _nextNotificationId++;

    try {
      await _initializeNotifications();

      // Request storage permissions
      if (Platform.isAndroid) {
        final status = await Permission.storage.request();
        // if (!status.isGranted) {
        //   throw Exception('Storage permissions denied');
        // }
      }

      Directory? directory;
      if (Platform.isAndroid) {
        directory = Directory('/storage/emulated/0/Download');
        if (!await directory.exists()) {
          directory = Directory('/storage/emulated/0/Documents');
        }
      } else {
        final appDir = await getApplicationDocumentsDirectory();
        directory = Directory(appDir.path);
      }
      if (!await directory.exists()) {
        await directory.create(recursive: true);
      }

      // Generate unique filename
      final uniqueFileName = _getUniqueFileName(directory.path, fileName);
      final filePath = path.join(directory.path, uniqueFileName);

      // Show initial notification
      await _showProgressNotification(
        notificationId: notificationId,
        progress: 0,
        fileName: uniqueFileName,
      );

      // Download with progress
      final client = http.Client();
      final request = http.Request('GET', Uri.parse(pdfUrl));
      final response = await client.send(request);

      if (response.statusCode != 200) {
        throw Exception('Failed to download PDF: ${response.statusCode}');
      }

      final file = File(filePath);
      final totalBytes = response.contentLength ?? 0;
      int receivedBytes = 0;

      final sink = file.openWrite();
      await for (final chunk in response.stream) {
        sink.add(chunk);
        receivedBytes += chunk.length;

        // Update progress notification
        final progress = (receivedBytes / totalBytes * 100).round();
        await _showProgressNotification(
          notificationId: notificationId,
          progress: progress,
          fileName: uniqueFileName,
        );
      }
      await sink.close();
      // Store the file path for this notification
      _downloadedFiles[notificationId] = filePath;

      // Show completion notification
      await _showCompletionNotification(
        notificationId: notificationId,
        fileName: uniqueFileName,
        filePath: filePath,
      );

      return filePath;
    } catch (e) {
      // Show error notification
      await _showErrorNotification(
        notificationId: notificationId,
        fileName: fileName,
      );
      return null;
    }
  }

  static Future<void> _showProgressNotification({
    required int notificationId,
    required int progress,
    required String fileName,
  }) async {
    final androidDetails = AndroidNotificationDetails(
      'download_channel',
      'Download Notifications',
      channelDescription: 'Shows download progress',
      importance: Importance.low,
      priority: Priority.low,
      showProgress: true,
      maxProgress: 100,
      progress: progress,
      ongoing: true,
      autoCancel: false,
      channelShowBadge: true,
      // Assign unique notification ID
      tag: 'download_$notificationId',
    );

    final notificationDetails = NotificationDetails(android: androidDetails);

    await _notifications.show(
      notificationId,
      'Downloading $fileName',
      'Download in progress: $progress%',
      notificationDetails,
    );
  }

  static Future<void> _showCompletionNotification({
    required int notificationId,
    required String fileName,
    required String filePath,
  }) async {
    final androidDetails = AndroidNotificationDetails(
      'download_channel',
      'Download Notifications',
      channelDescription: 'Shows download progress',
      importance: Importance.high,
      priority: Priority.high,
      autoCancel: true,
      onlyAlertOnce: true,
      channelShowBadge: true,
      tag: 'download_$notificationId',
    );

    final notificationDetails = NotificationDetails(android: androidDetails);

    await _notifications.show(
      notificationId,
      'Download Complete',
      'Tap to open $fileName',
      notificationDetails,
      payload: notificationId.toString(),
    );
  }

  static Future<void> _showErrorNotification({
    required int notificationId,
    required String fileName,
  }) async {
    final androidDetails = AndroidNotificationDetails(
      'download_channel',
      'Download Notifications',
      channelDescription: 'Shows download progress',
      importance: Importance.high,
      priority: Priority.high,
      tag: 'download_$notificationId',
    );

    final notificationDetails = NotificationDetails(android: androidDetails);

    await _notifications.show(
      notificationId,
      'Download Failed',
      'Failed to download $fileName',
      notificationDetails,
    );
  }
}