import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

class AppPermissions {
  Future<PermissionStatus> galleryPermissionStatus() async {
    PermissionStatus status = PermissionStatus.denied;
    if (Platform.isAndroid) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      if (androidInfo.version.sdkInt <= 32) {
        status = await Permission.storage.status;
      } else {
        status = await Permission.photos.status;
      }
    } else if (Platform.isIOS) {
      status = await Permission.photos.status;
    }
    return status;
  }

  Future<PermissionStatus> requestGalleryPermission() async {
    PermissionStatus status = PermissionStatus.denied;
    if (Platform.isAndroid) {
      final androidInfo = await DeviceInfoPlugin().androidInfo;
      if (androidInfo.version.sdkInt <= 32) {
        status = await Permission.storage.request();
      } else {
        status = await Permission.photos.request();
      }
    } else if (Platform.isIOS) {
      status = await Permission.photos.request();
    }
    return status;
  }

  Future<LocationPermission> locationPermissionStatus() async {
    LocationPermission status = await Geolocator.checkPermission();
    return status;
  }

  Future<LocationPermission> requestLocationPermission() async {
    LocationPermission status = await Geolocator.requestPermission();
    return status;
  }

  Future<PermissionStatus> cameraPermissionStatus() async {
    PermissionStatus status = await Permission.camera.status;
    return status;
  }

  Future<PermissionStatus> requestCameraPermission() async {
    PermissionStatus status = await Permission.camera.request();
    return status;
  }

  Future<PermissionStatus> phoneBookPermissionStatus() async {
    PermissionStatus status = await Permission.contacts.status;
    return status;
  }

  Future<PermissionStatus> requestPhoneBookPermissionRequest() async {
    PermissionStatus status = await Permission.contacts.request();
    return status;
  }

  Future<PermissionStatus> requestStoragePermission() async{
    PermissionStatus status=await Permission.storage.request();
    return status;
  }
  Future<PermissionStatus> storagePermissionStatus() async{
    PermissionStatus status=await Permission.storage.status;
    return status;
  }
}
