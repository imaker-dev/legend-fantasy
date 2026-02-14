import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';

class AadharVerifySucess extends StatelessWidget {
  const AadharVerifySucess({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(const Duration(seconds: 5),(){
      pop(context);
    });
    return Scaffold(
      backgroundColor: white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            //mainAxisAlignment: MainAxisAlignment.center,
            children: [
              sb(25),
              // Image.asset(ImagePathConstant.verifySucess,repeat: ImageRepeat.noRepeat,fit: BoxFit.cover,height: 250,),
              LottieBuilder.asset(ImagePathConstant.verifySucess),
              Text("Verified", style: TextThemeFile.green32Bold(context),),
              sb(5),
              Container(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                  child: Text("Your identity has been verified",textAlign: TextAlign.center, style: TextThemeFile.black18MediumPoppins(context),)),
              sb(15),
              IntrinsicWidth(
                child: InkWell(
                  onTap: (){
                    pop(context);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: skillScoreMainGradient3,borderRadius: BorderRadius.circular(6)
                    ),
                    child: Text('Go Back',style: TextThemeFile.white14SemiBoldPoppins(context),),
                  ),
                ),
              )

            ],
          ),
        ),
      ),
    );
  }
}
