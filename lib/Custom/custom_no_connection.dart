import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:fantasy_app/Utils/app_route.dart';
class CustomNoConnection extends StatelessWidget {
  final VoidCallback? onTap;
  const CustomNoConnection({super.key,this.onTap});

  @override
  Widget build(BuildContext context) {
    return Center(child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SvgPicture.asset(ImagePathConstant.noNetworkFound),
        sb(25),
        Text(StringConstant.connectionLost,style: TextThemeFile.black16SemiBoldPoppins(context),),
        sb(8),
        InkWell(
          borderRadius: BorderRadius.circular(4),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.fromLTRB(8,3 ,8,3),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(4),border: Border.all(color: borderColor)),
            child: Text(StringConstant.retry,),),
        )
      ],
    ),);
  }
}


class NoInternetPage extends StatefulWidget {
  const NoInternetPage({super.key});

  @override
  State<NoInternetPage> createState() => _NoInternetPageState();
}

class _NoInternetPageState extends State<NoInternetPage> {
  bool isCheckingConnection = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: mainColor,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(ImagePathConstant.noNetworkFound),
              sb(25),
              Text(StringConstant.connectionLost,style: TextThemeFile.white16SemiBoldPoppins(context),),
              sb(8),
              Text(
                'Please check your internet connection and try again',
                textAlign: TextAlign.center,style: TextThemeFile.white05Opacity14Medium(context)
              ),
              sb(40),
              ElevatedButton(
                onPressed: isCheckingConnection
                    ? null
                    : () async {
                  setState(() {
                    isCheckingConnection = true;
                  });

                  var connectivityResult = await Connectivity().checkConnectivity();
                  if (connectivityResult != ConnectivityResult.none) {
                    // If connected, go back to splash screen
                    Future.delayed(const Duration(seconds: 4), (){
                      callNextScreenWithEnd(context, AppRoute.splashPage) ;
                    });

                   // Navigator.pushReplacementNamed(context, AppRoute.splashPage);
                  } else {
                    // Still no connection
                    setState(() {
                      isCheckingConnection = false;
                    });
                    showTopSnackBar(context, 'Still no internet connection. Please try again later.', errorToast);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: white,
                  foregroundColor: mainColor,
                  padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                ),
                child: isCheckingConnection
                    ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    color: white,
                    strokeWidth: 3,
                  ),
                )
                    : const Text('Try Again'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}