import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/transaction_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/all_repo/payment_repo.dart';
import 'package:fantasy_app/bloc_files/payment_bloc/payments_cubit.dart';
class TransactionWithdrawals extends StatefulWidget {
  const TransactionWithdrawals({super.key});

  @override
  State<TransactionWithdrawals> createState() => _TransactionWithdrawalsState();
}

class _TransactionWithdrawalsState extends State<TransactionWithdrawals> {
  final PaymentRepo paymentRepo=PaymentRepo();

  TransactionModel? transactionModel;

  var scrollController = ScrollController();

  int page=1;

  bool callApi=true;

  bool sucessApplyFilter=false;

  bool failedApplyFilter=false;

  bool sucessFilter=false;

  bool failedFilter=false;

  String formatDate(String isoDateString) {
    if (isoDateString == null || isoDateString.isEmpty) {
      return ''; // Return an empty string or a default value
    }
    try {
      DateTime parsedDate = DateTime.parse(isoDateString);
      DateFormat formatter = DateFormat('dd MMM yyyy');
      return formatter.format(parsedDate);
    } catch (e) {
      return ''; // Handle parsing errors
    }
  }

  String formatTime(String isoDateString) {
    if (isoDateString == null || isoDateString.isEmpty) {
      return ''; // Return an empty string or a default value
    }
    try {
      DateTime parsedDate = DateTime.parse(isoDateString);
      Duration istOffset = const Duration(hours: 5, minutes: 30);
      DateTime istDate = parsedDate.add(istOffset);
      DateFormat timeFormatter = DateFormat('hh:mm a'); // 12-hour format
      return timeFormatter.format(istDate);
    } catch (e) {
      return ''; // Handle parsing errors
    }
  }
  @override
  void initState() {
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context);
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
  create: (context) => PaymentsCubit(paymentRepo),
  child: BlocListener<PaymentsCubit, PaymentsState>(
  listener: (context, state) {
    if(state is PaymentError){
      showTopSnackBar(context, state.error, errorToast);
    }
    if(state is TransactionApi){
      if(page==1){
        context.read<PaymentsCubit>().withdrawTransaction(page);
      } else{
        context.read<PaymentsCubit>().withdrawTransactionGetMore(page);
      }
    }
    if(state is PaymentLoadedData){
      if(transactionModel==null){
        transactionModel = state.data;
      } else {
        if(state.data.data.length>0)  {
          transactionModel?.data?.addAll(state.data.data ?? []);
          callApi=true;
        } else{
          callApi=false;
        }
      }
      scrollController.addListener(() {
        if (scrollController.position.pixels == scrollController.position.maxScrollExtent) {
          if(callApi){
            callApi=false;
            page++;
            context.read<PaymentsCubit>().withdrawTransactionGetMore(page);
          }
        }
      });
    }
  },
  child: BlocBuilder<PaymentsCubit, PaymentsState>(
  builder: (context, state) {
    if(state is PaymentsInitial){
      context.read<PaymentsCubit>().api();
    }
    return (state is PaymentsInitial || state is PaymentLoading)?showProgressBar():transactionModel?.data==null || transactionModel?.data?.length==0
        ? Column(
          children: [
        Expanded(
          child: Column( mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(ImagePathConstant.cashWith,),
              Text(LocalizationService().getString('withTransaction',StringConstant.withTransaction),style:TextThemeFile.activeText12Poppins(context),textAlign: TextAlign.center,),
            ],
          ),
        )],)
        : Column(
      children: [
        Container(color: bodyBg,
          padding: const EdgeInsets.all(10.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text('Short By:',style: TextThemeFile.black12Poppins(context)),
              sbw(15),
              GestureDetector(
                onTap: () {
                  filterSucess();
                },
                child: Row(
                  children: [
                    Text('Success',style:sucessApplyFilter? TextThemeFile.black13Poppins(context) :TextThemeFile.activeText12Poppins(context),),
                    sbw(4),
                    sucessApplyFilter
                        ? sucessFilter
                        ? const Icon(Icons.arrow_upward_outlined,size: 13,color: black,): const Icon(Icons.arrow_downward_outlined,size: 13,color: black,)
                        : Container()
                  ],
                ),
              ),
              /*sbw(8),
              GestureDetector(
                onTap: () {},
                child: Row(
                  children: [
                    Text('In-process',style: TextThemeFile.activeText12Poppins(context),),
                    sbw(4),
                    const Icon(Icons.arrow_upward_outlined,size: 13,color: activeText,)
                  ],
                ),
              ),
              sbw(8),
              GestureDetector(
                onTap: () {},
                child: Row(
                  children: [
                    Text('Failed',style:TextThemeFile.activeText12Poppins(context),),
                    sbw(4),
                    const Icon(Icons.arrow_upward_outlined,size: 13,color: activeText,)
                  ],
                ),
              ),*/
            ],
          ),
        ),

        Expanded(
          child: ListView.builder(
            controller: scrollController,
            shrinkWrap: true,
            physics: const BouncingScrollPhysics(),
            itemCount: transactionModel?.data?.length,
            itemBuilder: (context, index) {
              final transaction =  transactionModel?.data?[index];
              String formattedDate = formatDate(transaction!.createdAt.toString() );
              String formattedTime = formatTime(transaction.createdAt.toString());
              bool isDifferentDate = index == 0 || formatDate(transactionModel?.data?[index - 1].createdAt ??"") != formattedDate;
              String capitalizeFirstLetter(String text) {
                if (text == null || text.isEmpty) {
                  return text; // Return the original text if null or empty
                }
                return text[0].toUpperCase() + text.substring(1);
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (isDifferentDate)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                      child: Text(
                        formattedDate ,
                        style:TextThemeFile.activeText12Poppins(context),
                      ),
                    ),
                  divider(),
                  ListTile(
                    onTap: (){
                                    callNextScreen(
                                        context, AppRoute.withDrawAmountDetails,
                                        argument: {
                                          "screenType":
                                              transaction.statusType == 2
                                                  ? '1'
                                                  : transaction.statusType == 3?'3':'2',
                                          "transactionData":
                                              transactionModel?.data?[index],
                                          'accountDetails':transactionModel?.accountDetails
                                        });
                                  },
                    tileColor: white,
                    leading:  Container(
                      height: 40, width: 40,
                      padding: const EdgeInsets.only(left: 10, right: 10),
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: transaction.statusType == 2? skillScoreMainGradient3.withOpacity(0.1):transaction.statusType==3?transactionFailedGradient.withOpacity(0.1):splashBgColor.withOpacity(0.1)),
                      child: SvgPicture.asset(
                        transaction.statusType == 2? ImagePathConstant.withdrawSucess:transaction.statusType==3?ImagePathConstant.depositTransactionFailed:ImagePathConstant.withdrawInProcess,
                      ),
                    ),
                    title: Text(capitalizeFirstLetter(transaction.statusType == 2
                        ?"Successful":transaction.statusType==3?'Failed':'In Process') ,style:TextThemeFile.black16SemiBoldPoppins(context),),
                    subtitle: IntrinsicHeight(
                      child: Row(
                        children: [
                          Text(formattedTime,style: TextThemeFile.activeText12Poppins(context)),
                          sbw(10),
                          verticalDivider(),
                          sbw(10),
                           Text(transaction.statusType == 2?'Sucess':transaction.statusType==3?'Fail':'Process' ,style: transaction.statusType == 2?TextThemeFile.green12Poppins(context):transaction.statusType==3?TextThemeFile.textRed12Poppins(context):TextThemeFile.splashBgColor12MediumPoppins(context))
                        ],
                      ),
                    ),
                    trailing: Text(
                        "${StringConstant.rupeesTitle}${formatToIndianCurrency(transaction.withdrawAmount??'0') }",
                        style:transaction.statusType == 2?TextThemeFile.lightGreen16SemiBold(context):transaction.statusType==3?TextThemeFile.red16SemiBold(context):TextThemeFile.splashBgColor16SemiBold(context)
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ],
    );
  },
),
),
);
  }

  void filterSucess() {
    Map<String, List<TransactionData>> groupedTransactions = {};

    transactionModel?.data?.forEach((transaction) {
      // Extract the date part (yyyy-MM-dd) from createdAt
      DateTime date = DateTime.parse(transaction.createdAt ?? '0');
      String dateString = DateFormat('yyyy-MM-dd').format(date);

      // Group by date
      if (!groupedTransactions.containsKey(dateString)) {
        groupedTransactions[dateString] = [];
      }
      groupedTransactions[dateString]?.add(transaction);
    });


    // Sort each group by statusType and then by amount
    groupedTransactions.forEach((date, transactionList) {
      // First sort by statusType (e.g., success (1) first, failed (2) later)
      transactionList.sort((a, b) {
        double amountA = double.tryParse(a.withdrawAmount?.toString() ?? '0') ?? 0;
        double amountB = double.tryParse(b.withdrawAmount?.toString() ?? '0') ?? 0;

        if (!sucessFilter) {
          return amountA.compareTo(amountB); // Ascending
        } else {
          return amountB.compareTo(amountA); // Descending
        }
        /*int statusComparison = (a.statusType ?? 0).compareTo(b.statusType ?? 0);
        if (statusComparison == 0) {
          // If statusType is the same, sort by amount
          double amountA = double.tryParse(a.withdrawAmount?.toString() ?? '0') ?? 0;
          double amountB = double.tryParse(b.withdrawAmount?.toString() ?? '0') ?? 0;
          if(!sucessFilter){
            return amountA.compareTo(amountB);
          }else{
            return amountB.compareTo(amountA);
          }

        }
        return statusComparison;*/
      });
    });

    // Convert groupedTransactions to a sorted list by date
    List<TransactionData> sortedTransactionList = [];
    List<String> sortedDates = groupedTransactions.keys.toList();
    sortedDates.sort((a, b) => DateTime.parse(b).compareTo(DateTime.parse(a)));  // Sort by descending date

    // Combine sorted transactions by date
    sortedDates.forEach((date) {
      sortedTransactionList.addAll(groupedTransactions[date]!);
    });

    // Output the sorted list
    transactionModel?.data = sortedTransactionList;

    setState(() {
      sucessApplyFilter=true;
      failedApplyFilter=false;
      sucessFilter = !sucessFilter;
      // Update the UI with the new sorted list
    });
  }
}
