import 'dart:convert';
import 'dart:io';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/challenge_joined_user_model.dart';
import 'package:fantasy_app/Model/user_details_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/app_utils.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/all_repo/challenge_chat_repo.dart';
import 'package:fantasy_app/bloc_files/challenge_chat/challenge_chat_cubit.dart';

class ChallengeCreateGroup extends StatefulWidget {
  final List<String> selectMemberIds;
  final List<UserData>? selectMembers;
  final String? chatId;

  const ChallengeCreateGroup(
      {super.key, required this.selectMemberIds,   this.selectMembers, this.chatId});

  @override
  State<ChallengeCreateGroup> createState() => _ChallengeCreateGroupState();
}

class _ChallengeCreateGroupState extends State<ChallengeCreateGroup> {
  ChallengeChatRepo challengeChatRepo = ChallengeChatRepo();

  final grpNameController = TextEditingController();

  final grpDescController = TextEditingController();

  File grpImage = File('');
  bool createGrpButtonEnable = false;
  ChallengeJoinedUser? challengeJoinedUser;
  String image="";
  bool imageSelected=false;

  @override
  void initState() {
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context);// TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    //print(grpImage.path);
    return BlocProvider(
      create: (context) => ChallengeChatCubit(challengeChatRepo),
      child: BlocListener<ChallengeChatCubit, ChallengeChatState>(
        listener: (context, state) {
          if(state is ChallengeApiCallingState){
            Map<String,dynamic> formData={"pageSize":StringConstant.pageSize,"page":1};
            context.read<ChallengeChatCubit>().userChatHistory(widget.chatId??'',formData);
          }
          if(state is ChallengeChatSucessState){
            challengeJoinedUser=state.challengeJoinedUserModel.data?.first;
            grpNameController.text=challengeJoinedUser?.groupTitle??'';
            grpDescController.text=challengeJoinedUser?.groupDescription??'';
            image=challengeJoinedUser?.groupImage??ImagePathConstant.networkImage2;
            imageSelected=(image=="")?false:true;
            createGrpButtonEnable=grpNameController.text.isNotEmpty?true:false;
          }
          if(state is ChallengeChatErrorState){
            showTopSnackBar(context, state.error, errorToast);
          }
          if(state is ChallengeRequestSendSucess){
            showTopSnackBar(context, state.data.message, sucessToast);
            if(state.from=='editGroup'){
              pop(context);
            }else{
              callNextScreenThen(context, AppRoute.challengeChat,(then){
                pop(context);
                pop(context);
              },argument: {'challengeJoinedUser':
              state.data?.data?[0]});
            }

          }
          if(state is ChallengeSelectGroupImage){
            if(state.type=='select'){
              grpImage=state.imageFile;
              imageSelected=true;
              image='';
            }else if(state.type=='remove'){
              grpImage=state.imageFile;
              imageSelected=false;
              image='';
            }
          }
        },
        child: BlocBuilder<ChallengeChatCubit, ChallengeChatState>(
          builder: (context, state) {
            if(state is ChallengeChatInitial){
              if(widget.chatId != null){
                context.read<ChallengeChatCubit>().callApi();
              }
            }
            return Scaffold(
              backgroundColor: bodyBg,
              appBar: PreferredSize(
                  preferredSize: const Size.fromHeight(55),
                  child: GradientAppBar(
                    title: '',
                    titleWidget: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if((widget.chatId == null))...[
                          Text( LocalizationService().getString('createGroup', StringConstant.createGroup).toUpperCase(),
                            style: TextThemeFile.white18BoldKunnari(context),
                          ),
                          Text(  LocalizationService().getString('enterGroupInfo', StringConstant.enterGroupInfo).toUpperCase(),
                            style: TextThemeFile.white12NormalPoppins(context),
                          )
                        ]else...[
                          Text( LocalizationService().getString('editGroupInfo', StringConstant.editGroupInfo).toUpperCase(),
                            style: TextThemeFile.white18BoldKunnari(context),
                          ),
                        ]
                      ],
                    ),
                  )),
              body: Stack(
                children: [
                  Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(left: 16, right: 16, top: 16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Stack(
                              children: [
                                InkWell(
                                  overlayColor: WidgetStateColor.transparent,
                                  onTap: () async {
                                    if (grpImage.path == '' && image =='') {
                                      File? imageFile = await AppUtils()
                                          .pickImage(ImageSource.gallery,context);
                                      if (imageFile != null) {
                                        context.read<ChallengeChatCubit>().selectImage('select', imageFile);
                                      }
                                    } else {
                                      showModalBottomSheet(
                                          constraints: const BoxConstraints(
                                              maxWidth: double.infinity),
                                          context: context,
                                          builder: (builder) {
                                            return Container(
                                                decoration: const BoxDecoration(
                                                    color: white,
                                                    borderRadius: BorderRadius.only(
                                                        topLeft:
                                                            Radius.circular(1.0),
                                                        topRight:
                                                            Radius.circular(1.0))),
                                                child: Column(
                                                  mainAxisSize: MainAxisSize.min,
                                                  children: [
                                                    InkWell(
                                                      onTap: () async {
                                                        File? imageFile = await AppUtils().pickImage(ImageSource.gallery,context);
                                                        if (imageFile != null) {
                                                          pop(context);
                                                          context.read<ChallengeChatCubit>().selectImage('select', imageFile);
                                                        }
                                                      },
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets.only(
                                                                left: 16,
                                                                right: 16,
                                                                top: 16,
                                                                bottom: 16),
                                                        decoration: BoxDecoration(
                                                            border: Border(
                                                                bottom: BorderSide(
                                                                    color:
                                                                        arrowBackground,
                                                                    width: 1))),
                                                        child: Row(
                                                          children: [
                                                            const Icon(
                                                              Icons
                                                                  .add_photo_alternate_outlined,
                                                              color: black,
                                                            ),
                                                            sbw(15),
                                                            Text( LocalizationService().getString('choosePhoto', StringConstant.choosePhoto),
                                                              style: TextThemeFile
                                                                  .black12NormalPoppins(
                                                                      context),
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                    InkWell(
                                                      onTap: () {
                                                        pop(context);
                                                        context.read<ChallengeChatCubit>().selectImage('remove', File(''));
                                                      },
                                                      child: Container(
                                                        padding:
                                                            const EdgeInsets.only(
                                                                left: 16,
                                                                right: 16,
                                                                top: 16,
                                                                bottom: 16),
                                                        decoration: BoxDecoration(
                                                            border: Border(
                                                                bottom: BorderSide(
                                                                    color:
                                                                        arrowBackground,
                                                                    width: 1))),
                                                        child: Row(
                                                          children: [
                                                            const Icon(
                                                              Icons
                                                                  .remove_circle_outline_outlined,
                                                              color: black,
                                                            ),
                                                            sbw(15),
                                                            Text( LocalizationService().getString('removeCurrentPhoto', StringConstant.removeCurrentPhoto),
                                                              style: TextThemeFile
                                                                  .black12NormalPoppins(
                                                                      context),
                                                            )
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ));
                                          });
                                    }
                                  },
                                  child: Container(
                                    margin: const EdgeInsets.only(right: 16),
                                    height: 65,
                                    width: 65,
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: arrowBackground),
                                    child: imageSelected
                                        ? ClipOval(
                                      child: (image == '')?Image.file(
                                        grpImage,
                                        fit: BoxFit.cover,
                                      ):CachedNetworkImage(imageUrl: image,fit: BoxFit.cover,errorWidget: (context,url,err)=>Image.network(ImagePathConstant.networkImage2),placeholder: (context,im)=> Image.network(ImagePathConstant.networkImage2),),
                                    )
                                        : const Icon(Icons.camera_alt_outlined),
                                  ),
                                ),
                                if (imageSelected)
                                  Positioned(
                                      bottom: 0,
                                      right: 13,
                                      child: InkWell(
                                        onTap: () async {
                                          if (grpImage.path == '' && image =='') {
                                            File? imageFile = await AppUtils()
                                                .pickImage(ImageSource.gallery,context);
                                            if (imageFile != null) {
                                              context.read<ChallengeChatCubit>().selectImage('select', imageFile);
                                            }
                                          } else {
                                            showModalBottomSheet(
                                                constraints: const BoxConstraints(
                                                    maxWidth: double.infinity),
                                                context: context,
                                                builder: (builder) {
                                                  return Container(
                                                      decoration: const BoxDecoration(
                                                          color: white,
                                                          borderRadius:
                                                              BorderRadius.only(
                                                                  topLeft: Radius
                                                                      .circular(
                                                                          1.0),
                                                                  topRight: Radius
                                                                      .circular(
                                                                          1.0))),
                                                      child: Column(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          InkWell(
                                                            onTap: () async {
                                                              File? imageFile = await AppUtils().pickImage(ImageSource.gallery,context);
                                                              if (imageFile != null) {
                                                                pop(context);
                                                                context.read<ChallengeChatCubit>().selectImage('select', imageFile);
                                                              }
                                                            },
                                                            child: Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .only(
                                                                      left: 16,
                                                                      right: 16,
                                                                      top: 16,
                                                                      bottom: 16),
                                                              decoration: BoxDecoration(
                                                                  border: Border(
                                                                      bottom: BorderSide(
                                                                          color:
                                                                              arrowBackground,
                                                                          width:
                                                                              1))),
                                                              child: Row(
                                                                children: [
                                                                  const Icon(
                                                                    Icons
                                                                        .add_photo_alternate_outlined,
                                                                    color: black,
                                                                  ),
                                                                  sbw(15),
                                                                  Text(LocalizationService().getString('choosePhoto', StringConstant.choosePhoto),
                                                                    style: TextThemeFile
                                                                        .black12NormalPoppins(
                                                                            context),
                                                                  )
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                          InkWell(
                                                            onTap: () {
                                                              pop(context);
                                                              context.read<ChallengeChatCubit>().selectImage('remove', File(''));
                                                            },
                                                            child: Container(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .only(
                                                                      left: 16,
                                                                      right: 16,
                                                                      top: 16,
                                                                      bottom: 16),
                                                              decoration: BoxDecoration(
                                                                  border: Border(
                                                                      bottom: BorderSide(
                                                                          color:
                                                                              arrowBackground,
                                                                          width:
                                                                              1))),
                                                              child: Row(
                                                                children: [
                                                                  const Icon(
                                                                    Icons
                                                                        .remove_circle_outline_outlined,
                                                                    color: black,
                                                                  ),
                                                                  sbw(15),
                                                                  Text( LocalizationService().getString('removeCurrentPhoto', StringConstant.removeCurrentPhoto),
                                                                    style: TextThemeFile
                                                                        .black12NormalPoppins(
                                                                            context),
                                                                  )
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ));
                                                });
                                          }
                                        },
                                        child: Container(
                                          padding: const EdgeInsets.all(3),
                                          decoration: const BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: blackBg),
                                          child: const Icon(
                                            Icons.camera_alt_outlined,
                                            color: white,
                                            size: 15,
                                          ),
                                        ),
                                      ))
                              ],
                            ),
                            Expanded(
                                child: TextFormField(
                              controller: grpNameController,
                              maxLength: 25,
                              style: TextThemeFile.black16Poppins(context),
                              decoration: InputDecoration(
                                  contentPadding: const EdgeInsets.only(
                                      top: 5, right: 10, left: 10),
                                  fillColor: arrowBackground,
                                  filled: true,
                                  floatingLabelStyle:
                                      TextThemeFile.activeText16Poppins(context),
                                  floatingLabelBehavior: FloatingLabelBehavior.auto,
                                  labelText:LocalizationService().getString('groupName', StringConstant.groupName),
                                  labelStyle:
                                      TextThemeFile.activeText16Poppins(context),
                                  focusedBorder: const UnderlineInputBorder(
                                      borderSide: BorderSide(color: blackBg)),
                                  border: const UnderlineInputBorder(
                                      borderSide: BorderSide(color: blackBg))),
                              onChanged: (String? val) {
                                if (val != null) {
                                  if (val.length > 0) {
                                    createGrpButtonEnable = true;
                                    setState(() {});
                                  } else {
                                    createGrpButtonEnable = false;
                                    setState(() {});
                                  }
                                } else if (grpNameController.text == "") {
                                  createGrpButtonEnable = false;
                                  setState(() {});
                                }
                              },
                            ))
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.only(left: 16, right: 16, top: 16),
                        child: TextFormField(
                          controller: grpDescController,
                          maxLength: 256,
                          style: TextThemeFile.black16Poppins(context),
                          decoration: InputDecoration(
                              contentPadding: const EdgeInsets.only(
                                  top: 5, right: 10, left: 10),
                              fillColor: arrowBackground,
                              filled: true,
                              floatingLabelStyle:
                                  TextThemeFile.activeText16Poppins(context),
                              floatingLabelBehavior: FloatingLabelBehavior.auto,
                              labelText: LocalizationService().getString('description', StringConstant.description),
                              errorText: LocalizationService().getString('optional', StringConstant.optional),
                              errorStyle:
                                  TextThemeFile.activeText11Poppins(context),
                              labelStyle:
                                  TextThemeFile.activeText16Poppins(context),
                              errorBorder: const UnderlineInputBorder(
                                  borderSide: BorderSide(color: blackBg)),
                              focusedErrorBorder: const UnderlineInputBorder(
                                  borderSide: BorderSide(color: blackBg)),
                              focusedBorder: const UnderlineInputBorder(
                                  borderSide: BorderSide(color: blackBg)),
                              border: const UnderlineInputBorder(
                                  borderSide: BorderSide(color: blackBg))),
                        ),
                      ),
                      if(widget.chatId == null)Container(
                        margin: const EdgeInsets.only(top: 16, bottom: 0),
                        width: deviceWidth(context),
                        padding: const EdgeInsets.only(
                            left: 16, right: 16, top: 8, bottom: 8),
                        decoration: BoxDecoration(color: arrowBackground),
                        child: Text(
                          '${LocalizationService().getString('participant', StringConstant.participant)} (${widget.selectMembers?.length})',
                          style: TextThemeFile.black12SemiBoldPoppins(context),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          alignment: Alignment.centerLeft,
                          child:(widget.chatId == null)? SingleChildScrollView(
                            padding:
                                const EdgeInsets.only(left: 16, right: 16, top: 16),
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              //    crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: List.generate(widget.selectMembers?.length??0,
                                  (index) {
                                return Container(
                                  margin: const EdgeInsets.only(right: 10),
                                  width: 60,
                                  child: Column(
                                    children: [
                                      Stack(
                                        children: [
                                          Container(
                                            height: 50,
                                            width: 50,
                                            decoration: const BoxDecoration(
                                              shape: BoxShape.circle,
                                            ),
                                            child: ClipOval(
                                              child: CachedNetworkImage(
                                                fit: BoxFit.fill,
                                                imageUrl: widget
                                                        .selectMembers?[index]
                                                        .profilePhoto ??
                                                    ImagePathConstant.networkImage2,
                                                errorWidget: (context, url,
                                                        error) =>
                                                    Image.network(ImagePathConstant
                                                        .networkImage2),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      Text(
                                        widget.selectMembers?[index].username ?? '',
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        softWrap: true,
                                        style: TextThemeFile.black12NormalPoppins(
                                            context),
                                      )
                                    ],
                                  ),
                                );
                              }),
                            ),
                          ):Container(),
                        ),
                      ),
                      CustomButton(
                          title: (widget.chatId == null)?LocalizationService().getString('createGroup', StringConstant.createGroup).toUpperCase():LocalizationService().getString('save', StringConstant.save).toUpperCase(),
                          onPress: () {
                            if(state is! ChallengeChatLoadingState){
                              if (grpNameController.text.isNotEmpty) {
                                if(widget.chatId==null){
                                  Map<String,dynamic> formData={
                                    "groupTitle":grpNameController.text,
                                    "groupDescription":grpDescController.text,
                                    "groupMembers":jsonEncode(widget.selectMemberIds)
                                  };
                                  String imagePath=grpImage.path;
                                  context.read<ChallengeChatCubit>().createChatGroup(imagePath,formData);
                                }else if(widget.chatId != null){
                                  Map<String,dynamic> formData={
                                    "groupTitle":grpNameController.text,
                                    "groupDescription":grpDescController.text,
                                  };
                                  String imagePath=grpImage.path;
                                  context.read<ChallengeChatCubit>().editChatGroup(imagePath,formData,widget.chatId??'');
                                }
                              } else {
                                showTopSnackBar(
                                    context, 'Enter a Group Name', errorToast);
                              }
                            }
                          },
                          bgColor: createGrpButtonEnable ? green : lightGrey,
                          borderRadius: 3,
                          margin: const EdgeInsets.only(
                              left: 16, right: 16, bottom: 10),
                          padding: const EdgeInsets.only(top: 8, bottom: 8),
                          textStyle: TextThemeFile.white16BoldPoppins(context))
                    ],
                  ),
                  if(state is ChallengeChatLoadingState) Align(alignment: Alignment.center,child: showProgressBar(),)
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
