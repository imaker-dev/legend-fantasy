import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradient_borders/gradient_borders.dart';
import 'package:mobkit_dashed_border/mobkit_dashed_border.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/taxation_model.dart';
import 'package:fantasy_app/Model/verify_detail_model.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/all_repo/payment_repo.dart';
import 'package:fantasy_app/bloc_files/payment_bloc/payments_cubit.dart';
import 'package:fantasy_app/bloc_files/verify_details/verify_details_cubit.dart';
import 'package:fantasy_app/main.dart';

class WithdrawalAmount extends StatefulWidget {
  final VerifyDetailData verifyDetailData;
  const WithdrawalAmount({super.key, required this.verifyDetailData});

  @override
  State<WithdrawalAmount> createState() => _WithdrawalAmountState();
}

class _WithdrawalAmountState extends State<WithdrawalAmount> {
  final amountController = TextEditingController();
  PaymentRepo paymentRepo = PaymentRepo();
  bool isWithdrawEnable = false;
  TaxationModel? taxationModel;
  VerifyDetailData? verifyDetailData;
    //hide account number except last four digit 
  String maskBankACNumber(String bankACNumber) {
    int length = bankACNumber.length;
    if (length > 4) {
      return 'X' * (length - 4) + bankACNumber.substring(length - 4);
    } else {
      return '';
    }
  }

  @override
  void initState() {
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context);// TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return BlocProvider(
      create: (context) => PaymentsCubit(paymentRepo),
      child: BlocListener<PaymentsCubit, PaymentsState>(
        listener: (context, state) {
          if (state is PaymentError) {
            //throws error message
            showTopSnackBar(context, state.error, errorToast);
          }
          if (state is PaymentLoadedData) {
            //payment success data get from api
            verifyDetailData = state.data.data.first;
            AppPreference.setString(StringConstant.balance, verifyDetailData?.balance.toString());
            showTopSnackBar(context, state.data.message, sucessToast);
            pop(context);
          }
          if(state is PaymentAmountOnChange){
            taxationModel=state.taxationModel;
          }
        },
        child: BlocBuilder<PaymentsCubit, PaymentsState>(
          builder: (context, state) {
            if(state is PaymentsInitial){
              context.read<PaymentsCubit>().withdrawAmountTaxCalculation('0');
            }
            return Scaffold(
              appBar: PreferredSize(
                  preferredSize: const Size.fromHeight(55),
                  child: GradientAppBar(
                    title:LocalizationService().getString('withdraw',StringConstant.withdraw).toUpperCase(),
                  )),
              body: Stack(
                children: [
                  Column(
                    children: [
                      Expanded(
                          child: SingleChildScrollView(
                            child: Column(
                            children: [
                            Stack(
                              children: [
                                Container(
                                  padding: const EdgeInsets.only(bottom: 4),
                                  decoration: BoxDecoration(color: withdrawBg,
                                      borderRadius: const BorderRadius.only(
                                          bottomRight: Radius.circular(15),
                                          bottomLeft: Radius.circular(15)),
                                      border: GradientBoxBorder(width: 2,
                                          gradient: LinearGradient(colors: [
                                            withdrawGradient1.withOpacity(0.2),
                                            splashBgColor,
                                            withdrawGradient1.withOpacity(0.2)
                                          ]))),
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.only(left: 16, right: 16,top:12),
                                        child: Row(
                                          children: [

                                            Expanded(
                                                child: Text( LocalizationService().getString('yourWinnings',StringConstant.yourWinnings),
                                              style: TextThemeFile.black16SemiBoldPoppins(context),
                                            )),
                                            RichText(
                                                text: TextSpan(children: [
                                              TextSpan(
                                                  text: StringConstant.rupeesTitle.trim(),
                                                  style: TextThemeFile.green16Bold(context)),
                                              TextSpan(
                                                  text: '0',
                                                  style: TextThemeFile.green16Bold(context)),
                                            ]))
                                          ],
                                        ),
                                      ),
                                      sb(15),
                                      Text( LocalizationService().getString('withdraw',StringConstant.withdraw),
                                        style: TextThemeFile.black14MediumPoppins(context),),
                                      sb(10),
                                      Row(
                                        children: [
                                          Expanded(child: Container()),
                                          Container(
                                            margin: const EdgeInsets.only(top: 14),
                                            padding: const EdgeInsets.fromLTRB(36, 5, 36, 5),
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                                color: splashBgColor.withOpacity(0.12),
                                                borderRadius: BorderRadius.circular(5),
                                                border: Border.all(
                                                    color: splashBgColor, width: 1)),
                                            child: RichText(
                                              text: TextSpan(children: [
                                                TextSpan(
                                                    text: StringConstant.rupeesTitle.trim(),
                                                    style: TextThemeFile.black40Medium(context)),
                                                TextSpan(
                                                    text: '0',
                                                    style: TextThemeFile.black40BoldKunnari(context))
                                              ]),
                                            ),
                                          ),
                                          Expanded(child: Container()),
                                        ],
                                      ),
                                      Text("Minimum ₹${widget.verifyDetailData.minimumWidrawAmount ??0}",
                                        style: TextThemeFile.black14MediumPoppins(context),),
                                      sb(10),
                                      // Container(
                                      //   margin: const EdgeInsets.only(top: 19),
                                      //   child: Row(
                                      //     mainAxisAlignment: MainAxisAlignment.center,
                                      //     children: [
                                      //       RichText(
                                      //           text: TextSpan(children: [
                                      //         TextSpan(
                                      //             text: 'Withdrawal (after Govt. Tax): ',
                                      //             style: TextThemeFile.black14RegularPoppins(context)),
                                      //         TextSpan(
                                      //             text: StringConstant.rupeesTitle
                                      //                 .trim(),
                                      //             style: TextThemeFile.splashBgColor14SemiBold(context)),
                                      //         TextSpan(
                                      //             text: taxationModel?.data?.balanceWillCredited.toString()??'',
                                      //             style: TextThemeFile.splashBgColor14SemiBoldPoppins(context)),
                                      //       ]))
                                      //     ],
                                      //   ),
                                      // ),
                                      // Container(
                                      //   margin:
                                      //       const EdgeInsets.only(top: 3, ),
                                      //   padding: const EdgeInsets.only(bottom: 2),
                                      //   decoration: const BoxDecoration(
                                      //       border: DashedBorder(
                                      //     bottom: BorderSide(
                                      //         color: devinderColor, width: 1),
                                      //     dashLength: 3,
                                      //   )),
                                      //   child: Text( LocalizationService().getString('learnHowCalculated',StringConstant.learnHowCalculated),
                                      //     style: TextThemeFile.black14RegularPoppins(context),
                                      //   ),
                                      // ),sb(30)
                                    ],
                                  ),
                                ),
                                Positioned(
                                    child: Container(
                                  padding: const EdgeInsets.only(bottom: 2),
                                  decoration: const BoxDecoration(
                                    color: withdrawBg,
                                    borderRadius: BorderRadius.only(
                                        bottomRight: Radius.circular(15),
                                        bottomLeft: Radius.circular(15)),
                                  ),
                                  child: Column(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.only(left: 16, right: 16,top:12),
                                        child: Row(
                                          children: [
                                            // Image.asset(
                                            //   ImagePathConstant.colorfulMedalImage, height: 48, width: 48,),
                                           // sbw(15),
                                            Expanded(
                                                child: Text(LocalizationService().getString('yourWinnings',StringConstant.yourWinnings),
                                              style: TextThemeFile.black16SemiBoldPoppins(context),
                                            )),
                                            RichText(
                                                text: TextSpan(children: [
                                              TextSpan(
                                                  text: StringConstant.rupeesTitle.trim(),
                                                  style: TextThemeFile.green16Bold(context)),
                                              TextSpan(
                                                  text: formatToIndianCurrency(
                                                      widget.verifyDetailData.eligibleWithdraw),
                                                  style: TextThemeFile.green16Bold(context)),
                                            ]))
                                          ],
                                        ),
                                      ),
                                      sb(15),
                                      Text( LocalizationService().getString('withdraw',StringConstant.withdraw),
                                        style: TextThemeFile.black14MediumPoppins(context),),


                                      sb(10),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Expanded(child: Container()),
                                              IntrinsicWidth(
                                                child: Container(
                                                  color: splashBgColor.withOpacity(0.12),
                                                  child: TextFormField(
                                                    style: TextThemeFile.black40BoldKunnari(context),
                                                    textAlignVertical: TextAlignVertical.center,
                                                    controller: amountController,
                                                    keyboardType: TextInputType.number,
                                                    scrollPadding: const EdgeInsets.only(
                                                            left: 20, right: 20),
                                                    inputFormatters: [
                                                      FilteringTextInputFormatter
                                                          .allow(RegExp(r'[0-9]')),
                                                    ],
                                                    decoration: InputDecoration(
                                                      contentPadding: const EdgeInsets.only(right: 10, left: 10),
                                                      prefixIconConstraints:
                                                          const BoxConstraints(maxHeight: 48),
                                                      prefixIcon: Container(
                                                          margin: const EdgeInsets.only(left: 10),
                                                          child: Text(
                                                            StringConstant.rupeesTitle.trim(),
                                                            textAlign: TextAlign.right,
                                                            style: TextThemeFile.black40Medium(context),
                                                          )),
                                                      enabledBorder: const OutlineInputBorder(
                                                              borderSide: BorderSide(
                                                                  color: splashBgColor, width: 1)),
                                                      border: const OutlineInputBorder(
                                                              borderSide: BorderSide(
                                                                  color: splashBgColor, width: 1)),
                                                      focusedBorder: const OutlineInputBorder(
                                                              borderSide: BorderSide(
                                                                  color: splashBgColor, width: 1)),
                                                    ),
                                                    onChanged: (String? val) {
                                                      setState(() {
                                                        if (val?.isNotEmpty ?? false) {
                                                          context.read<PaymentsCubit>().withdrawAmountTaxCalculation(amountController.text);
                                                          if (double.parse(val ?? '0') <=
                                                              59) {
                                                            isWithdrawEnable = false;
                                                            showTopSnackBar(
                                                                context,
                                                                'The withdrawal amount must be at least ${widget.verifyDetailData.minimumWidrawAmount}.',
                                                                warnToast);
                                                          } else if (double.parse(val ?? '0') >
                                                              double.parse(widget.verifyDetailData
                                                                  .eligibleWithdraw.toString()
                                                              )) {
                                                            isWithdrawEnable = false;
                                                            showTopSnackBar(context,
                                                                'Insufficient wallet balance. Please enter a lower amount.',
                                                                errorToast);
                                                          } else if (double.parse(
                                                                  amountController.text) >= widget.verifyDetailData.minimumWidrawAmount) {
                                                            isWithdrawEnable = true;

                                                          } else if (double.parse(
                                                                  amountController.text) > 10000001) {
                                                            isWithdrawEnable = false;
                                                          } else {
                                                            isWithdrawEnable = false;
                                                          }
                                                        }
                                                      });
                                                    },
                                                  ),
                                                ),
                                              ),
                                              Expanded(child: Container()),
                                            ],
                                          ),
                                        ],
                                      ),
                                      sb(10),
                                      Text("Minimum ₹${widget.verifyDetailData.minimumWidrawAmount ??0}",
                                        style: TextThemeFile.black14Bold(context),),
                                      // Container(
                                      //   margin: const EdgeInsets.only(top: 19),
                                      //   child: Row(
                                      //     mainAxisAlignment: MainAxisAlignment.center,
                                      //     children: [
                                      //       RichText(
                                      //           text: TextSpan(children: [
                                      //         TextSpan(
                                      //             text:LocalizationService().getString('withdrawalWithGovtTax',StringConstant.withdrawalWithGovtTax),
                                      //             style: TextThemeFile.black14RegularPoppins(context)),
                                      //         TextSpan(
                                      //             text: StringConstant.rupeesTitle.trim(),
                                      //             style: TextThemeFile.splashBgColor14SemiBold(context)),
                                      //         TextSpan(
                                      //             text: taxationModel?.data?.balanceWillCredited.toString()??'',
                                      //             style: TextThemeFile.splashBgColor14SemiBoldPoppins(context)),
                                      //       ]))
                                      //     ],
                                      //   ),
                                      // ),
                                      // InkWell(
                                      //   onTap: (){
                                      //     if(state is !VerifyProcessingState && state is !VerifyLoadingState){
                                      //       //taxCalculateBottomSheet(context);
                                      //     }
                                      //   },
                                      //   child: Container(
                                      //     margin:
                                      //         const EdgeInsets.only(top: 3, ),
                                      //     padding: const EdgeInsets.only(bottom: 3),
                                      //     decoration: const BoxDecoration(
                                      //         border: DashedBorder(
                                      //       bottom: BorderSide(color: devinderColor, width: 1),
                                      //       dashLength: 3,
                                      //     )),
                                      //     child: Text( LocalizationService().getString('learnHowCalculated',StringConstant.learnHowCalculated),
                                      //       style: TextThemeFile.black14RegularPoppins(context),
                                      //     ),
                                      //   ),
                                      // ),
                                      sb(30)
                                    ],
                                  ),
                                ))
                              ],
                            ),
                            Container(
                              alignment: Alignment.centerLeft,
                              margin: const EdgeInsets.only(
                                  top: 19, left: 16, right: 16, bottom: 10),
                              child: Text( LocalizationService().getString('sendWinnings',StringConstant.sendWinnings),
                                style: TextThemeFile.blackBg14SemiBoldPoppins(context),
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.only(left: 16, right: 16),
                              child: Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(10),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        border: Border.all(color: withdrawBorder)),
                                    child: SvgPicture.asset(
                                      ImagePathConstant.bank,
                                      colorFilter: const ColorFilter.mode(splashBgColor, BlendMode.srcIn),
                                    ),
                                  ),
                                  sbw(15),
                                  Column(crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        widget.verifyDetailData.bankName ?? '',
                                        style: TextThemeFile.black14MediumPoppins(context),
                                      ),
                                      Text(
                                        maskBankACNumber(widget
                                            .verifyDetailData.bankACNumber.toString()),
                                        style: TextThemeFile.activeText14Poppins(context),
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ),
                                                ],
                                              ),
                          )),
                      if(betaVersion != '')...[
                        Container(
                          color: lightRed.withOpacity(.6),
                          margin: const EdgeInsets.only(top: 10,bottom: 20),
                          padding: const EdgeInsets.all(16.0),
                          child: Text("*Note: $betaVersion",style: TextThemeFile.red13MediumPoppins(context),),
                        ),
                      ],
                      CustomButton(
                          title: LocalizationService().getString('withdrawNow',StringConstant.withdrawNow),
                          onPress: () {
                            //withdraw amount api calling
                            if(state is !PaymentLoading){
                              Map<String,String> formData={"withdrawal_amount":amountController.text};
                              context.read<PaymentsCubit>().withdrawAmount(formData);
                            }
                          },
                          margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                          padding: const EdgeInsets.fromLTRB(0, 9, 0, 9),
                          bgColor: isWithdrawEnable ? sucessToast : activeText,
                          borderRadius: 4,
                          textStyle: TextThemeFile.white18BoldKunnari(context))
                    ],
                  ),
                  if(state is PaymentLoading)Positioned.fill(child: showProgressBar())
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  void taxCalculateBottomSheet(BuildContext context){
    showModalBottomSheet(context: context,isScrollControlled: true,
        backgroundColor: transparent,
        builder: (builder){
      return Container(
        decoration: const BoxDecoration(
          color: white,borderRadius: BorderRadius.only(topLeft: Radius.circular(12),topRight: Radius.circular(12))
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.only(left: 16,right: 16,top: 12,bottom: 12),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color:borderColor,width: 1))
              ),
              child: Row(
                children: [
                  InkWell(onTap:(){
                    pop(context);
                  },child: const Icon(Icons.close,color: black,),),
                  Expanded(child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text('Govt. Tax(TDS) BreakUp',style: TextThemeFile.black16SemiBoldPoppins(context),),
                      Text('Financial Year 2024-25',style: TextThemeFile.textColor10PoppinsRegular(context),),
                    ],
                  )),
                  InkWell(onTap:(){},child: const Icon(Icons.close,color: transparent,),)
                ],
              ),
            ),
            sb(15),
            RichText(text: TextSpan(children: [
              TextSpan(
                text: StringConstant.rupeesTitle.trim(),
                style: TextThemeFile.blackBold30(context)
              ),
              TextSpan(
                text: '88',
                style: TextThemeFile.blackBold30Poppins(context)
              ),
            ])),
            sb(4),
            Text('Withdrawal (after Govt. Tax)',style: TextThemeFile.textColor14PoppinsMedium(context)),sb(6),
            Container(
              margin: const EdgeInsets.only(left: 12,right: 12),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
              border: Border.all(color: borderColor,width: 1),borderRadius: BorderRadius.circular(8)
            ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(05),
                    constraints: BoxConstraints(minWidth: deviceWidth(context)),
                    decoration:   BoxDecoration(
                      border: DashedBorder(dashLength: 3,bottom: BorderSide(color: textColor.withOpacity(0.5)))
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [ 
                            Expanded(child: Text('Total Withdrawals (1 April onwards)',style: TextThemeFile.black13Poppins(context),)),
                            RichText(text: TextSpan(children: [
                              TextSpan(
                                text: StringConstant.rupeesTitle,
                                style: TextThemeFile.black13(context)
                              ),TextSpan(
                                text: '541',
                                style: TextThemeFile.black13Poppins(context)
                              )
                            ]))
                          ],
                        ),
                        Text('Including current withdrawals amount',style: TextThemeFile.textColor12PoppinsRegular(context),),
                        sb(10),
                        Row(
                          children: [
                            Expanded(child: Text('Total Deposit (1 April onwards)',style: TextThemeFile.black13Poppins(context),)),
                            RichText(text: TextSpan(children: [
                              TextSpan(
                                  text: StringConstant.rupeesTitle,
                                  style: TextThemeFile.black13(context)
                              ),TextSpan(
                                  text: '541',
                                  style: TextThemeFile.black13Poppins(context)
                              )
                            ]))
                          ],
                        ),sb(10),
                      ],
                    ),
                  ),
                  sb(10),
                  Container(
                    padding: const EdgeInsets.all(05),
                    constraints: BoxConstraints(minWidth: deviceWidth(context)),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(child: Text('Taxable Amount',style: TextThemeFile.black13Poppins(context),)),
                            RichText(text: TextSpan(children: [
                              TextSpan(
                                  text: StringConstant.rupeesTitle,
                                  style: TextThemeFile.black13(context)
                              ),TextSpan(
                                  text: '0',
                                  style: TextThemeFile.black13Poppins(context)
                              )
                            ]))
                          ],
                        ),
                        sb(10),
                        Row(
                          children: [
                            Expanded(child: Text('30% Govt. Tax (TDS)',style: TextThemeFile.black13Poppins(context),)),
                            RichText(text: TextSpan(children: [
                              TextSpan(
                                  text: StringConstant.rupeesTitle,
                                  style: TextThemeFile.black13(context)
                              ),TextSpan(
                                  text: '0',
                                  style: TextThemeFile.black13Poppins(context)
                              )
                            ]))
                          ],
                        ),
                      ],
                    ),
                  ),sb(10),
                  Container(
                    padding: const EdgeInsets.only(left: 05,right: 5,top: 8,bottom: 8),
                    constraints: BoxConstraints(minWidth: deviceWidth(context)),
                    decoration:   BoxDecoration(
                      borderRadius: BorderRadius.circular(4),
                      gradient: const LinearGradient(
                        stops: [0, 1],
                        begin: Alignment(-0.4, -0.5),
                        end: Alignment.bottomRight,
                          colors: [
                        taxBgGradient1,white
                      ],)
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(child: Text('Tax (TDS) Paid Till Date',style: TextThemeFile.black13Poppins(context),)),
                            RichText(text: TextSpan(children: [
                              TextSpan(
                                  text: '-${StringConstant.rupeesTitle}',
                                  style: TextThemeFile.black13(context)
                              ),TextSpan(
                                  text: '0',
                                  style: TextThemeFile.black13Poppins(context)
                              )
                            ]))
                          ],
                        ),
                        sb(10),
                        Row(
                          children: [
                            Expanded(child: Text('30% Govt. Tax (TDS)',style: TextThemeFile.black13Poppins(context),)),
                            RichText(text: TextSpan(children: [
                              TextSpan(
                                  text: StringConstant.rupeesTitle,
                                  style: TextThemeFile.black13(context)
                              ),TextSpan(
                                  text: '0',
                                  style: TextThemeFile.black13Poppins(context)
                              )
                            ]))
                          ],
                        ),
                      ],
                    ),
                  ),sb(15),
                  Container(
                    padding: const EdgeInsets.all(05),
                    constraints: BoxConstraints(minWidth: deviceWidth(context)),
                    decoration:   BoxDecoration(
                        border: Border(top: BorderSide(color: textColor.withOpacity(0.5)))
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        sb(8),
                        Row(
                          children: [
                            Expanded(child: Text('Withdrawals (after Govt. Tax)',style: TextThemeFile.black16SemiBoldPoppins(context),)),
                            RichText(text: TextSpan(children: [
                              TextSpan(
                                  text: StringConstant.rupeesTitle,
                                  style: TextThemeFile.black16SemiBold(context)
                              ),TextSpan(
                                  text: '541',
                                  style: TextThemeFile.black16SemiBoldPoppins(context)
                              )
                            ]))
                          ],
                        ),

                      ],
                    ),
                  ),

                ],
              ),
            ),
            sb(15),
            Container(
              padding: const EdgeInsets.only(left: 12,right: 12),
              child: RichText(text: TextSpan(
                children: [
                  TextSpan(
                    text: 'Note: ',style: TextThemeFile.black12Bold(context)
                  ),
                  TextSpan(
                    text: 'FANTASY APP follows the new TDS law set for the Online Gaming Industry by the Income Tax Act of India (Section 194BA)',
                    style: TextThemeFile.textColor12PoppinsRegular(context)
                  ),
                ]
              )),
            ),
            CustomButton(
              margin: const EdgeInsets.only(left: 12,right: 12,bottom: 16,top: 16),
                padding: const EdgeInsets.only(top: 12,bottom: 12),
                title: LocalizationService().getString('okayGotIt', StringConstant.okayGotIt),
                onPress: () {
                  pop(context);
                }, bgColor: green, borderRadius: 6, textStyle: TextThemeFile.white14SemiBoldPoppins(context))
          ],
        ),
      );
    });
  }
}
