import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/login_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/all_repo/login_repo.dart';
import 'package:fantasy_app/bloc_files/login_bloc/login_bloc_cubit.dart';

class SetTeamName extends StatefulWidget {
 final bool? isFirstSignupBonus;
 final dynamic bonus;
   const SetTeamName({super.key,this.isFirstSignupBonus,this.bonus});

  @override
  State<SetTeamName> createState() => _SetTeamNameState();
}

class _SetTeamNameState extends State<SetTeamName> {
  final teamNameController = TextEditingController();
  final LoginRepo loginRepo = LoginRepo();
  LoginModel loginData=LoginModel();
  String? message;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: inviteBackground,
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(55),
        child: GradientAppBar(
          title:"Set UserName",
        ),
      ),
      body: BlocProvider(
  create: (context) => LoginBlocCubit(loginRepo),
  child: BlocListener<LoginBlocCubit, LoginBlocState>(
  listener: (context, state) {
    if(state is LoginSuccess) {
      loginData=state.data;
      callNextScreenAndClearStack(context, AppRoute.dashBoardViewPage,
          argument: {'index': 0,
            "bonus":widget.bonus,
            "isFirstSignupBonus":widget.isFirstSignupBonus});
    }
    if(state is LoginLoaded){
      loginData=state.data;
      message = loginData.message;
    //  message = 'You can use current username.';
    }
    if( state is LoginError) {
      message =state.error;
     // message="Username already in use.";
    }
  },
  child: BlocBuilder<LoginBlocCubit, LoginBlocState>(
  builder: (context, state) {
    return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           // Text("Create your unique identity, enter a cool team name!", style: TextThemeFile.black12SemiBoldPoppins(context)),
           // sb(5),
           Text("Username can be changed ONLY once, so choose wisely.", style: TextThemeFile.dividerGradient12Medium(context)),
           // sb(5),
           // Text("Please avoid using your personal info.", style: TextThemeFile.activeText12MediumPoppins(context)),
           sb(20),
            TextFormField(
              controller: teamNameController,
              maxLength: 25,
              decoration: InputDecoration(
                helper: Transform.translate(offset: const Offset(-10, 0),
                child: Text('Min 6 chars (at least 1 letter). No special chars.',style: TextThemeFile.activeText12MediumPoppins(context),)),
                hintText: 'Username',
                hintStyle:  TextThemeFile.activeText14MediumPoppins(context),
                filled: true,
                fillColor:mainColor.withOpacity(.1),
                contentPadding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12.0),
              ),
              inputFormatters: [
                FilteringTextInputFormatter.deny(RegExp(r'\s')), // Prevent spaces
              ],
              onChanged: (value) async {
                if(teamNameController.text.length >4) {
                  await context.read<LoginBlocCubit>().teamNameCheck(
                      teamNameController.text
                  );
                  setState(() {});
                }
              },
            ),
            sb(40),
            (teamNameController.text.length >4) ?Text(message?? "",style: TextThemeFile.black13SemiBoldPoppins(context),):Container(),
            sb(10),
            CustomButton(
              title: LocalizationService().getString(
                  'continueButton', StringConstant.continueButton.toUpperCase()),
              onPress:  teamNameController.text.isNotEmpty
                  ? () async {
                 if(state is !LoginError){
                   await context.read<LoginBlocCubit>().teamNameSet(
                       teamNameController.text
                   );
                 }

              } : null,
              padding: const EdgeInsets.all(10),
              bgColor: teamNameController.text.isNotEmpty
                  ? mainColor : deActiveBtn.withOpacity(.5) ,
              width: deviceWidth(context),
              borderRadius: 5,
              textStyle: TextThemeFile.white16SemiBoldPoppins(context),
            ),
          ],
        ),
      );
  },
)
),
),
    );
  }
}
