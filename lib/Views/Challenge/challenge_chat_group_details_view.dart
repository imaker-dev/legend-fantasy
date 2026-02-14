import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_switch.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/challenge_joined_user_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Views/Challenge/challenge_group_bottom_sheet.dart';
import 'package:fantasy_app/all_repo/challenge_chat_repo.dart';
import 'package:fantasy_app/bloc_files/challenge_chat/challenge_chat_cubit.dart';
import 'package:fantasy_app/main.dart';

class ChallengeChatGroupDetailsView extends StatefulWidget {
  final ChallengeJoinedUser challengeJoinedUser;
  const ChallengeChatGroupDetailsView({super.key,required this.challengeJoinedUser});

  @override
  State<ChallengeChatGroupDetailsView> createState() => _ChallengeChatGroupDetailsViewState();
}

class _ChallengeChatGroupDetailsViewState extends State<ChallengeChatGroupDetailsView> {
  final ChallengeChatRepo challengeChatRepo = ChallengeChatRepo();
  ChallengeJoinedUser? challengeJoinedUser;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ChallengeChatCubit(challengeChatRepo),
      child: BlocListener<ChallengeChatCubit, ChallengeChatState>(
        listener: (context, state) {
          if(state is ChallengeChatErrorState){
            //show Toast when get Error
            showTopSnackBar(context, state.error, errorToast);
          }
          if(state is ChallengeApiCallingState){
            //call Group details api & initialize Group details Socket
            Map<String,dynamic> formData={"pageSize":StringConstant.pageSize,"page":1};
            context.read<ChallengeChatCubit>().userChatHistory(widget.challengeJoinedUser.sId ??'',formData);
           // context.read<ChallengeChatCubit>().initializeSocketConnectionForChatDetails();
          }
          if(state is ChallengeChatSucessState){
            challengeJoinedUser=state.challengeJoinedUserModel.data?.first;
            challengeJoinedUser?.groupMembers?.sort((a,b){
              if((a.isAdmin??false) && !(b.isAdmin??false) ) return -1;
              if(!(a.isAdmin??false) && (b.isAdmin??false) ) return 1;
              return 0;
            });
            //if group admin remove user and user is already in groupDetails screen then back to chat list screen
            if(challengeJoinedUser?.groupMembers?.isNotEmpty??false){
              bool isInGroup=challengeJoinedUser?.groupMembers?.any((member) => member.userId ==userId)??false;
              if(!isInGroup){
                showTopSnackBar(context, 'You are remove from the group', warnToast);
                pop(context);
              }else{
                //print('your in not grp');
              }
            }else{
              pop(context);
            }
          }
          if(state is ChallengeRequestSendSucess){
            if(state.from == 'mute' || state.from == 'makeAGroupAdmin' || state.from=='removeFromTheGroup' || state.from=='grpSetting'){
              context.read<ChallengeChatCubit>().callApi();
            }else if(state.from == 'exit'){
             // if(challengeJoinedUser?.groupMembers?.isEmpty??false) pop(context);
            }
          }
        },
        child: BlocBuilder<ChallengeChatCubit, ChallengeChatState>(
          builder: (context, state) {
            if(state is ChallengeChatInitial) {
              DeveloperModeChecker.checkAndShowDialog(context);
              DeveloperModeChecker.closeDialog(context);
              //Emit api call State Function
              context.read<ChallengeChatCubit>().callApi();
            }
            return Scaffold(
              backgroundColor: bodyBg,
              appBar: PreferredSize(
                  preferredSize: const Size.fromHeight(55), child: GradientAppBar(
                title: challengeJoinedUser?.groupTitle?.toUpperCase()??'',
               actions: [
                 InkWell(
                   //Edit Group Icon
                   overlayColor: WidgetStateColor.transparent,
                   onTap: (){
                     List<String> memberIds=challengeJoinedUser?.groupMembers?.map((member) =>member.userId as String).toList()??[];
                      callNextScreenThen(context, AppRoute.challengeCreateGroup,(then){
                        context.read<ChallengeChatCubit>().callApi();
                      },argument: {'chatId':challengeJoinedUser?.sId??'','selectMemberIds':memberIds});
                   },
                   child: const Icon(Icons.edit_outlined,color: white,),
                 ),
                 sbw(11),
                 InkWell(
                   //Vert Icon
                   overlayColor: WidgetStateColor.transparent,
                   onTap: (){
                       showModalBottomSheet( constraints:
                       const BoxConstraints(maxWidth: double.infinity),
                           context: context, builder: (builder){
                         return Container(
                             decoration: const BoxDecoration(
                                 color: white,
                                 borderRadius: BorderRadius.only(
                                     topLeft: Radius.circular(12.0),
                                     topRight: Radius.circular(12.0))),
                             child: Column(
                               mainAxisSize: MainAxisSize.min,
                               children: [
                                 InkWell(
                                   onTap: (){
                                     List<String> memberIds=challengeJoinedUser?.groupMembers?.map((member) =>member.userId as String).toList()??[];
                                     pop(context);
                                     callNextScreenThen(context, AppRoute.challengeCreateGroup,(then){
                                       context.read<ChallengeChatCubit>().callApi();
                                     },argument: {'chatId':challengeJoinedUser?.sId??'','selectMemberIds':memberIds});

                                   },
                                   child: Container(
                                     padding: const EdgeInsets.only(left: 16,right: 16,bottom: 12,top: 12),
                                     decoration: BoxDecoration(
                                       //borderRadius: BorderRadius.only(topLeft: Radius.circular(8),topRight: Radius.circular(8)),
                                         border: Border(bottom: BorderSide(color: arrowBackground,width: 1))
                                     ),
                                     child: Row(
                                       children: [
                                         const Icon(Icons.edit_outlined,color: black,),
                                         sbw(16),
                                         Text(LocalizationService().getString('editGroupInfo', StringConstant.editGroupInfo),style: TextThemeFile.black14SemiBoldPoppins(context),)
                                       ],
                                     ),
                                   ),
                                 ),
                                 InkWell(
                                   onTap: (){
                                      pop(context);
                                      context.read<ChallengeChatCubit>().exitChallengeChat(challengeJoinedUser?.sId??'', 'exit');
                                   },
                                   child: Container(
                                     padding: const EdgeInsets.only(left: 16,right: 16,bottom: 12,top: 12),
                                     decoration: BoxDecoration(
                                         border: Border(bottom: BorderSide(color: arrowBackground,width: 1))
                                     ),
                                     child: Row(
                                       children: [
                                         SvgPicture.asset(ImagePathConstant.logout,height: 20,width: 20,),
                                         sbw(16),
                                         Text(LocalizationService().getString('exitGroup', StringConstant.exitGroup),style: TextThemeFile.black14SemiBoldPoppins(context),)
                                       ],
                                     ),
                                   ),
                                 ),
                               ],
                             )

                         );
                           });
                   },
                   child: const Icon(Icons.more_vert_outlined,color: white,),
                 ),
                 sbw(16)
               ],
              )),
              body: Stack(
                children: [
                  Column(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(top: 20),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              height: 100,width: 100,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle
                              ),
                              child: ClipOval(
                                child: CachedNetworkImage(imageUrl: challengeJoinedUser?.groupImage??ImagePathConstant.networkImage2,
                                errorWidget: (context,url,err) => Image.network(ImagePathConstant.networkImage2),
                                  fit: BoxFit.cover,
                                  placeholder: (context,url,) => Image.network(ImagePathConstant.networkImage2),),
                              ),
                            )
                          ],
                        ),
                      ),
                      sb(16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(challengeJoinedUser?.groupDescription??'',style: TextThemeFile.black12NormalPoppins(context),),
                        ],
                      ),
                      sb(15),
                      //show Group setting if Login User is Group admin
                      if(challengeJoinedUser?.groupMembers?.any((member) => member.userId==userId && (member.isAdmin??false))??false)Container(
                        padding: const EdgeInsets.only(left: 16,right: 10,top: 12,bottom: 12),
                        decoration: BoxDecoration(
                            color: white,
                            border: Border(
                                bottom:
                                    BorderSide(color: arrowBackground, width: 1))),
                        child: Row(
                          children: [
                           SvgPicture.asset(ImagePathConstant.setting),
                            sbw(8),
                            Expanded(child: Text(LocalizationService().getString('groupAdminCanSendMsg', StringConstant.groupAdminCanSendMsg),style: TextThemeFile.black14MediumPoppins(context),)),
                            SizedBox(
                              height: 15,
                              child: CustomSwitch((challengeJoinedUser?.onlyAdmin??false),
                                onChanged: (val){
                                  //onlyAdminCanSendMessage
                                  context.read<ChallengeChatCubit>().onlyAdminCanSendMessage(challengeJoinedUser?.sId??'', 'grpSetting');
                                },),
                            ),
                          ],
                        ),
                      ),
                      //Mute Group Notification Tile
                      Container(
                        padding: const EdgeInsets.only(left: 16,right: 10,top: 12,bottom: 12),
                        decoration: BoxDecoration(
                            color: white,
                            border: Border(
                                bottom:
                                    BorderSide(color: arrowBackground, width: 1))),
                        child: Row(
                          children: [
                            (challengeJoinedUser?.muteFor?.contains(userId)??false)?SvgPicture.asset(ImagePathConstant.unMuteIcon):SvgPicture.asset(ImagePathConstant.muteIcon),
                            sbw(8),
                            Expanded(child: Text(LocalizationService().getString('mute', StringConstant.mute),style: TextThemeFile.black14MediumPoppins(context),)),
                            SizedBox(
                              height: 15,
                              child: CustomSwitch((challengeJoinedUser?.muteFor?.contains(userId)??false),
                                onChanged: (val){
                                context.read<ChallengeChatCubit>().muteChallengeChat(challengeJoinedUser?.sId??'', 'mute');
                              },),
                            ),
                          ],
                        ),
                      ),
                      //Group Member list
                      Container(
                        padding: const EdgeInsets.only(left: 16,right: 16,top: 12,bottom: 12),
                        decoration: const BoxDecoration(
                            color: transparent,),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('${(state is! ChallengeChatLoadingState) && (state is! ChallengeChatInitial)?challengeJoinedUser?.groupMembers?.length:0} ${LocalizationService().getString('participant', StringConstant.participant)} '),
                            if((state is! ChallengeChatLoadingState) && (state is! ChallengeChatInitial))Text('${LocalizationService().getString('participant', StringConstant.groupCreatedOn)} ${formatDateString(challengeJoinedUser?.createdAt??'',)}',style: TextThemeFile.black14MediumPoppins(context),),
                          ],
                        ),
                      ),
                      //Add Group Member
                      InkWell(
                        onTap: (){
                          callNextScreenThen(context, AppRoute.challengeCreateChat,(then){
                            if(then=='add'){
                              pop(context);
                            }
                          },argument: {"from":'2',"chatId":challengeJoinedUser?.sId??''});
                        },
                        child: Container(
                          padding: const EdgeInsets.only(left: 16,right: 16,top: 9,bottom: 9),
                          decoration: BoxDecoration(
                              color: white,
                              border: Border(
                                  bottom:
                                  BorderSide(color: arrowBackground, width: 1))),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(5),
                                decoration: BoxDecoration(
                                  color: arrowBackground,
                                  shape: BoxShape.circle
                                ),
                                  child: const Icon(Icons.add,size: 15,)),
                              sbw(8),
                              Expanded(child: Text(LocalizationService().getString('addParticipants', StringConstant.addParticipants),style: TextThemeFile.black14MediumPoppins(context),)),
                              SvgPicture.asset(ImagePathConstant.rightArrow)
                            ],
                          ),
                        ),
                      ),
                      //Share Group Link to other friends
                      Container(
                        padding: const EdgeInsets.only(left: 16,right: 16,top: 9,bottom: 9),
                        decoration: BoxDecoration(
                            color: white,
                            border: Border(
                                bottom:
                                BorderSide(color: arrowBackground, width: 1))),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                color: arrowBackground,
                                shape: BoxShape.circle
                              ),
                                child: SvgPicture.asset(ImagePathConstant.linkClipIcon)),
                            sbw(8),
                            Expanded(child: Text(LocalizationService().getString('shareLinkToFriend', StringConstant.shareLinkToFriend),style: TextThemeFile.black14MediumPoppins(context),)),
                            SvgPicture.asset(ImagePathConstant.rightArrow)
                          ],
                        ),
                      ),
                      //List of Group Member
                      Expanded(child: SingleChildScrollView(
                        child: ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: challengeJoinedUser?.groupMembers?.length??0,
                            itemBuilder: (context,index){
                            bool isAdmin=challengeJoinedUser?.groupMembers?.any((member)=>member.userId==userId && (member.isAdmin??false))??false;
                          return  InkWell(
                            onTap: (){
                              //show Bottom sheet if member is Group superAdmin or Group Admin
                              if((isAdmin) && challengeJoinedUser?.groupMembers?[index].userId != userId){
                                showModalBottomSheet(context: context,
                                    constraints: const BoxConstraints(
                                        maxWidth: double.infinity
                                    ),
                                    builder: (builder){
                                      return Container(
                                        width: deviceWidth(context),
                                        decoration: const BoxDecoration(color: white,borderRadius: BorderRadius.only(topRight: Radius.circular(12),topLeft: Radius.circular(12))),
                                        child: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            //if (login user is Group super Admin) else login user is group admin
                                            ((challengeJoinedUser?.groupMembers?[index].isAdmin??false) && challengeJoinedUser?.groupMembers?[index].userId != (challengeJoinedUser?.userId??''))
                                                ? InkWell(
                                              onTap:(){
                                                //remove Group sub admin from the admin BottomSheet
                                                showModalBottomSheet(context: context, builder: (builder){
                                                  return ChallengeGroupBottomSheet(
                                                    title: '${LocalizationService().getString('remove', StringConstant.remove)} ${challengeJoinedUser?.groupMembers?[index].userName.toString().toUpperCase()} ${LocalizationService().getString('asAdmin', StringConstant.asAdmin)}',
                                                    subTitle: '${challengeJoinedUser?.groupMembers?[index].userName.toString().toUpperCase()} ${LocalizationService().getString('willNoLongerToParticipant', StringConstant.willNoLongerToParticipant)}',
                                                    cancelWidget: CustomButton(title: LocalizationService().getString('cancel', StringConstant.cancel).toUpperCase(),margin: const EdgeInsets.only(bottom: 15),padding: const EdgeInsets.only(top: 12,bottom: 12), onPress: (){
                                                      pop(context);
                                                      pop(context);
                                                    }, bgColor: transparent, borderRadius: 3,borderColor: transparent.withOpacity(0.8), textStyle: TextThemeFile.black14BoldPoppins(context)),
                                                    sucessWidget: CustomButton(title:LocalizationService().getString('removeYes', StringConstant.removeYes).toUpperCase(),margin: const EdgeInsets.only(bottom: 15),padding: const EdgeInsets.only(top: 12,bottom: 12), onPress: (){
                                                      pop(context);
                                                      pop(context);
                                                      context.read<ChallengeChatCubit>().makeGroupAdmin(challengeJoinedUser?.groupMembers?[index].userId??'', 'makeAGroupAdmin',challengeJoinedUser?.sId??'');
                                                    }, bgColor: green, borderRadius: 3,borderColor: arrowBackground, textStyle: TextThemeFile.white14700Poppins(context)),);
                                                });
                                              },
                                              child: Container(
                                                alignment: Alignment.center,
                                                width: deviceWidth(context),
                                                padding:const EdgeInsets.only(left: 16,right: 16,top: 12,bottom: 12),
                                                decoration: BoxDecoration(
                                                    border: Border(bottom: BorderSide(color: arrowBackground,width: 1))
                                                ),
                                                child: Text(LocalizationService().getString('removeAsGroupAdmin', StringConstant.removeAsGroupAdmin).toUpperCase(),style: TextThemeFile.black16BoldPoppins(context),),
                                              ),
                                            )
                                                : InkWell(
                                              onTap:(){
                                                //make group member to Group admin
                                                showModalBottomSheet(context: context, builder: (builder){
                                                  return ChallengeGroupBottomSheet(
                                                    title: '${LocalizationService().getString('make', StringConstant.make)} ${challengeJoinedUser?.groupMembers?[index].userName.toString().toUpperCase()} ${LocalizationService().getString('groupAdmin', StringConstant.groupAdmin)}',
                                                  subTitle: '${LocalizationService().getString('thisWillAllow', StringConstant.thisWillAllow)} ${challengeJoinedUser?.groupMembers?[index].userName.toString().toUpperCase()} ${LocalizationService().getString('toRemoveParticipant', StringConstant.toRemoveParticipant)}',
                                                    cancelWidget: CustomButton(title: LocalizationService().getString('cancel', StringConstant.cancel).toUpperCase(),margin: const EdgeInsets.only(bottom: 15),padding: const EdgeInsets.only(top: 12,bottom: 12), onPress: (){
                                                      pop(context);
                                                      pop(context);
                                                    }, bgColor: transparent, borderRadius: 3,borderColor: transparent.withOpacity(0.8), textStyle: TextThemeFile.black14BoldPoppins(context)),
                                                    sucessWidget: CustomButton(title:LocalizationService().getString('yesMakeAdmin', StringConstant.yesMakeAdmin).toUpperCase(),margin: const EdgeInsets.only(bottom: 15),padding: const EdgeInsets.only(top: 12,bottom: 12), onPress: (){
                                                      pop(context);
                                                      pop(context);
                                                      context.read<ChallengeChatCubit>().makeGroupAdmin(challengeJoinedUser?.groupMembers?[index].userId??'', 'makeAGroupAdmin',challengeJoinedUser?.sId??'');
                                                    }, bgColor: green, borderRadius: 3,borderColor: arrowBackground, textStyle: TextThemeFile.white14700Poppins(context)),);
                                                });
                                                   },
                                              child: Container(
                                                alignment: Alignment.center,
                                                width: deviceWidth(context),
                                                padding:const EdgeInsets.only(left: 16,right: 16,top: 12,bottom: 12),
                                                decoration: BoxDecoration(
                                                    border: Border(bottom: BorderSide(color: arrowBackground,width: 1))
                                                ),
                                                child: Text(LocalizationService().getString('makeGroupAdmin', StringConstant.makeGroupAdmin).toUpperCase(),style: TextThemeFile.black16BoldPoppins(context),),
                                              ),
                                            ),
                                            //remove from the group
                                            InkWell(
                                              onTap:(){
                                                //remove from the group Confirmation Bottom sheet
                                                showModalBottomSheet(context: context, builder: (builder){
                                                  return ChallengeGroupBottomSheet(
                                                    title: '${LocalizationService().getString('remove', StringConstant.remove)} ${challengeJoinedUser?.groupMembers?[index].userName.toString().toUpperCase()}',
                                                    subTitle: '${LocalizationService().getString('areYouSureRemove', StringConstant.areYouSureRemove)} ${challengeJoinedUser?.groupMembers?[index].userName.toString().toUpperCase()} from ${challengeJoinedUser?.groupTitle??''}?',
                                                    cancelWidget: CustomButton(title:LocalizationService().getString('no', StringConstant.no).toUpperCase(),margin: const EdgeInsets.only(bottom: 15),padding: const EdgeInsets.only(top: 12,bottom: 12), onPress: (){
                                                      pop(context);
                                                      pop(context);
                                                    }, bgColor: transparent, borderRadius: 3,borderColor: transparent.withOpacity(0.8), textStyle: TextThemeFile.black14BoldPoppins(context)),
                                                    sucessWidget: CustomButton(title: LocalizationService().getString('yes', StringConstant.yes).toUpperCase(),margin: const EdgeInsets.only(bottom: 15),padding: const EdgeInsets.only(top: 12,bottom: 12), onPress: (){
                                                      pop(context);
                                                      pop(context);
                                                      context.read<ChallengeChatCubit>().removeUserFromTheGroup(challengeJoinedUser?.groupMembers?[index].userId??'', 'removeFromTheGroup',challengeJoinedUser?.sId??''); },
                                                        bgColor: green, borderRadius: 3,borderColor: arrowBackground, textStyle: TextThemeFile.white14700Poppins(context)),);
                                                });
                                              },
                                              child: Container(
                                                alignment: Alignment.center,
                                                width: deviceWidth(context),
                                                padding:const EdgeInsets.only(left: 16,right: 16,top: 12,bottom: 12),
                                                decoration: BoxDecoration(
                                                    border: Border(bottom: BorderSide(color: arrowBackground,width: 1))
                                                ),
                                                child: Text(LocalizationService().getString('removeFromGroup', StringConstant.removeFromGroup).toUpperCase(),
                                                  style: TextThemeFile.black16BoldPoppins(context),),
                                              ),
                                            )
                                          ],
                                        ),
                                      );
                                    });
                              }
                            },
                            child: Container(
                              padding:const EdgeInsets.fromLTRB(16,9,16,9),
                              decoration: BoxDecoration(
                                color: white,
                                  border: Border(bottom: BorderSide(color: arrowBackground,width: 1))
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    height: 30,width: 30,decoration:const  BoxDecoration(
                                    shape: BoxShape.circle,
                                  ),
                                    child: ClipOval(
                                      child: CachedNetworkImage(
                                        fit: BoxFit.fill,
                                        imageUrl: challengeJoinedUser?.groupMembers?[index].profilePhoto??ImagePathConstant.networkImage2,
                                        errorWidget: (context,url,error) => Image.network(ImagePathConstant.networkImage2),
                                      ),
                                    ),
                                  ),
                                  sbw(10),
                                  Expanded(
                                    child:challengeJoinedUser?.groupMembers?[index].isAdmin??false
                                        ? Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(((challengeJoinedUser?.groupMembers?[index].userId??'') == userId )?'You'.toUpperCase():challengeJoinedUser?.groupMembers?[index].userName??''.toUpperCase(),maxLines: 1,softWrap: true,overflow: TextOverflow.ellipsis,
                                          style: TextThemeFile.black12Medium(context),),
                                        Text(LocalizationService().getString('admin', StringConstant.admin),maxLines: 1,softWrap: true,overflow: TextOverflow.ellipsis,
                                          style: TextThemeFile.activeText12MediumPoppins(context),),
                                      ],
                                    )
                                        : Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(((challengeJoinedUser?.groupMembers?[index].userId??'') == userId )?'You'.toUpperCase():challengeJoinedUser?.groupMembers?[index].userName.toString().toUpperCase()??'',maxLines: 1,softWrap: true,overflow: TextOverflow.ellipsis,
                                          style: TextThemeFile.black12Medium(context),),
                                        sbw(5),
                                        Text(((challengeJoinedUser?.groupMembers?[index].userId??'') == userId )?'':challengeJoinedUser?.groupMembers?[index].fullName.toString().toUpperCase()??'',maxLines: 1,softWrap: true,overflow: TextOverflow.ellipsis,
                                          style: TextThemeFile.activeText12MediumPoppins(context),),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                      ))
                    ],
                  ),
                  //show a progress bar in Loading state
                  if(state is ChallengeChatLoadingState)Align(alignment: Alignment.center,child: showProgressBar(),)
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
