import 'dart:math';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:mobkit_dashed_border/mobkit_dashed_border.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_dashed_border.dart';
import 'package:fantasy_app/Custom/custom_list_tile.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/transaction_model.dart';
import 'package:fantasy_app/Model/verify_detail_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Utils/pdf_download.dart';
import 'package:fantasy_app/bloc_files/statement_detail_bloc/statement_cubit.dart';

import '../../Constant/color.dart';

class TransactionDepositDetails extends StatelessWidget {
  final String screenType;
  final TransactionData transactionData;

    TransactionDepositDetails(
      {super.key, required this.screenType, required this.transactionData});

  VerifyDetailModel? verifyDetailModel;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => StatementCubit(),
      child: BlocListener<StatementCubit, StatementState>(
        listener: (context, state) async{
          if(state is StatementError){
            showTopSnackBar(context, state.error, errorToast);
          }
          if(state is StatementLoaded) {
            verifyDetailModel = state.data;
            String cleanUrl = verifyDetailModel?.data?.first.path?.split('?').first ??"";
            // Extract filename from URL
            String fileName = cleanUrl.split('/').last;
            // Decode URL encoding if present
            fileName = Uri.decodeFull(fileName);
            try {
              final filePath = await PDFDownloader.downloadPDF(verifyDetailModel?.data?.first.path ??"",fileName);
              if (filePath != null) {
                showTopSnackBar(context, "Invoice downloaded successfully", sucessToast);
              } else {
                showTopSnackBar(context, "Failed to download Invoice, please try again", errorToast);
              }
            } catch (e) {
              showTopSnackBar(context, "Failed to download Invoice, please try again $e", errorToast);
            }
          }
        },
        child: BlocBuilder<StatementCubit, StatementState>(
          builder: (context, state) {
            //context.read<StatementCubit>().downloadDepositInVoice(transactionData.sId??'');
            return Scaffold(
              backgroundColor: bodyBg,
              appBar: PreferredSize(
                  preferredSize: const Size.fromHeight(55),
                  child: GradientAppBar(
                    title: LocalizationService()
                        .getString(
                            'depositDetails', StringConstant.depositDetails)
                        .toUpperCase(),
                    statusBarColor: black,
                  )),
              body: Stack(
                children: [
                  Column(
                    children: [
                      Expanded(
                          child: SingleChildScrollView(
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
                              decoration: BoxDecoration(
                                  color: screenType == '1'
                                      ? skillScoreMainGradient3.withOpacity(0.05)
                                      : mainColor2.withOpacity(0.05),
                                  border: Border(
                                      bottom: BorderSide(color: arrowBackground))),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        RichText(
                                            text: TextSpan(children: [
                                          TextSpan(
                                              text:
                                                  StringConstant.rupeesTitle.trim(),
                                              style: screenType == '1'
                                                  ? TextThemeFile.green32Bold(
                                                      context)
                                                  : TextThemeFile.red32Bold(
                                                      context)),
                                          TextSpan(
                                              text:
                                                  transactionData.amount.toString(),
                                              style: screenType == '1'
                                                  ? TextThemeFile
                                                      .green32BoldKunnari(context)
                                                  : TextThemeFile.red32BoldKunnari(
                                                      context))
                                        ])),
                                        screenType == '1'
                                            ? Text(
                                                'Successful - ${formatToIST(transactionData.createdAt.toString())}',
                                                style: TextThemeFile
                                                    .black14RegularPoppins(context),
                                              )
                                            : Text(
                                                'Failed - ${formatToIST(transactionData.createdAt.toString())}',
                                                style: TextThemeFile
                                                    .black14RegularPoppins(context),
                                              )
                                      ],
                                    ),
                                  ),
                                  Container(
                                    height: 40,
                                    width: 40,
                                    padding:
                                        const EdgeInsets.only(left: 10, right: 10),
                                    decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: screenType == '1'
                                            ? skillScoreMainGradient3
                                                .withOpacity(0.1)
                                            : transactionFailedGradient
                                                .withOpacity(0.1)),
                                    child: SvgPicture.asset(
                                      screenType == '1'
                                          ? ImagePathConstant
                                              .depositTransactionSucess
                                          : ImagePathConstant
                                              .depositTransactionFailed,
                                    ),
                                  )
                                ],
                              ),
                            ),
                            Container(
                              alignment: Alignment.centerLeft,
                              margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    StringConstant.from,
                                    style: TextThemeFile.activeText14MediumPoppins(
                                        context),
                                  ),
                                  sb(3),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              transactionData.card == null
                                                  ? transactionData.bank ?? ''
                                                  : transactionData.card?.network ??
                                                      '',
                                              style: TextThemeFile
                                                  .black14MediumPoppins(context),
                                            ),
                                          ],
                                        ),
                                      ),
                                      ClipOval(
                                          child: CachedNetworkImage(
                                        imageUrl:
                                            transactionData.paymentTypeLogo ?? '',
                                        height: 35,
                                        width: 35,
                                        errorWidget: (context, url, error) {
                                          return Container();
                                        },
                                      ))
                                    ],
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(top: 15),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Expanded(
                                            child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              LocalizationService().getString(
                                                  'transactionId',
                                                  StringConstant.transactionId),
                                              style: TextThemeFile
                                                  .activeText14MediumPoppins(
                                                      context),
                                            ),
                                            Text(
                                              transactionData.paymentId ?? '',
                                              style: TextThemeFile
                                                  .black12NormalPoppins(context),
                                            )
                                          ],
                                        )),
                                        InkWell(
                                          onTap: () {
                                            Clipboard.setData(ClipboardData(
                                                text: transactionData.paymentId ??
                                                    ''));
                                            showTopSnackBar(
                                                context,
                                                'The TransactionId has been copied Successfully',
                                                sucessToast);
                                          },
                                          overlayColor:
                                              WidgetStateColor.transparent,
                                          child: Container(
                                            padding: const EdgeInsets.fromLTRB(
                                                14, 5, 14, 5),
                                            decoration: BoxDecoration(
                                                border: Border.all(
                                                    color: black, width: 1),
                                                borderRadius:
                                                    BorderRadius.circular(68)),
                                            child: Row(
                                              children: [
                                                SvgPicture.asset(
                                                  ImagePathConstant.copySvg,
                                                  height: 15,
                                                  width: 15,
                                                ),
                                                sbw(5),
                                                Text(
                                                  LocalizationService().getString(
                                                      'copy', StringConstant.copy),
                                                  style: TextThemeFile
                                                      .black10SemiBoldPoppins(
                                                          context),
                                                )
                                              ],
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(top: 24),
                                    child: Text(
                                      LocalizationService().getString(
                                          'depositDetails',
                                          StringConstant.depositDetails),
                                      style:
                                          TextThemeFile.black14SemiBoldPoppinsFixed(
                                              context),
                                    ),
                                  ),
                                  Container(
                                    margin:
                                        const EdgeInsets.only(top: 10, bottom: 0),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                          color: arrowBackground, width: 1),
                                      color: white,
                                    ),
                                    child: Column(
                                      children: [
                                        Container(
                                          margin: const EdgeInsets.fromLTRB(
                                              13, 10, 13, 28),
                                          child: Row(
                                            children: [
                                              Expanded(
                                                  child: Text(
                                                LocalizationService().getString(
                                                    'depositAmountExceptTax',
                                                    StringConstant
                                                        .depositAmountExceptTax),
                                                style: TextThemeFile
                                                    .black13MediumPoppins(context),
                                              )),
                                              RichText(
                                                  text: TextSpan(children: [
                                                TextSpan(
                                                    text: StringConstant.rupeesTitle
                                                        .trim(),
                                                    style:
                                                        TextThemeFile.black13Medium(
                                                            context)),
                                                TextSpan(
                                                    text: screenType == '1'
                                                        ? transactionData
                                                            .depositAmount
                                                            .toString()
                                                        : transactionData.amount
                                                            .toString(),
                                                    style: TextThemeFile
                                                        .black13MediumKunnari(
                                                            context))
                                              ]))
                                            ],
                                          ),
                                        ),
                                        Container(
                                          margin: const EdgeInsets.fromLTRB(
                                              13, 0, 13, 38),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Row(
                                                children: [
                                                  Container(
                                                      decoration:
                                                          const BoxDecoration(
                                                              border: DashedBorder(
                                                                  bottom: BorderSide(
                                                                      color:
                                                                          blackBg,
                                                                      width: 1),
                                                                  dashLength: 5)),
                                                      child: Text(
                                                        'Govt. Tax ',
                                                        style: TextThemeFile
                                                            .black13MediumPoppins(
                                                                context),
                                                      )),
                                                  Text(
                                                    '(${transactionData.taxRate.toString()}% GST)',
                                                    style: TextThemeFile
                                                        .black13MediumPoppins(
                                                            context),
                                                  )
                                                ],
                                              ),
                                              RichText(
                                                  text: TextSpan(children: [
                                                TextSpan(
                                                    text: StringConstant.rupeesTitle
                                                        .trim(),
                                                    style:
                                                        TextThemeFile.black13Bold(
                                                            context)),
                                                TextSpan(
                                                    text: transactionData.taxAmount
                                                        .toString(),
                                                    style: TextThemeFile
                                                        .black13BoldKunnari(
                                                            context))
                                              ]))
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          height: 1,
                                          width: deviceWidth(context),
                                          child: CustomPaint(
                                            painter: CustomDashedBorder(
                                                dashSpace: 5,
                                                dashWidth: 5,
                                                strokeWidth: 0.5,
                                                color: blackBg),
                                          ),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.fromLTRB(
                                              13, 14, 13, 10),
                                          decoration: BoxDecoration(
                                              borderRadius: const BorderRadius.only(
                                                  bottomRight: Radius.circular(8),
                                                  bottomLeft: Radius.circular(8)),
                                              gradient: LinearGradient(
                                                colors: screenType == '2'
                                                    ? [
                                                        white,
                                                        transactionFailedGradient1,
                                                        transactionFailedGradient2
                                                      ]
                                                    : [
                                                        white,
                                                        transactionSucessGradient1,
                                                        transactionSucessGradient2
                                                      ],
                                                stops: const [0, 1, 1],
                                                begin: Alignment.topCenter,
                                                end: Alignment.bottomCenter,
                                              )),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                'Total',
                                                style: screenType == '1'
                                                    ? TextThemeFile
                                                        .green13SemiBoldPoppins(
                                                            context)
                                                    : TextThemeFile
                                                        .red13SemiBoldPoppins(
                                                            context),
                                              ),
                                              RichText(
                                                  text: TextSpan(children: [
                                                TextSpan(
                                                    text: StringConstant.rupeesTitle
                                                        .trim(),
                                                    style: screenType == '1'
                                                        ? TextThemeFile.green13Bold(
                                                            context)
                                                        : TextThemeFile.red13Bold(
                                                            context)),
                                                TextSpan(
                                                    text: transactionData.amount
                                                        .toString(),
                                                    style: screenType == '1'
                                                        ? TextThemeFile
                                                            .green13BoldKunnari(
                                                                context)
                                                        : TextThemeFile
                                                            .red13BoldKunnari(
                                                                context))
                                              ]))
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (screenType == '1')
                                    InkWell(
                                      onTap: () {
                                        callNextScreen(
                                            context, AppRoute.discountPointsAwarded,
                                            argument: {
                                              'transactionData': transactionData
                                            });
                                      },
                                      child: Container(
                                        margin: const EdgeInsets.only(top: 15),
                                        padding: const EdgeInsets.fromLTRB(
                                            12, 16, 12, 16),
                                        decoration: BoxDecoration(
                                            color: white,
                                            borderRadius: BorderRadius.circular(8),
                                            border: Border.all(
                                                color: myMatchCardBg, width: 1)),
                                        child: Row(
                                          children: [
                                            Image.asset(
                                              ImagePathConstant
                                                  .fillDiscountBonusSvg,
                                              height: 24,
                                              width: 24,
                                              color: skillScoreMainGradient3,
                                            ),
                                            sbw(10),
                                            Expanded(
                                                child: Text(
                                              'Discount Points Worth',
                                              style: TextThemeFile
                                                  .black13MediumPoppins(context),
                                            )),
                                            sbw(7),
                                            RichText(
                                                text: TextSpan(children: [
                                              TextSpan(
                                                  text: StringConstant.rupeesTitle
                                                      .trim(),
                                                  style:
                                                      TextThemeFile.black14SemiBold(
                                                          context)),
                                              TextSpan(
                                                  text: transactionData
                                                      .discountCredit
                                                      .toString(),
                                                  style: TextThemeFile
                                                      .blackBg14SemiBoldPoppins(
                                                          context))
                                            ])),
                                            const Icon(
                                              Icons.arrow_forward_ios_sharp,
                                              color: blackBg,
                                              size: 18,
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  if (screenType == '1') ...[
                                    Container(
                                      margin: const EdgeInsets.only(top: 15),
                                      padding: const EdgeInsets.only(
                                          top: 15, bottom: 15, left: 0, right: 13),
                                      decoration: BoxDecoration(
                                          color: white,
                                          border: Border.all(
                                              color: arrowBackground, width: 1),
                                          borderRadius: BorderRadius.circular(8)),
                                      child: Row(
                                        children: [
                                          Column(
                                            children: [
                                              Container(
                                                  margin: const EdgeInsets.only(
                                                      left: 19),
                                                  child: SvgPicture.asset(
                                                    ImagePathConstant
                                                        .paymentRequest,
                                                  )),
                                              SizedBox(
                                                height: 19,
                                                child: Transform.rotate(
                                                  angle: pi / 2,
                                                  child: SizedBox(
                                                    height: 1,
                                                    width: 16,
                                                    child: CustomPaint(
                                                      painter: CustomDashedBorder(
                                                          dashWidth: 3,
                                                          dashSpace: 1,
                                                          strokeWidth: 1,
                                                          color: devinderColor),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                  margin: const EdgeInsets.only(
                                                      left: 19),
                                                  child: SvgPicture.asset(
                                                    ImagePathConstant
                                                        .paymentRequestSucess,
                                                  )),
                                            ],
                                          ),
                                          sbw(15),
                                          Expanded(
                                              child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    LocalizationService().getString(
                                                        'requestRaised',
                                                        StringConstant
                                                            .requestRaised),
                                                    style: TextThemeFile
                                                        .black13MediumPoppins(
                                                            context),
                                                  ),
                                                  Text(
                                                    formatToIST(transactionData
                                                        .createdAt
                                                        .toString()),
                                                    style: TextThemeFile
                                                        .activeText11Poppins(
                                                            context),
                                                  )
                                                ],
                                              ),
                                              sb(19),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    LocalizationService().getString(
                                                        'requestSuccess',
                                                        StringConstant
                                                            .requestSuccess),
                                                    style: TextThemeFile
                                                        .green13MediumPoppins(
                                                            context),
                                                  ),
                                                  Text(
                                                    formatToIST(transactionData
                                                        .updatedAt
                                                        .toString()),
                                                    style: TextThemeFile
                                                        .activeText11Poppins(
                                                            context),
                                                  )
                                                ],
                                              )
                                            ],
                                          ))
                                        ],
                                      ),
                                    )
                                  ] else ...[
                                    Container(
                                      margin: const EdgeInsets.only(top: 15),
                                      padding: const EdgeInsets.only(
                                          top: 15, bottom: 15, left: 0, right: 13),
                                      decoration: BoxDecoration(
                                          color: white,
                                          border: Border(
                                              top: BorderSide(
                                                  color: arrowBackground, width: 1),
                                              left: BorderSide(
                                                  color: arrowBackground, width: 1),
                                              right: BorderSide(
                                                  color: arrowBackground,
                                                  width: 1)),
                                          borderRadius: const BorderRadius.only(
                                              topRight: Radius.circular(8),
                                              topLeft: Radius.circular(8))),
                                      child: Row(
                                        children: [
                                          Column(
                                            children: [
                                              Container(
                                                  margin: const EdgeInsets.only(
                                                      left: 19),
                                                  child: SvgPicture.asset(
                                                    ImagePathConstant
                                                        .paymentRequest,
                                                  )),
                                              SizedBox(
                                                height: 19,
                                                child: Transform.rotate(
                                                  angle: pi / 2,
                                                  child: SizedBox(
                                                    height: 1,
                                                    width: 16,
                                                    child: CustomPaint(
                                                      painter: CustomDashedBorder(
                                                          dashWidth: 3,
                                                          dashSpace: 1,
                                                          strokeWidth: 1,
                                                          color: devinderColor),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              Container(
                                                  margin: const EdgeInsets.only(
                                                      left: 19),
                                                  child: SvgPicture.asset(
                                                    ImagePathConstant
                                                        .paymentRequestDeclined,
                                                  )),
                                            ],
                                          ),
                                          sbw(15),
                                          Expanded(
                                              child: Column(
                                            children: [
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    LocalizationService().getString(
                                                        'requestRaised',
                                                        StringConstant
                                                            .requestRaised),
                                                    style: TextThemeFile
                                                        .black13MediumPoppins(
                                                            context),
                                                  ),
                                                  Text(
                                                    formatToIST(transactionData
                                                        .createdAt
                                                        .toString()),
                                                    style: TextThemeFile
                                                        .activeText11Poppins(
                                                            context),
                                                  )
                                                ],
                                              ),
                                              sb(19),
                                              Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    LocalizationService().getString(
                                                        'requestDeclined',
                                                        StringConstant
                                                            .requestDeclined),
                                                    style: TextThemeFile
                                                        .red13MediumPoppins(
                                                            context),
                                                  ),
                                                  Text(
                                                    formatToIST(transactionData
                                                        .updatedAt
                                                        .toString()),
                                                    style: TextThemeFile
                                                        .activeText11Poppins(
                                                            context),
                                                  )
                                                ],
                                              )
                                            ],
                                          ))
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding:
                                          const EdgeInsets.fromLTRB(17, 6, 17, 8),
                                      decoration: BoxDecoration(
                                          color: transactionFailedNoteBg,
                                          border: Border(
                                              bottom: BorderSide(
                                                  color: arrowBackground,
                                                  width: 1)),
                                          borderRadius: const BorderRadius.only(
                                              bottomLeft: Radius.circular(8),
                                              bottomRight: Radius.circular(8))),
                                      child: Text(
                                        LocalizationService().getString(
                                            'unexpectedError',
                                            StringConstant.unexpectedError),
                                        style: TextThemeFile.black11MediumPoppins(
                                            context),
                                      ),
                                    )
                                  ]
                                ],
                              ),
                            )
                          ],
                        ),
                      )),
                      Container(
                        decoration: const BoxDecoration(color: white),
                        child: Column(
                          children: [
                            if (screenType == '1')
                              Container(
                                padding: const EdgeInsets.fromLTRB(18, 5, 10, 5),
                                decoration: BoxDecoration(
                                    border: Border(
                                        bottom: BorderSide(
                                            color: arrowBackground, width: 1))),
                                child: CustomListTile(
                                  onTap: (){
                                    context.read<StatementCubit>().downloadDepositInVoice(transactionData.sId??'');
                                  },
                                  title: LocalizationService().getString(
                                      'detailsAndTaxDetails',
                                      StringConstant.detailsAndTaxDetails),
                                  leadingIconPath:
                                      ImagePathConstant.statementDownload,
                                  leadingIconHeight: 22,
                                  leadingIconWidth: 22,
                                  trailingIconPath: ImagePathConstant.rightArrow,
                                ),
                              ),
                            Container(
                              padding: const EdgeInsets.fromLTRB(18, 5, 10, 5),
                              decoration: BoxDecoration(
                                  border: Border(
                                      bottom: BorderSide(
                                          color: arrowBackground, width: 1))),
                              child: CustomListTile(
                                onTap: (){
                                  callNextScreen(context, AppRoute.generateQuery);
                                },
                                title: LocalizationService()
                                    .getString('needHelp', StringConstant.needHelp),
                                leadingIconPath: ImagePathConstant.question,
                                leadingIconHeight: 25,
                                leadingIconWidth: 25,
                                trailingIconPath: ImagePathConstant.rightArrow,
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                  if(state is StatementLoading)showProgressBar()
                ],
              ),
            );
          },
        ),
      ),
    );
  }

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
}
