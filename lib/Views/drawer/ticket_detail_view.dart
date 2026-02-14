import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_list_tile.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/get_ticket_user_model.dart';
import 'package:fantasy_app/all_repo/drawer_repo.dart';
import 'package:fantasy_app/bloc_files/drawer_cubit/drawer_cubit.dart';

class TicketDetailView extends StatefulWidget {
  final String ticketId;

  const TicketDetailView({super.key, required this.ticketId});

  @override
  State<TicketDetailView> createState() => _TicketDetailViewState();
}

class _TicketDetailViewState extends State<TicketDetailView> {
  final DrawerRepo drawerRepo = DrawerRepo();

  GetTicketUserModel getTicketUserModel = GetTicketUserModel();

  UserDetails userDetails = UserDetails();

  String? formattedDate;

  Color? containerColor;

  TextStyle? style;

  // bool checkBoxValue= false;
  List<bool> checkBoxValues = [false, false, false, false];

  int selectedRating = -1;
  List<Map<String, String>> ratingEmojis = [
    {'emoji': ImagePathConstant.wearyFace, 'label': 'Awful'},
    {'emoji': ImagePathConstant.disFace, 'label': 'Bad'},
    {'emoji': ImagePathConstant.slightlySmiling, 'label': 'Okay'},
    {'emoji': ImagePathConstant.beamFace, 'label': 'Good'},
    {'emoji': ImagePathConstant.smilingFace, 'label': 'Awesome'},
  ];

  @override
  Widget build(BuildContext context) {
    //print("getTicketUserModel.data?.ticket?.supportRating ${getTicketUserModel.data?.ticket?.supportRating}");
    return BlocProvider(
      create: (context) => DrawerCubit(drawerRepo),
      child: BlocListener<DrawerCubit, DrawerState>(
        listener: (context, state) {
          if (state is DrawerAPI) {
            //get ticket details api calling
            context.read<DrawerCubit>().getTicketDetails(widget.ticketId);
          }
          if (state is DrawerError) {
            //throws error message
            showTopSnackBar(context,state.error, errorToast);
          }
          if(state is DrawerLoaded) {
            showTopSnackBar(context,state.data.message, sucessToast);
            context.read<DrawerCubit>().getTicketDetails(widget.ticketId);
          }
        },
        child: BlocBuilder<DrawerCubit, DrawerState>(
          builder: (context, state) {

            if (state is DrawerInitial) {
              //get drawerApi state
              context.read<DrawerCubit>().api();
            }
            if (state is SupportChat) {
              //get data from api
              getTicketUserModel = state.data;
              userDetails = getTicketUserModel.data?.ticket?.userDetails ?? userDetails;
              DateTime dateTime = DateTime.parse(
                  getTicketUserModel.data?.ticket?.createdAt.toString() ?? "");
              formattedDate = DateFormat('dd MMM yyyy').format(dateTime);
              bool close = getTicketUserModel.data?.ticket?.status == "Closed";
              bool open = getTicketUserModel.data?.ticket?.status == "Open";
              if (close) {
                containerColor = focusBorderColor.withOpacity(.2);
                style = TextThemeFile.black10Bold(context);
              } else if (open) {
                containerColor = verifiedBackColor;
                style = TextThemeFile.green10Poppins(context);
              } else {
                containerColor = blueTextColor.withOpacity(.2);
                style = TextThemeFile.blue10Poppins(context);
              }
            }
            return Scaffold(
              backgroundColor: inviteBackground,
              appBar: PreferredSize(
                preferredSize: const Size.fromHeight(55),
                child: GradientAppBar(title: "",
                  titleWidget: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(LocalizationService().getString('ticketDetails', StringConstant.ticketDetails),
                          style: TextThemeFile.white18BoldKunnari(context)),
                      Text(getTicketUserModel.data?.ticket?.ticketNumber ?? "",
                          style: TextThemeFile.white14BoldKunnari(context)),
                    ],
                  ),
                ),
              ),
              body:state is DrawerLoading? showProgressBar(): Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    margin: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: myMatchCardBg, width: 2),
                      boxShadow: <BoxShadow>[
                        BoxShadow(
                            color: arrowBackground.withOpacity(0.3),
                            blurRadius: 5, spreadRadius: 7,
                            offset: const Offset(0, 3)),
                      ],
                    ),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    height: 45,width: 45,
                                    decoration:  BoxDecoration(shape: BoxShape.circle, border: Border.all(color: arrowBackground, width: 2) ),
                                    child: ClipOval(
                                      child: CachedNetworkImage(imageUrl: userDetails.profilePhoto == ''
                                          ? ImagePathConstant.networkImage2
                                          : userDetails.profilePhoto??ImagePathConstant.networkImage2,
                                          fit: BoxFit.cover,
                                          errorWidget: (context, url, error) => Image.network(ImagePathConstant.networkImage2)),
                                    ),
                                  ),
                                  sbw(10),
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(userDetails.fullName ?? "",
                                            style: TextThemeFile.black14SemiBoldPoppins(context)),
                                        Text(
                                          formattedDate ?? "", softWrap: true,
                                          overflow: TextOverflow.visible,
                                          style: TextThemeFile.activeText14MediumPoppins(context),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.fromLTRB(12, 5, 12, 5),
                                    decoration: BoxDecoration(
                                      color: containerColor,
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      getTicketUserModel.data?.ticket?.status ?? "",
                                      style: style,
                                    ),
                                  )
                                ],
                              ),
                              sb(10),
                              divider(),
                              sb(10),
                              Text(LocalizationService().getString('ticketDetails', StringConstant.ticketDetails),
                                  style: TextThemeFile.black14SemiBoldPoppins(context)),
                              sb(15),
                              Row(
                                children: [
                                  Text("${LocalizationService().getString('email', StringConstant.email)} : ",
                                      style: TextThemeFile.black14SemiBoldPoppins(context)),
                                  Text(userDetails.email ?? "",
                                      style: TextThemeFile.blackBg14RegularPoppins(context)),
                                ],
                              ),
                              sb(5),
                              Row(
                                children: [
                                  Text(LocalizationService().getString('queryType', StringConstant.queryType),
                                      style: TextThemeFile.black14SemiBoldPoppins(context)),
                                  Text(
                                      getTicketUserModel.data?.ticket?.queryType ?? "",
                                      style: TextThemeFile.blackBg14RegularPoppins(context)),
                                ],
                              ),
                              sb(5),
                              getTicketUserModel.data?.ticket?.issueDescription==""?Container():Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("${LocalizationService().getString('messageButton', StringConstant.message)} : ",
                                      style: TextThemeFile.black14SemiBoldPoppins(context)),
                                  Flexible(
                                    child: Text(
                                      getTicketUserModel.data?.ticket?.issueDescription ?? "",
                                      style: TextThemeFile.blackBg14RegularPoppins(context),
                                      softWrap: true, overflow: TextOverflow.visible,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: deviceWidth(context),
                          padding: const EdgeInsets.all(10),
                          decoration: const BoxDecoration(
                              color: dashboardGradient1,
                              borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(16),
                                  bottomRight: Radius.circular(16))),
                          child: getTicketUserModel.data?.ticket?.status == "Closed"
                              ? Text( getTicketUserModel.data?.ticket?.supportRating=="" ||getTicketUserModel.data?.ticket?.supportRating==null ?LocalizationService().getString('tellExperience', StringConstant.tellExperience):"Thank you for rating!",
                                  textAlign: TextAlign.center,
                                  style: TextThemeFile.white12Medium(context),
                                )
                              : Row(
                                  children: [
                                    const Icon(
                                      Icons.check_circle_outline, color: white,
                                    ),
                                    sbw(5),
                                    Text( LocalizationService().getString('respondTeamEarliest', StringConstant.respondTeamEarliest),
                                      style: TextThemeFile.white12Medium(context),
                                    ),
                                  ],
                                ),
                        ),
                      ],
                    ),
                  ),
                  sb(200),
                  getTicketUserModel.data?.ticket?.status == "Closed" && (getTicketUserModel.data?.ticket?.supportRating=="" ||getTicketUserModel.data?.ticket?.supportRating==null)?   Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: List.generate(ratingEmojis.length, (index) {
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedRating = index;
                            context.read<DrawerCubit>().supportRating(widget.ticketId, selectedRating.toString());
                          });
                        },
                        child: Column(
                          children: [
                            // Display emoji or icon
                            Image.asset(
                              ratingEmojis[index]['emoji']!,
                              height: selectedRating == index
                                  ? 60 : 50,
                            ),
                            sb(8),
                            Text(
                              ratingEmojis[index]['label']!,
                              style: TextStyle(
                                fontSize: selectedRating == index
                                    ? 16 : 14,
                                fontWeight: selectedRating == index
                                    ? FontWeight.bold : FontWeight.normal,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),
                  ):Container(),
                  getTicketUserModel.data?.ticket?.status == "Closed"
                      ? Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: GestureDetector(
                            onTap: () {
                              showModalBottomSheet(
                                  constraints: const BoxConstraints(maxWidth: double.infinity),
                                  context: context,
                                  builder: (builder) {
                                    return StatefulBuilder(builder:
                                        (BuildContext contextB,
                                            StateSetter setModalState) {
                                      return Container(
                                          padding: const EdgeInsets.fromLTRB(0, 4, 0, 4),
                                          decoration: const BoxDecoration(
                                              color: white,
                                              borderRadius: BorderRadius.only(
                                                  topLeft: Radius.circular(1.0),
                                                  topRight: Radius.circular(1.0))),
                                          child: Column(mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                                                child: Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  children: [
                                                    InkWell(
                                                        onTap: () {
                                                          pop(context);
                                                        },
                                                        child: const Icon(
                                                          Icons.clear, size: 30,
                                                        )),
                                                    Expanded(
                                                      child: Text(
                                                        LocalizationService()
                                                            .getString('reOpenTicket', StringConstant.reOpenTicket),
                                                        style: TextThemeFile.black12SemiBoldPoppins(context),
                                                        textAlign: TextAlign.center,
                                                      ),
                                                    ),
                                                    Container()
                                                  ],
                                                ),
                                              ),
                                              divider(),
                                              Padding(
                                                padding: const EdgeInsets.all(12.0),
                                                child: Text(
                                                  LocalizationService().getString('reOpenTicketDescribe',
                                                      StringConstant.reOpenTicketDescribe),
                                                  style: TextThemeFile.black12SemiBoldPoppins(context),
                                                  textAlign: TextAlign.center,
                                                ),
                                              ),
                                              divider(),
                                              CustomListTile(
                                                onTap: () {
                                                  setModalState(() {
                                                    for (int i = 0; i < checkBoxValues.length; i++) {
                                                      checkBoxValues[i] = false; // Reset all checkboxes
                                                    }
                                                    checkBoxValues[0] = true; // Select the current checkbox
                                                  });
                                                },
                                                title: LocalizationService().getString('notSatisfied', StringConstant.notSatisfied),
                                                widget: Checkbox(
                                                  value: checkBoxValues[0],
                                                  activeColor: green,
                                                  onChanged: (bool? value) {
                                                    setModalState(() {
                                                      for (int i = 0; i < checkBoxValues.length; i++) {
                                                        checkBoxValues[i] = false;
                                                      }
                                                      checkBoxValues[0] = value!;
                                                    });
                                                  },
                                                ),
                                              ),
                                              divider(),
                                              CustomListTile(
                                                onTap: () {
                                                  setModalState(() {
                                                    for (int i = 0; i < checkBoxValues.length; i++) {
                                                      checkBoxValues[i] = false;
                                                    }
                                                    checkBoxValues[1] = true;
                                                  });
                                                },
                                                title: LocalizationService().getString('hadMoreQuestions', StringConstant.hadMoreQuestions),
                                                widget: Checkbox(
                                                  value: checkBoxValues[1],
                                                  activeColor: green,
                                                  onChanged: (bool? value) {
                                                    setModalState(() {
                                                      for (int i = 0; i < checkBoxValues.length; i++) {
                                                        checkBoxValues[i] = false;
                                                      }
                                                      checkBoxValues[1] = value!;
                                                    });
                                                  },
                                                ),
                                              ),
                                              divider(),
                                              CustomListTile(
                                                onTap: () {
                                                  setModalState(() {
                                                    for (int i = 0; i < checkBoxValues.length; i++) {
                                                      checkBoxValues[i] = false;
                                                    }
                                                    checkBoxValues[2] = true;
                                                  });
                                                },
                                                title: LocalizationService().getString('issueMisunderstood', StringConstant.issueMisunderstood),
                                                widget: Checkbox(
                                                  value: checkBoxValues[2],
                                                  activeColor: green,
                                                  onChanged: (bool? value) {
                                                    setModalState(() {
                                                      for (int i = 0; i < checkBoxValues.length; i++) {
                                                        checkBoxValues[i] = false;
                                                      }
                                                      checkBoxValues[2] = value!;
                                                    });
                                                  },
                                                ),
                                              ),
                                              divider(),
                                              CustomListTile(
                                                onTap: () {
                                                  setModalState(() {
                                                    for (int i = 0; i < checkBoxValues.length; i++) {
                                                      checkBoxValues[i] = false;
                                                    }
                                                    checkBoxValues[3] = true;
                                                  });
                                                },
                                                title: LocalizationService().getString('otherReason', StringConstant.otherReason),
                                                widget: Checkbox(
                                                  value: checkBoxValues[3],
                                                  activeColor: green,
                                                  onChanged: (bool? value) {
                                                    setModalState(() {
                                                      for (int i = 0; i < checkBoxValues.length; i++) {
                                                        checkBoxValues[i] = false;
                                                      }
                                                      checkBoxValues[3] = value!;
                                                    });
                                                  },
                                                ),
                                              ),
                                              divider(),
                                              CustomButton(
                                                  title: LocalizationService().getString('submit', StringConstant.submit),
                                                  onPress: () {
                                                    // Find the selected checkbox index
                                                    int selectedIndex = checkBoxValues.indexWhere((value) => value);

                                                    if (selectedIndex != -1) {
                                                      // Get the corresponding title
                                                      String selectedReason = [
                                                        StringConstant.notSatisfied,
                                                        StringConstant.hadMoreQuestions,
                                                        StringConstant.issueMisunderstood,
                                                        StringConstant.otherReason,
                                                      ][selectedIndex];
                                                      Map<String, String> formData={
                                                        "ticketId":widget.ticketId,
                                                        "reOpenDescription":selectedReason
                                                      };
                                                      // Call API with selected reason
                                                      context.read<DrawerCubit>().reopenTicket(formData);
                                                      pop(context); // Close modal after submitting
                                                    } else {
                                                      // Show error if no checkbox is selected
                                                      showTopSnackBar(context, "Please select a reason before submitting", errorToast);
                                                      pop(context);
                                                    }

                                                  },
                                                  bgColor: green, borderRadius: 4,
                                                  margin: const EdgeInsets.all(15),
                                                  padding: const EdgeInsets.all(12),
                                                  textStyle: TextThemeFile.white18BoldKunnari(context))
                                            ],
                                          ));
                                    });
                                  });
                            },
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: RichText(
                                  text: TextSpan(children: [
                                TextSpan(
                                  text:LocalizationService().getString('stillNotSatisfied', StringConstant.stillNotSatisfied),
                                  style: TextThemeFile.black12Medium(context),
                                ),
                                TextSpan(
                                  text: LocalizationService().getString('reopenTicket', StringConstant.reopenTicket),
                                  style: TextThemeFile.black12SemiBoldPoppins(context),
                                ),
                              ])),
                            ),
                          ),
                        ) : Container(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}