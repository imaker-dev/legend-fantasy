import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/all_repo/comman_repo.dart';
import 'package:fantasy_app/bloc_files/comman_bloc/comman_cubit.dart';
import 'package:webview_flutter/webview_flutter.dart';

class DigitalLockerWebView extends StatefulWidget {
  final String webUri;
  final int type;
  //type=1 = Aadhar type=2= PanCard
  const DigitalLockerWebView({super.key, required this.webUri, required this.type});

  @override
  State<DigitalLockerWebView> createState() => _DigitalLockerWebViewState();
}

class _DigitalLockerWebViewState extends State<DigitalLockerWebView> {
  late WebViewController controller;
  final commanRepo = CommanRepo();

  String extractCodeFromUrl(String url,String key) {
    Uri uri = Uri.parse(url);
    return uri.queryParameters[key] ?? "";
  }
  void handleUrl(BuildContext context, String url) {
    // First check if this context is still mounted
    if (!mounted) return;

    String code = extractCodeFromUrl(url, "code");
    String error = extractCodeFromUrl(url, "error");

    if (code.isNotEmpty) {
      Navigator.pop(context, {"code": code, "error": ''});
    } else if (error.isNotEmpty) {
      Navigator.pop(context, {"code": '', "error": error});
    }
  }
  // void handleUrl(BuildContext context, String url) {
  //   String code = extractCodeFromUrl(url,"code");
  //   // String code = extractCodeFromUrl(url,"code_challenge_method");
  //   String error = extractCodeFromUrl(url,"error");
  //   if (code.isNotEmpty) {
  //     Navigator.pop(context,{"code":code,"error":''});
  //   }else if(error.isNotEmpty){
  //     Navigator.pop(context,{"code":'',"error":error});
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CommanCubit(commanRepo),
      child: BlocListener<CommanCubit, CommanState>(
        listener: (context, state) {
          // TODO: implement listener
        },
        child: BlocBuilder<CommanCubit, CommanState>(
          builder: (context, state) {
            if(state is CommanInitial){
              DeveloperModeChecker.checkAndShowDialog(context);
              DeveloperModeChecker.closeDialog(context);
              controller = WebViewController();
              controller.setJavaScriptMode(JavaScriptMode.unrestricted);
              controller
                  .setNavigationDelegate(
                  NavigationDelegate(onPageStarted: (url) async {
                    await controller.enableZoom(false);
                    onProgress(context);
                  }, onHttpError: (error) {
                    if(error.response?.statusCode==500){
                      onError(context);
                    }
                  }, onPageFinished: (data) {
                    onCompleteLoad(context);
                  }, onUrlChange: (url) {
                    Future.delayed(const Duration(milliseconds: 500), () {
                      if (mounted) {
                        handleUrl(context, url.url.toString());
                      }
                    });

                  },));

              task(widget.webUri);
            }
            return PopScope(
              canPop: false,
              onPopInvoked:  (bool didPop) async{
                if(!didPop){
                  showBackBottomSheet();
                }
                //context.read<DashboardCubit>().selectTab(0);
              },
              child: Scaffold(
                backgroundColor: white,
                appBar: PreferredSize(preferredSize: const Size.fromHeight(55),
                    child: GradientAppBar(title: widget.type==1
                        ? LocalizationService().getString('verifyAadhar', StringConstant.verifyAadhar)
                        : LocalizationService().getString('verifyPanCard',StringConstant.verifyPanCard).toUpperCase(),onTap: (){
                      showBackBottomSheet();
                    },)),
                body: (state is CommanLoading || state is CommanInitial)
                    ? showProgressBar()
                    : (state is CommanSucess)
                    ? WebViewWidget(controller: controller,)
                    : (state is CommanFailure)
                    ? Center(child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(ImagePathConstant.noDataFound404),
                    sb(15),
                    Text(StringConstant.someThingWentWrongError,style: TextThemeFile.black16SemiBoldPoppins(context),)
                  ],
                ),):Container(),
              ),
            );
          },
        ),
      ),
    );
  }

  showBackBottomSheet() {
    showModalBottomSheet(
        backgroundColor: transparent,
        context: context,
        isScrollControlled: false,
        builder: (builder) {
          return Container(
            padding: const EdgeInsets.only(bottom: 12),
            decoration: const BoxDecoration(color: white),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                InkWell(
                  onTap: () {
                    pop(context);
                  },
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    child: const Align(
                      alignment: Alignment.centerRight,
                      child: Icon(
                        Icons.close,
                        color: black,
                      ),
                    ),
                  ),
                ),
                dividerWithColor(borderColor),
                sb(8),
                Text(
                  LocalizationService()
                      .getString('areYouSure', StringConstant.areYouSure),
                  style: TextThemeFile.black16SemiBoldPoppins(context),
                ),
                sb(4),
                Container(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                    child: Text(
                      LocalizationService().getString(
                          'withOutAddressVerificationAadhar',
                          StringConstant.withOutAddressVerificationAadhar),
                      textAlign: TextAlign.center,
                      style: TextThemeFile.textColor12PoppinsRegular(context),
                    )),
                Container(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      Expanded(
                          flex: 2,
                          child: InkWell(
                            onTap: () {
                              pop(context);
                              pop(context);
                            },
                            child: Container(
                              alignment: Alignment.center,
                              padding:
                              const EdgeInsets.fromLTRB(10, 10, 10, 10),
                              decoration: BoxDecoration(
                                  color: transparent,
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(color: green)),
                              child: Text(
                                'Yes, Exit',
                                style:
                                TextThemeFile.green10MediumPoppins(context),
                              ),
                            ),
                          )),
                      sbw(16),
                      Expanded(
                          flex: 3,
                          child: InkWell(
                            onTap: () {
                              pop(context);
                            },
                            child: Container(
                              alignment: Alignment.center,
                              padding:
                              const EdgeInsets.fromLTRB(10, 10, 10, 10),
                              decoration: BoxDecoration(
                                  color: green,
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(color: green)),
                              child: Text(
                                'No, Cancel',
                                style: TextThemeFile.white10SemiBoldPoppins(
                                    context),
                              ),
                            ),
                          ))
                    ],
                  ),
                )
              ],
            ),
          );
        });
  }

  onProgress(BuildContext context){
    if (mounted) {
      context.read<CommanCubit>().onProgress();
    }
    // context.read<CommanCubit>().onProgress();
  }
  onCompleteLoad(BuildContext context){
    if (mounted) {
      context.read<CommanCubit>().onProcessComplete();
    }
    // context.read<CommanCubit>().onProcessComplete();
  }
  onError(BuildContext context){
    if (mounted) {
      context.read<CommanCubit>().onFail();
    }
    // context.read<CommanCubit>().onFail();
  }

  Future<void> task(String url) async {
    if (url.isNotEmpty && Uri
        .tryParse(url)
        ?.hasAbsolutePath == true) {
      await controller.enableZoom(false);
      controller.loadRequest(Uri.parse(url));
    }
  }
}
