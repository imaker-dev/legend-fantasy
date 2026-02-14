import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mobkit_dashed_border/mobkit_dashed_border.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Model/taxation_model.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/get_payment_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/all_repo/payment_repo.dart';
import 'package:fantasy_app/bloc_files/payment_bloc/payments_cubit.dart';
import 'package:fantasy_app/main.dart';
//ignore: must_be_immutable
class AddCashView extends StatelessWidget {
  String? from;
  dynamic amountContest;
  UpcomingMatchData? upcomingMatchModel;
  AddCashView({super.key,this.from,this.amountContest,this.upcomingMatchModel});

  final TextEditingController amountController = TextEditingController();
  final PaymentRepo paymentRepo= PaymentRepo();
  GetBalanceModel getBalanceModel= GetBalanceModel();
  List<int> quickAmount=[100, 200, 300, 400];
  int? selectedIndex;
  bool isDetailsExpand=false;
  TaxationModel? taxationModel;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
  create: (context) => PaymentsCubit(paymentRepo)..walletBalance(),
  child: BlocListener<PaymentsCubit, PaymentsState>(
  listener: (context, state) {
    if (state is PaymentError) {
      //throws error message
      showTopSnackBar(context, state.error, errorToast);
    }
    if(state is PaymentOnQuickTap) {
      //state management for select quick add money
      amountController.text=state.amount;
      selectedIndex = context.read<PaymentsCubit>().selectedIndex;
      context.read<PaymentsCubit>().paymentAmountOnChange(amountController.text);
    }
    if (state is PaymentSuccess) {
      //get balance api
      context.read<PaymentsCubit>().walletBalance();
      showTopSnackBar(context, 'Payment SuccessFull', sucessToast);
      //navigation for back screen if payment success
      if(from=="contestView"){
        callNextScreenWithEnd(context,
            AppRoute.contestTabViewPage,
            argument: {
              'balance':getBalanceModel.data?.balance.toString(),
              'upcomingMatchModel': upcomingMatchModel,
              'index': 0,
              'isOpenJoinContest':false
            });
      }
      else{
        Navigator.of(context).pop(context.read<PaymentsCubit>().balance);
      }
    }
    if(state is PaymentAmountDetailsExpand){
      isDetailsExpand=state.isDetailsExpand;
    }

  },
  child: BlocBuilder<PaymentsCubit, PaymentsState>(
  builder: (context, state) {
    if (state is PaymentLoadedData) {
      DeveloperModeChecker.checkAndShowDialog(context);
      DeveloperModeChecker.closeDialog(context);
      //get data after payment success
      getBalanceModel = state.data;
      AppPreference.setString(StringConstant.balance, getBalanceModel.data?.balance.toString());
      context.read<PaymentsCubit>().paymentMode();
      amountController.clear();
      if(from=="contestView" || from=="contestDetail"){
       amountController.text= amountContest ??"";
       context.read<PaymentsCubit>().paymentAmountOnChange( amountController.text);
      }else{
        context.read<PaymentsCubit>().paymentAmountOnChange('0');
      }
    }
    if (state is PaymentsInitial) {
      if(from=="contestView"){
        amountController.text= amountContest ??"";
      }
    }
    if(state is PaymentAmountOnChange){
      //amountController.text=state.amount;
      taxationModel=state.taxationModel;
    }
    if(state is PaymentMode) {
      context.read<PaymentsCubit>().paymentModeModel= state.data;
    }
    return WillPopScope(
    onWillPop: () async{
      //navigation for back screen if payment success
      if(from=="contestView"){
        callNextScreenWithEnd(context,
            AppRoute.contestTabViewPage,
            argument: {
              'balance':getBalanceModel.data?.balance.toString(),
              'upcomingMatchModel':
              upcomingMatchModel,
              'index': 0,
              'isOpenJoinContest':false
            });
      }
      else{
        Navigator.of(context).pop(context.read<PaymentsCubit>().balance);
      }
      return false;
    },
    child: Scaffold(
        backgroundColor: bodyBg,
        appBar: PreferredSize(
            preferredSize: const Size.fromHeight(55),
            child: GradientAppBar(
              onTap: (){
                if(from=="contestView"){
                  callNextScreenWithEnd(context,
                      AppRoute.contestTabViewPage,
                      argument: {
                        'balance':getBalanceModel.data?.balance.toString(),
                        'upcomingMatchModel':
                        upcomingMatchModel,
                        'index': 0,
                        'isOpenJoinContest':false
                      });
                }
                else{
                  Navigator.of(context).pop(context.read<PaymentsCubit>().balance);
                }
              },
                title: LocalizationService().getString('addCashTitle',StringConstant.addCashTitle))),
        body:(state is PaymentLoading)
            ? const Center(child: CircularProgressIndicator())
            : LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: IntrinsicHeight(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                          decoration: const BoxDecoration(
                            color: white,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  SvgPicture.asset(
                                    ImagePathConstant.walletIcon,
                                    colorFilter: const ColorFilter.mode(blackBg, BlendMode.srcIn),
                                  ),
                                  sbw(5),
                                  Text( LocalizationService().getString('currentBalance',StringConstant.currentBalance),
                                    style:
                                        TextThemeFile.black14SemiBoldPoppins(context),
                                  )
                                ],
                              ),
                              RichText(
                                  text: TextSpan(children: [
                                TextSpan(
                                    text: StringConstant.rupeesTitle,
                                    style: TextThemeFile.black16SemiBold(context)),
                                TextSpan(
                                    text:formatToIndianCurrency(getBalanceModel.data?.balance ??"0.00"),
                                    style: TextThemeFile.black16SemiBold(context))
                              ]))
                            ],
                          ),
                        ),
                        divider(),
                        Container(
                          margin: const EdgeInsets.fromLTRB(16, 13, 16, 8),
                          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 6),
                          decoration: BoxDecoration(   color:white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: arrowBackground, width: 1),
                          ),
                            child:   TextFormField(
                              onEditingComplete: (){
                                selectedIndex=-1;
                              },
                              onChanged: (val){
                                amountController.text=val;
                                selectedIndex=-1;
                                context.read<PaymentsCubit>().paymentAmountOnChange(val);
                              },
                              onTapOutside: (onOutSideTap){
                                FocusScope.of(context).unfocus();
                              },
                                controller: amountController,
                              keyboardType: TextInputType.number,
                              maxLength: 10,
                              decoration: InputDecoration(
                                counterText: '',
                                contentPadding: EdgeInsets.zero,
                                labelText:LocalizationService().getString('amountToAdd',StringConstant.amountToAdd),
                                labelStyle:  TextThemeFile.activeText12Poppins(context),
                                                  enabledBorder: InputBorder.none,
                                                  border: InputBorder.none,
                                                  focusedBorder: InputBorder.none,
                              ),
                            ),
                        ),

                       Container(
                          margin: const EdgeInsets.fromLTRB(16, 1, 16, 10),
                          padding: const EdgeInsets.fromLTRB(16,10,16,10),
                          width: double.infinity,
                          alignment: Alignment.centerLeft,
                          decoration: BoxDecoration(
                            color: white,
                            border: Border.all(color: borderColor),
                            borderRadius: BorderRadius.circular(8)
                          ),
                          child:   Column(
                            children: [
                              InkWell(
                                onTap: (){
                                  context.read<PaymentsCubit>().paymentDetailsExpanded(!isDetailsExpand);
                                },
                                child: Row(
                                  children: [
                                    Expanded(child: Text('Add to Current Balance',style: TextThemeFile.black13MediumPoppins(context))),
                                    if(amountController.text != "")RichText(text: TextSpan(children:[
                                      TextSpan(
                                        text: StringConstant.rupeesTitle,
                                        style: TextThemeFile.black12w500(context)
                                      ),
                                      TextSpan(
                                        text: amountController.text,
                                        style: TextThemeFile.black12MediumPoppins(context)
                                      ),
                                    ])),
                                    sbw(4),
                                    Icon(isDetailsExpand?Icons.keyboard_arrow_up_sharp:Icons.keyboard_arrow_down_sharp,color: black,)
                                  ],
                                ),
                              ),
                              if(isDetailsExpand)sb(8),
                              AnimatedSize(duration: const Duration(milliseconds: 500),
                                child: isDetailsExpand
                                    ? Container(
                                  decoration: BoxDecoration(
                                    border: Border(top: BorderSide(color: arrowBackground,width: 1))
                                  ),
                                  child:  Column(
                                    children: [
                                      sb(8),
                                      Row(
                                        children: [
                                          Expanded(child: Row(
                                            children: [
                                              Text('Deposit Amount (excl. Govt. Tax)',style: TextThemeFile.black11PoppinsRegular(context),),
                                              sbw(3),
                                              Container(
                                                padding: const EdgeInsets.fromLTRB(5,2.5,5,2.5),
                                                decoration: BoxDecoration(
                                                color: borderColor.withOpacity(0.3),
                                                borderRadius: BorderRadius.circular(3)
                                              ),
                                                child: Text('A',style: TextThemeFile.black11MediumPoppins(context),),
                                              )
                                            ],
                                          )),
                                          if(state is !PaymentOnProcessing)RichText(text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text: StringConstant.rupeesTitle,
                                                style: TextThemeFile.green11(context)
                                              ),
                                              TextSpan(
                                                text: taxationModel?.data?.depositAmount.toString()??'0',
                                                style: TextThemeFile.green11Poppins(context)
                                              ),
                                            ]
                                          ))
                                        ],
                                      ),
                                      sb(12),
                                      Row(
                                        children: [
                                          Expanded(child: Row(
                                            children: [
                                              InkWell(
                                                onTap: (){
                                                  showModalBottomSheet(
                                                                      isDismissible:
                                                                          false,
                                                                      backgroundColor:
                                                                          transparent,
                                                                      isScrollControlled:
                                                                          false,
                                                                      context:
                                                                          context,
                                                                      builder:
                                                                          (builder) {
                                                                        return IntrinsicHeight(
                                                                          child:
                                                                              Container(
                                                                            padding: const EdgeInsets.fromLTRB(
                                                                                16,
                                                                                10,
                                                                                16,
                                                                                10),
                                                                            decoration:
                                                                                const BoxDecoration(color: white, borderRadius: BorderRadius.only(topRight: Radius.circular(12), topLeft: Radius.circular(12))),
                                                                            child:
                                                                                Column(
                                                                              children: [
                                                                                Row(
                                                                                  children: [
                                                                                    InkWell(
                                                                                        onTap: () {
                                                                                          pop(context);
                                                                                        },
                                                                                        child: const Icon(
                                                                                          Icons.close_sharp,
                                                                                          color: black,
                                                                                          size: 28,
                                                                                        )),
                                                                                    Expanded(
                                                                                        child: Text(
                                                                                      'Govt Tax (GST)',
                                                                                      textAlign: TextAlign.center,
                                                                                      style: TextThemeFile.blackBg14SemiBoldPoppins(context),
                                                                                    )),
                                                                                    const Icon(
                                                                                      Icons.close_sharp,
                                                                                      color: transparent,
                                                                                      size: 28,
                                                                                    ),
                                                                                  ],
                                                                                ),
                                                                                sb(25),
                                                                                Row(
                                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                                  children: [
                                                                                    SvgPicture.network(
                                                                                      taxationModel?.gstStatements?.first.icon ?? '',
                                                                                      height: 24,
                                                                                      width: 24,
                                                                                    ),
                                                                                    sbw(14),
                                                                                    Expanded(
                                                                                        child: Text(
                                                                                      taxationModel?.gstStatements?.first.description ?? '',
                                                                                      style: TextThemeFile.black13Poppins(context),
                                                                                    ))
                                                                                  ],
                                                                                ),
                                                                                sb(14),
                                                                                Row(
                                                                                  crossAxisAlignment: CrossAxisAlignment.start,
                                                                                  children: [
                                                                                    SvgPicture.network(
                                                                                      taxationModel?.gstStatements?.last.icon ?? '',
                                                                                      height: 24,
                                                                                      width: 24,
                                                                                    ),
                                                                                    sbw(14),
                                                                                    Expanded(
                                                                                        child: Text(
                                                                                      taxationModel?.gstStatements?.last.description ?? '',
                                                                                      style: TextThemeFile.black13Poppins(context),
                                                                                    ))
                                                                                  ],
                                                                                ),
                                                                                sb(20),
                                                                                CustomButton(
                                                                                  padding: const EdgeInsets.only(top: 12,bottom: 12),
                                                                                    title: LocalizationService().getString('okayGotIt', StringConstant.okayGotIt),
                                                                                    onPress: () {
                                                                                  pop(context);
                                                                                    }, bgColor: green, borderRadius: 6, textStyle: TextThemeFile.white14SemiBoldPoppins(context))
                                                                              ],
                                                                            ),
                                                                          ),
                                                                        );
                                                                      });
                                                                },
                                                child: IntrinsicWidth(
                                                  child: Container(
                                                    padding: const EdgeInsets.only(bottom: 3),
                                                    decoration: const BoxDecoration(
                                                      border: DashedBorder(dashLength: 3,bottom: BorderSide(color: black,width: 1))
                                                    ),
                                                    child: Text('Govt. Tax (${taxationModel?.data?.taxRate.toString()}% GST)',style: TextThemeFile.black11PoppinsRegular(context),),
                                                  ),
                                                ),
                                              )
                                            ],
                                          )),
                                          if(state is !PaymentOnProcessing)RichText(text: TextSpan(
                                              children: [
                                                TextSpan(
                                                    text: StringConstant.rupeesTitle,
                                                    style: TextThemeFile.black11(context)
                                                ),
                                                TextSpan(
                                                    text: taxationModel?.data?.taxAmount.toString()??'0',
                                                    style: TextThemeFile.black11PoppinsRegular(context)
                                                ),
                                              ]
                                          ))
                                        ],
                                      ),
                                      sb(10),
                                      Container(
                                        width: double.infinity,
                                        height: 1,
                                        decoration: BoxDecoration(border: Border(top: BorderSide(color: arrowBackground,width: 1))),),
                                      sb(12),
                                      Row(
                                        children: [
                                          Expanded(child: Text('Total',style: TextThemeFile.black11PoppinsRegular(context),)),
                                          if(state is !PaymentOnProcessing)RichText(text: TextSpan(
                                              children: [
                                                TextSpan(
                                                    text: StringConstant.rupeesTitle,
                                                    style: TextThemeFile.black11(context)
                                                ),
                                                TextSpan(
                                                    text: taxationModel?.data?.amount.toString()??'0',
                                                    style: TextThemeFile.black11PoppinsRegular(context)
                                                ),
                                              ]
                                          ))
                                        ],
                                      ),
                                      sb(4),
                                      Row(
                                        children: [
                                          Expanded(child: Row(
                                            children: [
                                              Image.asset(ImagePathConstant.fillDiscountBonusSvg,color: green,height: 15,width: 15,),
                                              sbw(5),
                                              Text('Discount Point Worth',style: TextThemeFile.black11PoppinsRegular(context),),
                                              sbw(3),
                                              Container(
                                                padding: const EdgeInsets.fromLTRB(5,2.5,5,2.5),
                                                decoration: BoxDecoration(
                                                    color: borderColor.withOpacity(0.3),
                                                    borderRadius: BorderRadius.circular(3)
                                                ),
                                                child: Text('B',style: TextThemeFile.black11MediumPoppins(context),),
                                              )
                                            ],
                                          )),
                                          if(state is !PaymentOnProcessing)RichText(text: TextSpan(
                                              children: [
                                                TextSpan(
                                                    text: StringConstant.rupeesTitle,
                                                    style: TextThemeFile.green11(context)
                                                ),
                                                TextSpan(
                                                    text: taxationModel?.data?.discountCredit.toString()??'0',
                                                    style: TextThemeFile.green11Poppins(context)
                                                ),
                                              ]
                                          ))
                                        ],
                                      ),
                                      sb(8),
                                      Container(
                                        width: double.infinity,
                                        height: 1,
                                        decoration: BoxDecoration(border: Border(top: BorderSide(color: arrowBackground,width: 1))),),
                                      sb(8),
                                      Row(
                                        children: [
                                          Expanded(child: Row(
                                            children: [
                                              Text('Add to Current Balance',style: TextThemeFile.black11MediumPoppins(context)),
                                              sbw(5),
                                              Container(
                                                padding: const EdgeInsets.fromLTRB(5,2.5,5,2.5),
                                                decoration: BoxDecoration(
                                                    color: borderColor.withOpacity(0.3),
                                                    borderRadius: BorderRadius.circular(3)
                                                ),
                                                child: Text('A',style: TextThemeFile.black11MediumPoppins(context),),
                                              ),
                                              sbw(2),
                                              const Icon(Icons.add,color: black,size: 15,),
                                              sbw(2),
                                              Container(
                                                padding: const EdgeInsets.fromLTRB(5,2.5,5,2.5),
                                                decoration: BoxDecoration(
                                                    color: borderColor.withOpacity(0.3),
                                                    borderRadius: BorderRadius.circular(3)
                                                ),
                                                child: Text('B',style: TextThemeFile.black11MediumPoppins(context),),
                                              )
                                            ],
                                          )),
                                          if(state is !PaymentOnProcessing)RichText(text: TextSpan(children:[
                                            TextSpan(
                                                text: StringConstant.rupeesTitle,
                                                style: TextThemeFile.green11Medium(context)
                                            ),
                                            TextSpan(
                                                text: taxationModel?.data?.balanceWillCredited.toString()??'0',
                                                style: TextThemeFile.green11MediumPoppins(context)
                                            ),
                                          ])),

                                        ],
                                      ),
                                    ],
                                  ),
                                )
                                    : Container(),)
                            ],
                          ),
                        ),

                        Container(
                          margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                          child: Row(
                            children: [
                              Text(  LocalizationService().getString('quickAdd',StringConstant.quickAdd),
                                style: TextThemeFile.activeText11Poppins(context),
                              ),
                              Expanded(
                                child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    children: List.generate(quickAmount.length, (index) {
                                      return GestureDetector(
                                        onTap: () {
                                          //quick amount add function
                                          context.read<PaymentsCubit>().onQuickTap(amountController.text, quickAmount[index],index);

                                        },
                                        child: Container(
                                          padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
                                          margin: const EdgeInsets.only(left: 16),
                                          decoration: BoxDecoration(
                                            color: selectedIndex == index ? sucessToast : white,
                                            border: Border.all(color: arrowBackground, width: 1),
                                            borderRadius: BorderRadius.circular(20),
                                          ),
                                          child: RichText(
                                            text: TextSpan(
                                              style:selectedIndex == index ? TextThemeFile.white13BoldPoppins(context):TextThemeFile.black10Bold(context),
                                              children: [
                                                const TextSpan(text: '+'),
                                                TextSpan(text: StringConstant.rupeesTitle),
                                                const TextSpan(text: ' '),
                                                TextSpan(text: '${quickAmount[index]}'),
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    }),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Container(
                        //   margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                        //   child: Row(
                        //     children: [
                        //       SvgPicture.asset(
                        //         ImagePathConstant.offerIconImage,
                        //         fit: BoxFit.contain,
                        //       ),
                        //       sbw(5),
                        //       Text(
                        //         '${LocalizationService().getString('paymentOffer',StringConstant.paymentOffer).toUpperCase()} (8)',
                        //         style: TextThemeFile.black14SemiBoldPoppins(context),
                        //       ),
                        //       Expanded(
                        //           child: InkWell(
                        //             overlayColor: WidgetStateColor.transparent,
                        //             onTap: (){
                        //               callNextScreenThen(context, AppRoute.paymentOffer,(then){});
                        //             },
                        //         child: Row(
                        //           mainAxisAlignment: MainAxisAlignment.end,
                        //           children: [
                        //             Container(
                        //               alignment: Alignment.centerRight,
                        //               child: Text( LocalizationService().getString('viewAll',StringConstant.viewAll),
                        //                 style: TextThemeFile.black12Poppins(context),
                        //               ),
                        //             ),
                        //             Icon(
                        //               Icons.arrow_forward_ios_outlined,
                        //               size: getIconSize(12, context),
                        //               color: blackBg,
                        //             )
                        //           ],
                        //         ),
                        //       )),
                        //     ],
                        //   ),
                        // ),
                        //payment offers list 
                        // Container(
                        //   margin: const EdgeInsets.only(right: 16),
                        //   alignment: Alignment.centerLeft,
                        //   child: SingleChildScrollView(
                        //     scrollDirection: Axis.horizontal,
                        //     child: Row(
                        //       children: [
                        //         CustomPaymentOfferCard(
                        //           paymentTitle: 'CRED UPI',
                        //           paymentDescription: 'Flat ₹10 Cashback',
                        //           paymentUrl: ImagePathConstant.credPayImage,
                        //           onTap: () {},
                        //         ),
                        //         CustomPaymentOfferCard(
                        //           paymentTitle: 'AMAZON PAY',
                        //           paymentDescription: 'Flat ₹10 Cashback',
                        //           paymentUrl: ImagePathConstant.amazonPayImage,
                        //           onTap: () {
                        //           },
                        //         ),
                        //         CustomPaymentOfferCard(
                        //           paymentTitle: 'AMAZON PAY',
                        //           paymentDescription: 'Flat ₹10 Cashback',
                        //           paymentUrl: ImagePathConstant.amazonPayImage,
                        //           onTap: () {
                        //           },
                        //         ),
                        //       ],
                        //     ),
                        //   ),
                        // ),
                        sb(10),
                    if(betaVersion != '')...[
                      Container(
                        color: lightRed.withOpacity(.6),
                        padding: const EdgeInsets.all(16.0),
                        child: Text("*Note: $betaVersion",style: TextThemeFile.red13MediumPoppins(context),),
                      ),
                    ],
                        if(betaTransaction != '')...[
                          Container(
                            color: lightRed.withOpacity(.6),
                            margin: const EdgeInsets.only(top: 20),
                            padding: const EdgeInsets.all(16.0),
                            child: Text("*Note: $betaTransaction",style: TextThemeFile.red13MediumPoppins(context),),
                          ),
                        ],
                        const Spacer(),
                        CustomButton(title: '',
                          titleWidget: RichText(
                                        text: TextSpan(children: [
                                      TextSpan(
                                          text: aadharVerifyStatus
                                              ? LocalizationService().getString(
                                                  'addCashTitle',
                                                  StringConstant.addCashTitle
                                                      .toUpperCase()) : 'Proceed To Verify',
                                          style: TextThemeFile.white14BoldKunnari(context)),
                                     if(aadharVerifyStatus)...[
                                       TextSpan(
                                           text: amountController.text == "" ? ""
                                               : StringConstant.rupeesTitle,
                                           style: TextThemeFile.white14Bold(context)),
                                       TextSpan(text: amountController.text,
                                           style: TextThemeFile.white14BoldKunnari(context)),
                                     ]
                                    ])),
                          onPress: () async {
                            bool? aadhaarStatus = await AppPreference.getBool(StringConstant.aadharVerifyStatus);
                          if(aadhaarStatus==true){
                            if(amountController.text !="" && double.parse(amountController.text) <= StringConstant.maxWalletAddAmount){
                              context.read<PaymentsCubit>().fetchDataPayment(amountController.text,context);
                            }else if(double.parse(amountController.text) > StringConstant.maxWalletAddAmount){
                              showTopSnackBar(context,LocalizationService().getString('errorMaxLimitAddCash', StringConstant.errorMaxLimitAddCash) , errorToast);
                            } else{
                              showTopSnackBar(context,LocalizationService().getString('enterAmount',StringConstant.enterAmount) , errorToast);
                            }
                          }else {
                            callNextScreenThen(context, AppRoute.verifyDetails,(then){
                              context.read<PaymentsCubit>().walletBalance();
                            });
                          }
                          },
                          padding: EdgeInsets.zero,
                          margin: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
                          bgColor: green, height: getHeight(45, context),
                          width: deviceWidth(context), borderRadius: 68,
                          textStyle: TextThemeFile.white12w600Poppins(context),
                        )
                      ],
                    ),
                  ),
                ),
              );
            }),
      ),
  );
  },
),
),
);
  }
}
