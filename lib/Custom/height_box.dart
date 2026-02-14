import 'dart:convert';
import 'dart:math';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:location/location.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_match_deadline_bottom_sheet.dart';
import 'package:fantasy_app/Custom/top_snackbar.dart';
import 'package:fantasy_app/Model/sport_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'dart:io' show Platform, exit;
import 'package:fantasy_app/Views/Dashboard/dashboard_view.dart';
import 'package:fantasy_app/main.dart';
//Add sizeBox with height
Widget sb(double size) {
  return SizedBox(height: size);
}
//Add sizeBox with width
Widget sbw(double size) {
  return SizedBox(width: size);
}

void showLocationMessage(String message, BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(content: Text(message)),
  );
}

Map<String,dynamic> convertStringToJson(String data){
  return json.decode(data);
}

Widget divider() {
  return Divider(
    height: 1,
    color: Colors.grey.shade200,
    thickness: 1,
    indent: 1,
    endIndent: 1,
  );
}
Widget dividerWithColor(Color color) {
  return Divider(
    height: 1,
    color: color,
    thickness: 1,
    indent: 1,
    endIndent: 1,
  );
}
Widget verticalDividerWithColor(Color color) {
  return VerticalDivider(
    width: .6,
    color: color,
    thickness: 1,
    indent: 1,
    endIndent: 1,
  );
}
Widget verticalDivider() {
  return const VerticalDivider(
    width: .6,
    color: activeText,
    thickness: 1,
    indent: 1,
    endIndent: 1,
  );
}
Map<String, String> getHeaders(String authToken) {
  Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Authorization': 'Bearer $authToken',
    'License': authToken,
  };
  return headers;
}

Map<String, String> getSocketHeaders(String authToken) {
  Map<String, String> socketHeaders = {'token': 'Bearer $authToken','License':authToken};
  return socketHeaders;
}

Widget showProgressBar() {
  return Container(
    alignment: Alignment.center,
    child: (Platform.isIOS)
        ? const CupertinoActivityIndicator(
        color: splashBgColor,
      radius: 20,
    )
        : const CircularProgressIndicator(
      color: splashBgColor,
    ),
  );
}

void showTopSnackBar(BuildContext context, String message,Color color) {
  final overlay = Overlay.of(context);
  OverlayEntry? overlayEntry;
  overlayEntry = OverlayEntry(
    builder: (context) => TopSnackBar(
      message: message,
      color: color,
      onDismiss: () {
        overlayEntry?.remove();
      },
    ),
  );
  overlay.insert(overlayEntry);
}

void callNextScreen(BuildContext context, String route, {var argument}) {
  Navigator.pushNamed(context, route, arguments: argument);
}
void callNextScreenThen(BuildContext context, String route, Function(dynamic data) then, {var argument}) {
  try{
    Navigator.pushNamed(context, route, arguments: argument).then((data) {
      then(data);
    });
  }catch(e){
    // if (kDebugMode) {
    //   print(e.toString());
    // }
  }
}
void callNextScreenWithEnd(BuildContext context, String route, {var argument}) {
  Navigator.pushReplacementNamed(context, route, arguments: argument);
}

void callNextScreenAndClearStack(BuildContext context, String route,
    {var argument}) {
  try{
    Navigator.pushNamedAndRemoveUntil(context, route, (_) => false,
        arguments: argument);
  }catch(e){
    // if (kDebugMode) {
    //   print(e.toString());
    // }
  }
}

void pop(BuildContext context, {String? data}) {
  Navigator.of(context).pop(data);
}

double deviceHeight(BuildContext context) {
  return MediaQuery.of(context).size.height;
}

double deviceWidth(BuildContext context) {
  return MediaQuery.of(context).size.width;
}

BoxDecoration myInputBorder() {
  return BoxDecoration(
    borderRadius: BorderRadius.circular(8),
    gradient: LinearGradient(
        end: Alignment.centerRight,
        colors: [gradButton1, gradButton2],
        stops: const [0.2, 1.0]),
  );
}
//currency conversion lakhs, crores, thousands short name
String formatToIndianCurrencyShort(dynamic no) {
  double number = double.parse(no.toString());
  if (number >= 10000000) {
    double croreValue = number / 10000000;
    return croreValue == croreValue.toInt()
        ? '${croreValue.toInt()} Cr'
        : '${croreValue.toStringAsFixed(1)} Cr';
  } else if (number >= 100000) {
    double lakhValue = number / 100000;
    return lakhValue == lakhValue.toInt()
        ? '${lakhValue.toInt()} Lk'
        : '${lakhValue.toStringAsFixed(1)} Lk';
  } else if (number >= 1000) {
    double thousandValue = number / 1000;
    return thousandValue == thousandValue.toInt()
        ? '${thousandValue.toInt()}K'
        : '${thousandValue.toStringAsFixed(1)}K';
  } else {
    return number.toInt().toString();
  }
}
//currency conversion lakhs, crores, thousands
String formatToIndianCurrency(dynamic no) {
  dynamic number=double.parse(no.toString()) ;
  if (number >= 10000000) {
    double croreValue = number / 10000000;
    return croreValue == croreValue.toInt()
        ? '${croreValue.toInt()} Crores'
        : '${croreValue.toStringAsFixed(1)} Crores';
  } else if (number >= 100000) {
    double lakhValue = number / 100000;
    return lakhValue == lakhValue.toInt()
        ? '${lakhValue.toInt()} Lakhs'
        : '${lakhValue.toStringAsFixed(1)} Lakhs';
  } else {
    return number.toInt().toString();
  }
}

String calculateTimeUntilMatchStart(int matchStartTimestamp) {
  try {
    DateTime gmtDateTime = DateTime.fromMillisecondsSinceEpoch(matchStartTimestamp, isUtc: true);
    DateTime istDateTime = gmtDateTime.add(const Duration(hours: 5, minutes: 30));
    DateTime currentTime = DateTime.now().toUtc().add(const Duration(hours: 5, minutes: 30));
    Duration difference = istDateTime.difference(currentTime);
    int hours = difference.inHours;
    int minutes = difference.inMinutes.remainder(60);
    int seconds = difference.inSeconds.remainder(60);
    if (difference.isNegative || (hours == 0 && minutes == 0 && seconds == 0)) {
      return 'Complete';
    } else if (hours == 0 && minutes == 0) {
      return '${minutes}m ${seconds}s'; // Show seconds when less than 1 minute remains
    } else if (hours == 0) {
      return '${minutes}m ${seconds}s'; // Show minutes and seconds when less than 1 hour remains
    } else if (difference.inHours > 48) {
      return DateFormat('d MMM').format(istDateTime); // Show date if more than 48 hours remains
    } else if (difference.inHours > 12) {
      return 'Tomorrow'; // Show 'Tomorrow' if between 12 and 48 hours remains
    } else {
      return '${hours}h ${minutes}m'; // Show hours and minutes when between 1 and 12 hours remains
    }
  } catch (e) {
    return '';
  }
}
 //time convert to IST
String formatDateToIST(dynamic value, {String? format}) {
  if (value == null) return '';

  DateTime utcDateTime;

  if (value is int) {
    utcDateTime =
        DateTime.fromMillisecondsSinceEpoch(value, isUtc: true);
  } else {
    utcDateTime = DateTime.parse(value.toString()).toUtc();
  }

  final istDateTime =
  utcDateTime.add(const Duration(hours: 5, minutes: 30));

  return DateFormat(format ?? 'dd MMM, hh:mm a').format(istDateTime);
}

// String formatDateToIST(int gmtTimestamp,{String? format}) {
//   // Convert the GMT timestamp to DateTime
//   DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(gmtTimestamp, isUtc: true);
//   // Convert GMT to IST
//   DateTime istDateTime = dateTime.add(const Duration(hours: 5, minutes: 30));
//   // Format the DateTime to the desired format
//   String formattedDate = DateFormat(format??'dd MMM, hh:mm a').format(istDateTime);
//   return formattedDate;
// }
//time convert to IST check for today
String formatDateStringToToday(String dateString) {
  // Define the input date format
  DateFormat inputFormat = DateFormat('dd MMM, hh:mm a');
  // Parse the input date string
  DateTime inputDate = inputFormat.parse(dateString);
  // Get the current date and time
  DateTime now = DateTime.now();
  // Check if the input date is today
  if (inputDate.month == now.month &&
      inputDate.day == now.day) {
    // Return "Today" with time if the date is today
    return 'Today, ${DateFormat('hh:mm a').format(inputDate)}';
  } else if (inputDate.isBefore(now)) {
    // Return the original date string if the date is in the past
    return dateString;
  } else {
    // Return the original date string for future dates
    return dateString;
  }
}
//check join or not
bool checkJoinVisible(String contestId,int perUserCount,List<TeamData> teamList){
  int count=0;
  for(TeamData team in teamList){
    for(var contestIds in team.contestId??[]){
      if(contestIds==contestId){
        count++;
      }
    }
  }
  if(count < perUserCount){
    return true;
  }else{
    return false;
  }
}

String formatDateString(String dateString, {String? dateFormat , bool? isUtc }) {
  DateTime dateTime = DateTime.parse(dateString);
  if (isUtc??false) {
    dateTime = dateTime.add(const Duration(hours: 5, minutes: 30)); // Convert UTC to IST
  }
  DateFormat formatter = DateFormat(dateFormat??'dd/MM/yyyy');
  return formatter.format(dateTime);
}

TextInputFormatter mobileInputFormatter = FilteringTextInputFormatter.allow(
  RegExp(r'^\d+(?:\.\d+)?$'),
);

double getHeight(double height, BuildContext context) {
  double screenHeight = MediaQuery.of(context).size.height;
  if (screenHeight < 600) {
    // adjust this value based on your needs
    return height * 0.8; // reduce height by 20%
  } else if (screenHeight < 800) {
    // adjust this value based on your needs
    return height * 0.9; // reduce height by 10%
  } else {
    return height;
  }
}

double getWidth(double width, BuildContext context) {
  double screenWidth = MediaQuery.of(context).size.width;
  if (screenWidth < 400) {
    // adjust this value based on your needs
    return width * 0.8; // reduce width by 20%
  } else if (screenWidth < 600) {
    // adjust this value based on your needs
    return width * 0.9; // reduce width by 10%
  } else {
    return width;
  }
}

double getIconSize(double iconSize, BuildContext context) {
  double screenWidth = MediaQuery.of(context).size.width;
  double screenHeight = MediaQuery.of(context).size.height;
  if (screenWidth < 400 || screenHeight < 600) {
    // adjust these values based on your needs
    return iconSize * 0.8; // reduce icon size by 20%
  } else if (screenWidth < 600 || screenHeight < 800) {
    // adjust these values based on your needs
    return iconSize * 0.9; // reduce icon size by 10%
  } else {
    return iconSize;
  }
}
//dd MMM yyyy, hh:mm a' format
String formatToIST(String isoDateString) {
  if (isoDateString.isEmpty) {
    return ''; // Return an empty string or a default value
  }
  try {
    // Parse the ISO date string
    DateTime utcDate = DateTime.parse(isoDateString);

    // Convert to IST (Indian Standard Time) by adding 5 hours 30 minutes offset
    Duration istOffset = const Duration(hours: 5, minutes: 30);
    DateTime istDate = utcDate.add(istOffset);
    // Format the date to 'dd MMM yyyy, hh:mm a' (e.g., 04 Oct 2024, 11:01 AM)
    DateFormat formatter = DateFormat('dd MMM yyyy, hh:mm a');
    return formatter.format(istDate);
  } catch (e) {
    return ''; // Handle parsing errors
  }
}
//responsive content
class ResponsiveUtil {
  static double screenWidth(BuildContext context) =>
      MediaQuery.of(context).size.width;
  static double screenHeight(BuildContext context) =>
      MediaQuery.of(context).size.height;

  static double blockSizeHorizontal(BuildContext context) =>
      screenWidth(context) / 100;
  static double blockSizeVertical(BuildContext context) =>
      screenHeight(context) / 100;

  static double textSize(BuildContext context, double fontSize) {
    double baseDiagonal = sqrt(450 * 450 + 900 * 900);
    double diagonal = sqrt(screenWidth(context) * screenWidth(context) +
        screenHeight(context) * screenHeight(context));
    return fontSize * (diagonal / baseDiagonal);
  }

  static double widthPercentage(BuildContext context, double percentage) {
    return screenWidth(context) * (percentage / 100);
  }

  static double heightPercentage(BuildContext context, double percentage) {
    return screenHeight(context) * (percentage / 100);
  }

  static double radiusPercentage(BuildContext context, double percentage) {
    double minDimension = min(screenWidth(context), screenHeight(context));
    return minDimension * (percentage / 100);
  }
}

class UpperCaseTextFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    return TextEditingValue(
      text: newValue.text.toUpperCase(),
      selection: newValue.selection,
    );
  }
}

String? getSportNameById(List<SportData> sports, String sortId) {
  final sport = sports.firstWhere(
        (sport) => sport.sportsType == sortId,
    orElse: () => SportData(),
  );
  return (sport.name?.isNotEmpty??false) ? sport.name : 'Cricket';
}

matchDeadLineBottomSheet(BuildContext parentContext,) {
  showModalBottomSheet(
    context: parentContext,
    backgroundColor: transparent,
    isDismissible:false,
    enableDrag: false,
    constraints: const BoxConstraints(maxWidth: double.infinity),
    builder: (context) {
      return WillPopScope(
        onWillPop: () async{
          return false;
        },
        child: CustomMatchDeadlineBottomSheet(
          onTap: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                  builder: (context) => const DashBoardView(index: 0)),
                  (Route<dynamic> route) =>
              false, // This clears all previous screens
            );
          },
        ),
      );
    },
  );
}
void showPermissionDialog(BuildContext context,VoidCallback onTap,String title,String subTitle) {
  if (Platform.isAndroid) {
   showAndroidPermissionDialog(context,onTap,title,subTitle);
  } else if (Platform.isIOS) {
    showIOSPermissionDialog(context,onTap,title,subTitle);
  }
}
void showBottomSheetLocation(BuildContext context,void Function()? onPress) {
  showModalBottomSheet(
    isDismissible: false,
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return Container(
        padding: const EdgeInsets.all(16),
     //   height: 300,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Align(alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: (){
                    Navigator.pop(context);
                  },
                    child: const Icon(Icons.close,size: 25,))),
            sb(10),
            SvgPicture.asset(ImagePathConstant.gpsDisable,height: 80,width: 80,),
            sb(10),
            Text(
              LocalizationService().getString('gpsDisabled',StringConstant.gpsDisabled),
              style: TextThemeFile.black20Bold(context),
            ),
            sb(10),
            Text(LocalizationService().getString('gpsDisabledDescription',StringConstant.gpsDisabledDescription),style: TextThemeFile.black14SemiBold(context),textAlign: TextAlign.center,),
            sb(20),
            CustomButton(title: LocalizationService().getString('goToSettings',StringConstant.goToSettings), onPress:onPress, bgColor: mainColor, borderRadius: 12, textStyle: TextThemeFile.white14Bold(context),padding: const EdgeInsets.all(12),)
          ],
        ),
      );
    },
  );
}
void showAndroidPermissionDialog(BuildContext context,VoidCallback onTap,String title,String subTitle) {
  showDialog(
    context: context,
    barrierDismissible:false,
    builder: (context) {
      return AlertDialog(
        backgroundColor: white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        actionsPadding: const EdgeInsets.only(bottom: 16,right: 16),
        contentPadding: const EdgeInsets.only(left: 16,right: 16,top: 8,bottom: 0),
        title: Text(title),
        titlePadding: const EdgeInsets.only(left: 16,top: 16),
        content: Text(subTitle),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close the dialog
            },
            child: Text(LocalizationService().getString('cancel',StringConstant.cancel),style: TextThemeFile.splashBgColor14MediumPoppins(context),),
          ),
          InkWell(
            onTap: onTap,
            child: Text(LocalizationService().getString('openSettings',StringConstant.openSettings),style: TextThemeFile.splashBgColor14MediumPoppins(context),),
          ),
        ],
      );
    },
  );
}

void showIOSPermissionDialog(BuildContext context,VoidCallback onTap,String title,String subTitle) {
  showCupertinoDialog(
    context: context,
    builder: (context) {
      return CupertinoAlertDialog(
        title:   Text( title),
        content:   Text(subTitle),
        actions: [
          CupertinoDialogAction(
            onPressed: () {
              Navigator.pop(context); // Close the dialog
            },
            child: Text(LocalizationService().getString('cancel',StringConstant.cancel),style: TextThemeFile.splashBgColor14MediumPoppins(context),),
          ),
          CupertinoDialogAction(
            onPressed: onTap,
            isDestructiveAction: false,
            child: Text(LocalizationService().getString('openSettings',StringConstant.openSettings),style: TextThemeFile.splashBgColor14MediumPoppins(context),),
          ),
        ],
      );
    },
  );
}

class MarqueeWidget extends StatefulWidget {
  final Widget child;
  final Axis direction;
  final Duration animationDuration, backDuration, pauseDuration;

  const MarqueeWidget({
    super.key,
    required this.child,
    this.direction = Axis.horizontal,
    this.animationDuration = const Duration(milliseconds: 6000),
    this.backDuration = const Duration(milliseconds: 800),
    this.pauseDuration = const Duration(milliseconds: 800),
  });

  @override
  MarqueeWidgetState createState() => MarqueeWidgetState();
}

class MarqueeWidgetState extends State<MarqueeWidget> {
  late ScrollController scrollController;

  @override
  void initState() {
    scrollController = ScrollController(initialScrollOffset: 50.0);
    WidgetsBinding.instance.addPostFrameCallback(scroll);
    super.initState();
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      scrollDirection: widget.direction,
      controller: scrollController,
      child: widget.child,
    );
  }

  void scroll(_) async {
    while (scrollController.hasClients) {
      await Future.delayed(widget.pauseDuration);
      if (scrollController.hasClients) {
        await scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: widget.animationDuration,
          curve: Curves.ease,
        );
      }
      await Future.delayed(widget.pauseDuration);
      if (scrollController.hasClients) {
        await scrollController.animateTo(
          0.0,
          duration: widget.backDuration,
          curve: Curves.easeOut,
        );
      }
    }
  }
}
Future<bool> checkInternetConnection() async {
  var connectivityResult = await Connectivity().checkConnectivity();
  if (connectivityResult.contains(ConnectivityResult.wifi)|| connectivityResult.contains(ConnectivityResult.mobile)) {
    return true;
  }
  return false;
}
bool isValidUrl(String? url) {
  return url != null && url.isNotEmpty && Uri.tryParse(url)?.hasAbsolutePath == true;
}
void requestServiceEnable() async{
  Location location=Location();
  await location.requestService().then((onValue){
    //print('request service stat');
  });
  //print('request service stat1111');
}

class DeveloperModeChecker {
  static  const MethodChannel channel =  MethodChannel('developer_mode');
  //static MethodChannel get _channel => channel;


  static Future<bool> isDeveloperModeEnabled() async {
    try {
      final bool isDevMode = await channel.invokeMethod('isDevMode',{'enable': screenShotPermission});
      // if (kDebugMode) {
      //   print('isDevMode $isDevMode');
      // }
      return isDevMode;
    } on PlatformException catch (_) {
      return false;
    }
  }

  static Future<void> checkAndShowDialog(BuildContext context) async {
    //   bool isDevMode = await isDeveloperModeEnabled();
    //   if (isDevMode ) {
    // //  _showDevModeDialog(context);
    //   }
    //   if(Platform.isAndroid && packageInfo?.installerStore !=StringConstant.playStorePackage){
    //   // showWarningDialog(context);
    //   }
  }
  static void closeDialog(BuildContext context) {
    channel.setMethodCallHandler((call) async{
      if (call.method == "onDeveloperModeDisabled") {
        pop(context);
      }
  });
  }

  static void _showDevModeDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context1) => PopScope(
         canPop: false,
          onPopInvoked: (can){
            if(can){
             return ;
            }
          },
          //context.read<DashboardCubit>().selectTab(0);
        child: AlertDialog(
          title:   Text("Developer Option Enabled",style: TextThemeFile.black16SemiBoldPoppins(context),),
          content: const Text(
              "Developer Option is enabled. Please disable it to continue using the app."),
          actions: [
            TextButton(
              onPressed: ()  async{
                  _openDeveloperSettings();
              },
              child: const Text("Turn Off"),
            ),
            TextButton(
              onPressed: () {
                exit(0);
              }, // Quits the app
              child: const Text("Quit App"),
            ),
          ],
        ),
      ),
    );
  }

  static Future<void> _openDeveloperSettings() async {
    try {
      await channel.invokeMethod('openDevSettings');
    } on PlatformException catch (e) {
     // debugPrint("Error opening Developer Settings: ${e.message}");
    }
  }

  static void showWarningDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => PopScope(
        canPop: false,
        onPopInvoked: (val){
          if(val){
            return ;
          }
        },
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12)
          ),
          title: const Text("Warning"),
          content:   Text("This app is not installed from the Play Store. For security, please install it from Google Play.",
            style: TextThemeFile.black16MediumPoppins(context),),
          actions: [
            TextButton(
              onPressed: () {
                 exit(0);
              },
              child: const Text("OK"),
            ),
          ],
        ),
      ),
    );
  }
}
