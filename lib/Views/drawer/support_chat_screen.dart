import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/get_ticket_user_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Views/drawer/view_details_file_type.dart';
import 'package:fantasy_app/all_repo/drawer_repo.dart';
import 'package:fantasy_app/bloc_files/drawer_cubit/drawer_cubit.dart';


class SupportChatScreen extends StatefulWidget {
  final String? ticketId;
  final String? queryType;
  final String? from;
  const SupportChatScreen({super.key, this.ticketId,this.queryType,this.from});

  @override
  State<SupportChatScreen> createState() => _SupportChatScreenState();
}

class _SupportChatScreenState extends State<SupportChatScreen> {
  final ScrollController _scrollController = ScrollController();

  final DrawerRepo drawerRepo = DrawerRepo();

  final msgController = TextEditingController();

  GetTicketUserModel getTicketUserModel = GetTicketUserModel();

  List<Comments>? comments;

  File? selectedFile;

  bool callOnce=false;

  @override
  void initState() {
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context);
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    // Always dispose of the ScrollController
    _scrollController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DrawerCubit(drawerRepo),
      child: BlocListener<DrawerCubit, DrawerState>(
        listener: (context, state) {
          if (state is DrawerAPI) {
            //get ticket chat api calling
            if(widget.queryType ==null || widget.queryType ==""){
              context.read<DrawerCubit>().getTicketDetails(widget.ticketId);
            }
          }
          if (state is SupportChat) {
            //data get from api
            getTicketUserModel = state.data;
            comments = getTicketUserModel.data?.comments;
            Future.delayed(const Duration(milliseconds: 100), _scrollToBottom);
          }
        },
        child: BlocBuilder<DrawerCubit, DrawerState>(
          builder: (context, state) {
            if (state is DrawerInitial) {
              //function to get drawerApi state
              context.read<DrawerCubit>().api();
              //socket initialize
              context.read<DrawerCubit>().initializeSocketConnection();
              Future.delayed(const Duration(milliseconds: 100), _scrollToBottom);
            }
            if (state is DrawerError) {
              //throws error message
              showTopSnackBar(context,state.error, errorToast);
            }
            return WillPopScope(
              onWillPop: () async {
                callNextScreenWithEnd(context, AppRoute.pastTicketViewPage);
                return false;
              },
              child: Scaffold(
                backgroundColor: inviteBackground,
                appBar: AppBar(
                  automaticallyImplyLeading: false,
                  elevation: 0, centerTitle: true,
                  backgroundColor: white,
                  leading: GestureDetector(
                    onTap: () {
                      callNextScreenWithEnd(context, AppRoute.pastTicketViewPage);
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: white,
                          borderRadius: BorderRadius.circular(180),
                          boxShadow: const <BoxShadow>[
                            BoxShadow(
                              color: myMatchCardBg,
                              blurRadius: 5.0, spreadRadius: 2,
                            ),
                          ],
                        ),
                        child: SvgPicture.asset(ImagePathConstant.backArrow),
                      ),
                    ),
                  ),
                  title: Column(
                    children: [
                      Text(LocalizationService().getString('supportTeam', StringConstant.supportTeam),
                          style: TextThemeFile.black18Bold(context)),
                      Text(LocalizationService().getString('helpline', StringConstant.helpline),
                          textAlign: TextAlign.center,
                          style: TextThemeFile.activeText10Poppins(context)),
                    ],
                  ),
                  actions: [
                    Stack(
                      children: [
                        Container(
                          width: 50, height: 50,
                          padding: const EdgeInsets.all(6),
                          margin: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: mainColor, width: 2)),
                          child: SvgPicture.asset(ImagePathConstant.appBitmapLogo),
                        ),
                        Positioned(
                          right: 9, top: 10,
                          child: Container(
                            width: 10, height: 10,
                            decoration: BoxDecoration(
                              color: green,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: white, width: 2,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                body:state is DrawerLoading? showProgressBar(): Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          sb(10),
                          comments?.length == null
                              ? Container()
                              : Expanded(
                            child: ListView.builder(
                              controller: _scrollController, // Attach the controller
                              itemCount: comments?.length,
                             // reverse: true,
                              itemBuilder: (context, index) {
                                final commentsDate = comments?[index];
                                // Parse the current and previous message dates for comparison
                                final currentDate = DateTime.parse(commentsDate?.createdAt ?? "").toUtc().add(const Duration(hours: 5, minutes: 30));
                                final previousDate = index > 0
                                    ? DateTime.parse(comments?[index - 1].createdAt ?? "").toUtc().add(const Duration(hours: 5, minutes: 30))
                                    : null;
                                // Check if the current date is different from the previous message date
                                final isDifferentDate = index == 0 ||
                                    previousDate == null ||
                                    currentDate.year != previousDate.year ||
                                    currentDate.month != previousDate.month ||
                                    currentDate.day != previousDate.day;
                                return Column(
                                  children: [
                                    if (isDifferentDate)
                                      Align(
                                        alignment: Alignment.center,
                                        child: Container(
                                          margin: const EdgeInsets.only(bottom: 4),
                                          padding: const EdgeInsets.fromLTRB(12,6,12,6),
                                          decoration: BoxDecoration(
                                            color: mainColor.withOpacity(.1),
                                            borderRadius: BorderRadius.circular(25)
                                          ),
                                          child: Text(
                                            _formatDateDisplay(commentsDate?.createdAt),
                                            style: TextThemeFile.black12Poppins(context), // Styling for the date
                                          ),
                                        ),
                                      ),
                                    ChatBubble(
                                      text: comments?[index].commentText ?? "",
                                      isSentAdmin: comments?[index].isAdmin ?? false,
                                      fileUrl: comments?[index].imageUrl,
                                      time: comments?[index].createdAt,
                                      isReadByUser: comments?[index].isReadByUser ??false,
                                      isReadByAdmin: comments?[index].isReadByAdmin ??false,
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (selectedFile != null)
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: _buildFilePreview(selectedFile!),
                      ),
                    Container(
                      alignment: Alignment.bottomCenter,
                      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
                      color: white,
                      child: Row(
                        children: [
                          GestureDetector(
                            child: const Icon(Icons.attach_file),
                            onTap: () async {
                              FilePickerResult? result = await FilePicker.platform.pickFiles();

                              if (result != null) {
                                selectedFile = File(result.files.single.path!);
                                context.read<DrawerCubit>().selectImage(selectedFile!);
                              }
                            },
                          ),
                          sbw(5),
                          Expanded(
                            child: TextField(
                              controller: msgController,
                              onTap: (){
                                _scrollToBottom();
                              },
                              decoration: InputDecoration(
                                hintText:LocalizationService().getString('typeMessage', StringConstant.typeMessage),
                                border: InputBorder.none,
                              ),
                            ),
                          ),
                          GestureDetector(
                            child: CircleAvatar(
                              backgroundColor: green,
                              child: Image.asset(
                                ImagePathConstant.send,
                              ),
                            ),
                            onTap: () {
                              if (callOnce == false && widget.from == 'ticketGenerate') {

                                // Ensure message is not empty (required) before sending
                                if (msgController.text.trim().isNotEmpty) {
                                  FocusScope.of(context).unfocus();
                                  callOnce = true;
                                  context.read<DrawerCubit>().createTicketSupport(
                                      widget.queryType ?? "", msgController.text, selectedFile?.path ?? '');
                                  msgController.clear();
                                  selectedFile = null;
                                  _scrollToBottom();
                                } else {
                                  showTopSnackBar(context, "Description is required for ticket generation", errorToast);
                                }
                              } else if (msgController.text.trim().isNotEmpty || (selectedFile?.path ?? '').isNotEmpty) {
                                FocusScope.of(context).unfocus();
                                context.read<DrawerCubit>().sendCommentDetail(msgController.text, selectedFile?.path ?? "");
                                context.read<DrawerCubit>().sendCommentDetails(msgController.text, selectedFile?.path ?? "");
                                msgController.clear();
                                selectedFile = null;
                                _scrollToBottom();
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildFilePreview(File file) {
    String filePath = file.path;
    String fileName = filePath.split('/').last; // Extract the file name
    String fileExtension = filePath.split('.').last.toLowerCase();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (['jpg', 'jpeg', 'png', 'gif'].contains(fileExtension))
        // Display image preview
          Image.file(
            file,
            width: 100,
            height: 100,
            fit: BoxFit.cover,
          )
        else if (['mp4', 'mov', 'avi'].contains(fileExtension))
        // Display video placeholder
          Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 100,
                height: 100,
                color: activeText.withOpacity(.3),
                child: Icon(
                  Icons.video_file,
                  size: 50,
                  color: activeText.withOpacity(.7),
                ),
              ),
              const Positioned(
                bottom: 10,
                child: Text(
                  'Video',
                  style: TextStyle(fontSize: 10, color: black),
                ),
              )
            ],
          )
        else if (['pdf'].contains(fileExtension))
          // Display PDF placeholder
            Container(
              width: 100,
              height: 100,
              color: activeText.withOpacity(.1),
              child: const Icon(
                Icons.picture_as_pdf,
                size: 50,
                color: mainColor2,
              ),
            )
          else if (['doc', 'docx', 'txt'].contains(fileExtension))
            // Display document placeholder
              Container(
                width: 100,
                height: 100,
                color: activeText.withOpacity(.1),
                child: const Icon(
                  Icons.article,
                  size: 50,
                  color: blue,
                ),
              )
            else
            // Display unknown file placeholder
              Container(
                width: 100,
                height: 100,
                color: fieldBoxBg,
                child: const Icon(
                  Icons.insert_drive_file,
                  size: 50,
                  color: activeText,
                ),
              ),
         sb( 8),
        // Display the file name
        Text(
          fileName,
          style: const TextStyle(
            fontSize: 12,
            color: black,
            overflow: TextOverflow.ellipsis,
          ),
          maxLines: 1,
        ),
      ],
    );
  }

  void _scrollToBottom() {
    // Use addPostFrameCallback to ensure scrolling happens after layout
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 1),
          curve: Curves.easeOut,
        );
      }
    });
  }

  //date parse
  String _formatDateDisplay(String? dateTime) {
    if (dateTime == null || dateTime.isEmpty) return "";
    final utcDate = DateTime.parse(dateTime).toUtc();
    final istDate = utcDate.add(const Duration(hours: 5, minutes: 30));
    final today = DateTime.now();
    final isToday = istDate.year == today.year && istDate.month == today.month && istDate.day == today.day;
    return isToday ? "Today" : DateFormat('dd MMM yyyy').format(istDate);
  }
}
//messaging widget
class ChatBubble extends StatelessWidget {
  final String text;
  final String? fileUrl;
  final String? fileType; // Pass file type explicitly or infer from URL
  final bool isSentAdmin;
  final String? time;
  final bool isReadByUser;
  final bool isReadByAdmin;

  const ChatBubble({
    super.key,
    required this.text,
    required this.isSentAdmin,
    this.time,
    required this.isReadByUser,
    required this.isReadByAdmin,
    this.fileUrl,
    this.fileType,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isSentAdmin ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        constraints: BoxConstraints(
          maxWidth: deviceWidth(context) * 0.9,
        ),
        margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
        padding: const EdgeInsets.fromLTRB(10, 10, 10, 4),
        decoration: BoxDecoration(
          color: isSentAdmin ? activeText.withOpacity(.1) : blue.withOpacity(.2),
          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(12.0),
            topRight: const Radius.circular(12.0),
            bottomLeft: isSentAdmin ? const Radius.circular(0.0) : const Radius.circular(12.0),
            bottomRight: isSentAdmin ? const Radius.circular(12.0) : const Radius.circular(0.0),
          ),
        ),
        child: Column(
          crossAxisAlignment:
          isSentAdmin ? CrossAxisAlignment.start : CrossAxisAlignment.end,
          children: [
            if (text.isNotEmpty)
              Text(
                text,
                style: TextThemeFile.black12Poppins(context),
              ),
            if (fileUrl != null && fileUrl!.isNotEmpty)
              SizedBox(width: 250,
                  child: _buildFilePreview(context)),
            if (fileUrl != null && fileUrl!.isNotEmpty) sb(5),
            Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  _formatTimeDisplay(time),
                  style: TextThemeFile.activeText9Poppins(context),
                ),
                sbw(5.0),
                if (!isSentAdmin)
                  Icon(
                    isReadByAdmin ? Icons.done_all : Icons.done,
                    color: isReadByAdmin ? achievementGradient1 : activeText,
                    size: 16.0,
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilePreview(BuildContext context) {
    if (fileUrl == null) {
      return _buildUnknownFilePreview(context);
    }
    if (fileUrl!.contains('jpg') ||fileUrl!.contains('png') || fileUrl!.contains('jpeg')) {
      return Image.network(
        fileUrl!,
        width: 250,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => const Icon(Icons.broken_image),
      );
    } else if (fileUrl!.contains('mp4')) {
      return GestureDetector(
        onTap: () {
          // Handle video playback
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => VideoPlayerScreen(videoUrl: fileUrl!)),
          );
        },
        child: Stack(
          alignment: Alignment.center,
          children: [
            VideoThumbnailWidget(
              videoUrl: fileUrl!,
            ),
            const Icon(Icons.play_circle, size: 50, color: mainColor),
          ],
        ),
      );
    } else if (fileUrl!.contains('pdf') || fileUrl!.contains('docx')) {
      return GestureDetector(
        onTap: () {
          // Open the PDF/document viewer
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DocumentViewerScreen(fileUrl: fileUrl!)),
          );
        },
        child: Row(
          children: [
            const Icon(Icons.picture_as_pdf, size: 40, color: activeText),
            sbw(10),
            Expanded(
              child: Text(
                fileUrl!.split('/').last,
                style: TextThemeFile.black12Poppins(context),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      );
    } else {
      return _buildUnknownFilePreview(context);
    }
  }

  Widget _buildUnknownFilePreview(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // Handle unknown file
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Unsupported file type")),
        );
      },
      child: Row(
        children: [
          const Icon(Icons.insert_drive_file, size: 40, color: Colors.grey),
          sbw(10),
          Expanded(
            child: Text(
              fileUrl!.split('/').last,
              style: TextThemeFile.black12Poppins(context),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  // Helper function to format time
  String _formatTimeDisplay(String? dateTime) {
    if (dateTime == null || dateTime.isEmpty) return "";
    final utcDate = DateTime.parse(dateTime).toUtc();
    final istDate = utcDate.add(const Duration(hours: 5, minutes: 30));
    return DateFormat('HH:mm').format(istDate); // Formatting to 'HH:mm' (24-hour time)
  }
}