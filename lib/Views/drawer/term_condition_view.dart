import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/all_repo/comman_repo.dart';
import 'package:fantasy_app/bloc_files/comman_bloc/comman_cubit.dart';
import 'package:webview_flutter/webview_flutter.dart';


class TermConditionView extends StatefulWidget {
  final String screenName;

  const TermConditionView({super.key, required this.screenName});

  @override
  State<TermConditionView> createState() => _TermConditionViewState();
}

class _TermConditionViewState extends State<TermConditionView> {
   late WebViewController controller;
  CommanRepo commanRepo = CommanRepo();
  String screenName="";
  bool isNotLoading=false;


  @override
  void initState() {
    super.initState();
    controller = WebViewController();
    controller.setBackgroundColor(transparent);
    controller.setJavaScriptMode(JavaScriptMode.unrestricted);
    controller.setNavigationDelegate(NavigationDelegate(
      onPageStarted: (url) async{
        await controller.enableZoom(false);
      },
    ));

    // controller.runJavaScript('''
    //         var meta = document.createElement('meta');
    //         meta.name = 'viewport';
    //         meta.content = 'width=200 ,initial-scale=1.0, maximum-scale=1.0,minimum-scale=1.0, user-scalable=no';
    //         document.getElementsByTagName('head')[0].appendChild(meta);
    //       ''');
    //controller.na
    controller.runJavaScript("""
            document.addEventListener('wheel', function (event) {
              if (event.ctrlKey) {
                event.preventDefault();
              }
            }, { passive: false });
            
            document.addEventListener('keydown', function (event) {
              if (event.ctrlKey && (event.key === '+' || event.key === '-' || event.key === '0')) {
                event.preventDefault();
              }
            });
          """);

    if(widget.screenName=='1'){
      screenName=LocalizationService().getString('term',StringConstant.term);
    }else if(widget.screenName=='2'){
      screenName=LocalizationService().getString('legally',StringConstant.legally);
    } else if(widget.screenName=='3'){
      screenName=LocalizationService().getString('privacy',StringConstant.privacy);
    }else if(widget.screenName=='4'){
      screenName=LocalizationService().getString('aboutUs',StringConstant.aboutUs);
    }else if(widget.screenName=='5'){
      screenName=LocalizationService().getString('playResp',StringConstant.playResp);
    }else if(widget.screenName=='6'){
      screenName=LocalizationService().getString('howPlay',StringConstant.howPlay);
    }else if(widget.screenName=='7'){
      screenName=LocalizationService().getString('pointSystem',StringConstant.pointSystem);
    }else if(widget.screenName=='8'){
      screenName=StringConstant.setting;
    }else if(widget.screenName=='9'){
      screenName=LocalizationService().getString('selectCaptain',StringConstant.selectCaptain);
    }else if(widget.screenName=='10'){
      screenName=LocalizationService().getString('rewards',StringConstant.rewards);
    }else if(widget.screenName=='11'){
      screenName=LocalizationService().getString('pointSystem',StringConstant.pointSystem);
    }else if(widget.screenName=='12'){
      screenName=LocalizationService().getString('pointSystem',StringConstant.pointSystem);
    }else if(widget.screenName=='13'){
      screenName=LocalizationService().getString('myContest',StringConstant.myContest);
    }else if(widget.screenName=='14'){
      screenName=LocalizationService().getString('helpWeb',StringConstant.helpWeb);
    }else if(widget.screenName=='15'){
      screenName=LocalizationService().getString('helpWeb',StringConstant.helpWeb);
    }else if(widget.screenName=='16'){
      screenName=LocalizationService().getString('pointSystem',StringConstant.pointSystem);
    }else if(widget.screenName=='17'){
      screenName=LocalizationService().getString('backupInfo',StringConstant.backupInfo);
    }else if(widget.screenName=='18'){
      screenName=LocalizationService().getString('privacy',StringConstant.privacy);
    }else if(widget.screenName=='19'){
      screenName=LocalizationService().getString('skillScore',StringConstant.skillScore);
    }else if(widget.screenName=='20'){
      screenName=LocalizationService().getString('legendChallenge',StringConstant.legendChallenge);
    }else if(widget.screenName=='21'){
      screenName=LocalizationService().getString('rewardTermCondition',StringConstant.rewardTermCondition);
    }else if(widget.screenName=='22'){
      screenName='';
    }else if(widget.screenName=='23'){
      screenName=LocalizationService().getString('howToVerifyKyc',StringConstant.howToVerifyKyc);
    }else if(widget.screenName=='24'){
      screenName=LocalizationService().getString('learnMoreAboutTDS',StringConstant.learnMoreAboutTDS);
    }
  }


  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CommanCubit(commanRepo),
      child: BlocListener<CommanCubit, CommanState>(
        listener: (context, state) {
          if(state is CommanApiCalling){
            context.read<CommanCubit>().getUrls();
          }
          if(state is CommanSucess){
            Map<String,dynamic> data=state.data;
            if(widget.screenName=="1"){
              task(data['termsconditions']??'');
            }else if(widget.screenName=="2"){
              task(data['legality']??'');
            } else if(widget.screenName=="3"){
              task(data['privacypolicy']??'');
            }else if(widget.screenName=="4"){
              task(data['aboutUs']??'');
            }else if(widget.screenName=="5"){
              task(data['playResponsible']??'');
            }else if(widget.screenName=="6"){
              task(data['howToPlay']??'');
            }else if(widget.screenName=="7"){
              task(data['teamPreviewPoints']??'');
            }else if(widget.screenName=="8"){
              task(data['settingHelp']??'');
            }else if(widget.screenName=="9"){
              task(data['selectcaptainHelp']??'');
            }else if(widget.screenName=="10"){
              task(data['rewardInfo']??'');
            }else if(widget.screenName=="11"){
              task(data['playerProfilePoints']??'');
            }else if(widget.screenName=="12"){
              task(data['pastContestPoints']??'');
            }else if(widget.screenName=="13"){
              task(data['pastConetestHelp']??'');
            }else if(widget.screenName=="14"){
              task(data['inviteFrdhelp']??'');
            }else if(widget.screenName=="15"){
              task(data['createTeamHelp']??'');
            }else if(widget.screenName=="16"){
              task(data['compareTeamPoints']??'');
            }else if(widget.screenName=="17"){
              task(data['addBackupInfo']??'');
            } else if(widget.screenName=="18"){
              task(data['privacypolicy']??'');
            } else if(widget.screenName=="19"){
              task(data['skillScore']??'');
            } else if(widget.screenName=="20"){
              task(data['teamsOfChat']??'');
            } else if(widget.screenName=="21"){
              task(data['rewardPointtermsconditions']??'');
            } else if(widget.screenName=="22"){
              task(data['knowMoreChallengeChat']??'');
            }else if(widget.screenName=="23"){
              task(data['kycHelp']??'');
            }else if(widget.screenName=="23"){
              task(data['aboutTDS']??'');

            }
          }
          if(state is CommanFailure){
            showTopSnackBar(context,StringConstant.internalServerError, errorToast);
          }
        },
        child: BlocBuilder<CommanCubit, CommanState>(
          builder: (context, state) {
            if(state is CommanInitial){
              context.read<CommanCubit>().callApi();
            }
            return Scaffold(
              backgroundColor: white,
              appBar: PreferredSize(preferredSize: const Size.fromHeight(55),
                  child: GradientAppBar(title: screenName)),
              body: Container(
                  child: (state is CommanSucess) && isNotLoading
                      ?  WebViewWidget(controller: controller, )
                      : showProgressBar()),
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> task(String url) async {
    if (url.isNotEmpty && Uri.tryParse(url)?.hasAbsolutePath == true){
      await controller.enableZoom(false);
      controller.loadRequest(Uri.parse(url));
      setState(() {
        isNotLoading=true;
      });

    }

  }
}
