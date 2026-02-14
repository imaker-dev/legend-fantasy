import 'dart:io';
// import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/app_permissions.dart';
// import 'package:flutter_contacts/flutter_contacts.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:path/path.dart' as path;
import 'package:http/http.dart' as http;
import 'package:fast_contacts/fast_contacts.dart';

class AppUtils {
  Future<File?> pickImage(ImageSource source,BuildContext context) async {
    // Check and request permissions
    bool isGranted=false;
    if (source == ImageSource.camera) {
      PermissionStatus status= await AppPermissions().cameraPermissionStatus();
      if(status.isGranted){
        isGranted=true;
      } else if(status.isPermanentlyDenied){
        showPermissionDialog(context, () async {
          pop(context);
          await openAppSettings();
        }, LocalizationService().getString('permissionDenied',StringConstant.permissionDenied),
            LocalizationService().getString('permissionDeniedDetailCamera',StringConstant.permissionDeniedDetailCamera)
            );
      }else if(status.isDenied){
        PermissionStatus status=await AppPermissions().requestCameraPermission();
        if(status.isGranted){
          isGranted=true;
        }
      }
    } else {
      PermissionStatus status = await AppPermissions().galleryPermissionStatus();
      if(status.isGranted){
        isGranted=true;
      }else if(status.isPermanentlyDenied){
        showPermissionDialog(context, () async{
          pop(context);
          await openAppSettings();
        }, LocalizationService().getString('permissionDenied',StringConstant.permissionDenied),
            LocalizationService().getString('permissionDeniedDetailGallery',StringConstant.permissionDeniedDetailGallery)
            );
      }else if(status.isDenied){
        PermissionStatus s=await AppPermissions().requestGalleryPermission();
        if(status.isGranted){
          isGranted=true;
        }
      }
    }
    // If permission is granted, proceed to pick image
    if (isGranted) {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: source,requestFullMetadata: false);

      // Return the selected image file
      if (pickedFile != null) {
        return File(pickedFile.path);
      } else {
        return null;
      }
    } else {
      return null;

    }
  }
  Future<List<Contact>> getContacts(BuildContext context) async {
    bool isPermissionGrant=false;
    PermissionStatus contactPermission=await AppPermissions().phoneBookPermissionStatus();
    if(contactPermission.isDenied){
      PermissionStatus status=await AppPermissions().requestPhoneBookPermissionRequest();
      if(status.isGranted){
        isPermissionGrant=true;
      }
    }else if(contactPermission.isPermanentlyDenied){
      showPermissionDialog(context, () async{
        bool openSett=await openAppSettings();
        if(openSett){
          PermissionStatus contactPermission=await AppPermissions().phoneBookPermissionStatus();
          if(contactPermission.isGranted){
            isPermissionGrant=true;
          }
        }
      }, LocalizationService().getString('permissionDenied',StringConstant.permissionDenied),
          LocalizationService().getString('permissionDeniedDetailContacts',StringConstant.permissionDeniedDetailContacts)
      );
    }else if(contactPermission.isGranted){
      isPermissionGrant=true;
    }
    if(isPermissionGrant){
      List<Contact> contacts = const [];
      List<ContactField> fields =[ContactField.phoneNumbers];

        contacts=await FastContacts.getAllContacts(fields: fields);

      /*List<Contact> contacts = await FlutterContacts.getContacts();
      contacts = await FlutterContacts.getContacts(
        withProperties: true,);
      return contacts;*/
      return contacts;
    }else{
      return [];
    }
  }

  Future<bool> downloadService(String url,BuildContext context,String fileName)async{
    try{
      bool isPermissionGrant=false;
      PermissionStatus status=await AppPermissions().storagePermissionStatus();

      if(status.isGranted){
        isPermissionGrant=true;
      }else if(status.isPermanentlyDenied){
        showPermissionDialog(context, () async{
          bool openSett=await openAppSettings();
          if(openSett){
            PermissionStatus contactPermission=await AppPermissions().storagePermissionStatus();
            if(contactPermission.isGranted){
              isPermissionGrant=true;
            }
          }
        }, LocalizationService().getString('permissionDenied',StringConstant.permissionDenied),
            LocalizationService().getString('permissionDeniedDetailFileSave',StringConstant.permissionDeniedDetailFileSave)
        );
      }else if(status.isDenied){
        PermissionStatus status=await AppPermissions().requestStoragePermission();
        if(status.isGranted){
          isPermissionGrant=true;
        }
      }

      if(isPermissionGrant){
        Directory? downloadsDir;
        if (Platform.isAndroid) {
          downloadsDir = Directory('/storage/emulated/0/Download'); // Default Android Downloads path
        } else if (Platform.isIOS) {
          downloadsDir = await getApplicationDocumentsDirectory(); // iOS: Use app's documents directory
        }

        if (downloadsDir == null) {

        }
        final legend11Folder = Directory(path.join(downloadsDir?.path??'', 'Legend11'));
        if (!legend11Folder.existsSync()) {
          legend11Folder.createSync();
        } else {
        }
        // Full file path
        url="https://tourism.gov.in/sites/default/files/2019-04/dummy-pdf_2.pdf";
        final fileName = path.basename(Uri.parse(url).path);
        final filePath = path.join(legend11Folder.path, fileName);
        final response = await http.get(Uri.parse(url));
        if (response.statusCode == 200) {
          // Save the file
          final file = File(filePath);
          await file.writeAsBytes(response.bodyBytes);

          return true;
        } else {

          return true;
        }
      }else{
       return false;
      }
    }catch(e){
      return false;
    }
  }
}
class DashedLinePainter extends CustomPainter {
  final double dashHeight;
  final double dashSpace;
  final Color color;
  DashedLinePainter({required this.dashHeight, required this.dashSpace, required this.color});
  @override
  void paint(Canvas canvas, Size size) {
    double startY = 0;
    final paint = Paint()
      ..color = color
      ..strokeWidth = .8;
    while (startY < size.height) {
      canvas.drawLine(Offset(0, startY), Offset(0, startY + dashHeight), paint);
      startY += dashHeight + dashSpace;
    }
  }
  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return false;
  }
}
class TooltipArrowPainter extends CustomPainter {
  final Color color;

  TooltipArrowPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    var paint = Paint()..color = color;

    var path = Path();
    path.moveTo(0, size.height);
    path.lineTo(size.width / 2, 0);
    path.lineTo(size.width, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

// class AnalyticsService{
//   final FirebaseAnalytics analytics=FirebaseAnalytics.instance;
//
//   FirebaseAnalyticsObserver getAnalyticsObserver() => FirebaseAnalyticsObserver(analytics: analytics);
//
//   Future<void> logEvent(String eventName,Map<String,Object> parameter) async{
//     await analytics.logEvent(name: eventName,parameters: parameter);
//
//   }
// }

