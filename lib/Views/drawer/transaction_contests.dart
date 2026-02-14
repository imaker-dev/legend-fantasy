import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/contest_transaction_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/all_repo/payment_repo.dart';
import 'package:fantasy_app/bloc_files/payment_bloc/payments_cubit.dart';

class TransactionContests extends StatefulWidget {
  const TransactionContests({super.key});

  @override
  State<TransactionContests> createState() => _TransactionContestsState();
}

class _TransactionContestsState extends State<TransactionContests> {
  final PaymentRepo paymentRepo = PaymentRepo();
  ContestTransactionModel? contestTransactionModel;
  var scrollController = ScrollController();
  int page = 1;
  bool callApi = true;
  //format date
  String formatDate(String isoDateString) {
    if (isoDateString.isEmpty) {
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
   //format time
  String formatTime(String isoDateString) {
    if (isoDateString.isEmpty) {
      return ''; // Return an empty string or a default value
    }
    try {
      DateTime parsedDate = DateTime.parse(isoDateString);
      // Manually apply IST (UTC+5:30) offset
      Duration istOffset = const Duration(hours: 5, minutes: 30);
      DateTime istDate = parsedDate.add(istOffset);
      DateFormat timeFormatter = DateFormat('hh:mm a'); // 12-hour format
      return timeFormatter.format(istDate);
    } catch (e) {
      return ''; // Handle parsing errors
    }
  }

  bool dataFetched = false;
  bool entryApplyFilter=false;
  bool refundApplyFilter=false;
  bool winningApplyFilter=false;
  bool entryFilter=false;
  bool refundFilter=false;
  bool winningFilter=false;
  bool isEntryFees=false;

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
    if (state is TransactionApi && !dataFetched) {
      if (page == 1) {
        //api calling contest transaction
        context.read<PaymentsCubit>().contestTransaction(page);
      } else {
        //api calling contest transaction get more
        context.read<PaymentsCubit>().contestTransactionGetMore(page);
      }
      dataFetched = true;
    }
    if (state is PaymentLoaded) {
      if (contestTransactionModel == null) {
        contestTransactionModel = state.data;
      } else {
        if(state.data.data.length>0)  {
          contestTransactionModel?.data?.addAll(state.data.data ?? []);
          callApi=true;
        } else{
          callApi=false;
        }
      }
      //scroll controller for pagination
      scrollController.addListener(() {
        if (scrollController.position.pixels ==
            scrollController.position.maxScrollExtent) {
          if (callApi) {
            callApi = false;
            page++;
            context.read<PaymentsCubit>().contestTransactionGetMore(page);
          }
        }
      });

    }
    if (state is PaymentError) {
      //throws error message
      showTopSnackBar(context,StringConstant.internalServerError, errorToast);
    }
  },
  child: BlocBuilder<PaymentsCubit, PaymentsState>(
  builder: (context, state) {
    if (state is PaymentsInitial && !dataFetched) {
      //initial TransactionApi  state calling
      context.read<PaymentsCubit>().api();
    }
    return (state is PaymentLoading)
        ? CustomLoaderSkeleton(
        widget: Container(
          height: 130,
          padding: const EdgeInsets.fromLTRB(0, 8, 0, 14),
          margin: const EdgeInsets.only(bottom: 16),
          decoration: BoxDecoration(
              color: devinderColor.withOpacity(.2),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: arrowBackground, width: 1)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(width: 200, color: devinderColor, height: 20,),
              sb(10),
              Container(width: 80, color: devinderColor, height: 20,),
              sb(10),
              Container(
                color: devinderColor.withOpacity(.2),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(width: 30, color: devinderColor, height: 30),
                    sbw(10),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [
                          Container(width: 80, color: devinderColor, height: 20,),
                          sb(5),
                          Container(width: 80, color: devinderColor, height: 20,),
                        ],
                      ),
                    ),
                    Container(width: 40, color: devinderColor, height: 20,),
                  ],
                ),
              ),
            ],
          ),
        ),
        listLength: 5)
        : contestTransactionModel?.data == null ||
        contestTransactionModel?.data?.length == 0
        ?   Column(mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(ImagePathConstant.cashWith,),
            Text(LocalizationService().getString('withTransaction',StringConstant.withTransaction),style:TextThemeFile.activeText12Poppins(context),textAlign: TextAlign.center,),
          ],
        )
        : Column(
      children: [
        Container(color: bodyBg,
       width: deviceWidth(context),
       margin: EdgeInsets.zero,
         padding: const EdgeInsets.all(10.0),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text('Short By:',
                  style: TextThemeFile.black12Poppins(context),
                ),
                sbw(10),
                GestureDetector(
                  onTap: () {
                    filterEntry();
                  },
                  child: Row(
                    children: [
                      Text(
                        'Entry Paid',
                        style: entryApplyFilter? TextThemeFile.black13Poppins(context) : TextThemeFile.activeText12Poppins(context),
                      ),
                      sbw(2),
                      entryApplyFilter?entryFilter?const Icon(
                        Icons.arrow_upward_outlined,
                        size: 13, color: black,
                      ):const Icon(
                        Icons.arrow_downward_outlined,
                        size: 13, color: black,
                      ):Container()
                    ],
                  ),
                ),
                sbw(10),
                GestureDetector(
                  onTap: () {
                    filterRefund();
                  },
                  child: Row(
                    children: [
                      Text(
                        'Entry Refund',
                        style:refundApplyFilter? TextThemeFile.black13Poppins(context) : TextThemeFile.activeText12Poppins(context),
                      ),
                      sbw(2),
                      refundApplyFilter
                          ? refundFilter?const Icon(
                        Icons.arrow_upward_outlined,
                        size: 13,
                        color: black,
                      ):const Icon(
                        Icons.arrow_downward_outlined,
                        size: 13,
                        color: black,
                      ):Container()
                    ],
                  ),
                ),
                sbw(10),
                GestureDetector(
                  onTap: () {
                    filterWinning();
                  },
                  child: Row(
                    children: [
                      Text(
                       StringConstant.winnings,
                        style:winningApplyFilter? TextThemeFile.black13Poppins(context) : TextThemeFile.activeText12Poppins(context),
                      ),
                      sbw(2),
                      winningApplyFilter?winningFilter?const Icon(
                        Icons.arrow_upward_outlined,
                        size: 13,
                        color: black,
                      ):const Icon(
                        Icons.arrow_downward_outlined,
                        size: 13,
                        color: black,
                      ):Container()
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            controller:scrollController ,
            child: ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: contestTransactionModel?.data?.length,
              itemBuilder: (context, index) {
                final transaction =  contestTransactionModel?.data?[index];
                String formattedDate = formatDate(transaction!.createdAt.toString() );
                String formattedTime = formatTime(transaction.createdAt.toString());
                bool isDifferentDate = index == 0 ||
                    formatDate(contestTransactionModel?.data?[index - 1].createdAt ??"") != formattedDate;

                if(transaction.winningAmount<0) {
                 isEntryFees=true;
                } else{
                  isEntryFees=false;
                }
                return transaction.transactionType==0?Container(): Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (isDifferentDate)
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            vertical: 8.0, horizontal: 16.0),
                        child: Text(
                          formattedDate,
                          style: TextThemeFile.activeText12Poppins(context),
                        ),
                      ),
                    divider(),
                    GestureDetector(
                      onTap:(){
                        if(transaction.transactionType==1){
                          callNextScreen(context, AppRoute.entryPaid,argument: {'screenType':'1','data':contestTransactionModel?.data?[index]});
                        }else if(transaction.transactionType==2){
                          callNextScreen(context, AppRoute.entryPaid,argument: {'screenType':'2','data':contestTransactionModel?.data?[index]});
                        }else if(transaction.transactionType==4){
                          callNextScreen(context, AppRoute.entryPaid,argument: {'screenType':'3','data':contestTransactionModel?.data?[index]});
                        }
                      },
                      child: ListTile(
                        tileColor: white,
                        leading: CircleAvatar(
                          backgroundColor: fieldBoxBg,
                          child: transaction.transactionType==1
                              ? SvgPicture.asset(ImagePathConstant.contestEntry,
                                ) : SvgPicture.asset(ImagePathConstant.winnings,
                              colorFilter: const ColorFilter.mode(green, BlendMode.srcIn)),
                        ),
                        title: Text(transaction.transactionType==1 ?"Entry Paid":transaction.transactionType==2 ?"Winnings":transaction.transactionType==4?'Refund':'' ,
                            style: transaction.transactionType==1
                                ? TextThemeFile.black16SemiBold(context)
                                : TextThemeFile.lightGreen16SemiBold(context)),
                        subtitle: IntrinsicHeight(
                          child: Row(
                            children: [
                              Text(formattedTime,
                                  style: TextThemeFile.activeText12Poppins(context)),
                              sbw(5),
                              verticalDivider(),
                              sbw(5),
                              Text("${transaction.matchDetails?.team1?.teamSName} Vs ${transaction.matchDetails?.team2?.teamSName}",
                                  style: TextThemeFile.activeText12Poppins(context)),
                            ],
                          ),
                        ),
                        trailing: Text(transaction.transactionType==1
                            ? "-${StringConstant.rupeesTitle.trim()+transaction.entryfee.abs().toString()}"
                            : transaction.transactionType==2
                            ? "+${StringConstant.rupeesTitle.trim()+formatToIndianCurrency(transaction.winningAmount.toString())}"
                            : transaction.transactionType==4
                            ? "+${StringConstant.rupeesTitle.trim()+formatToIndianCurrency(transaction.refund.toString())}":'',
                            style:transaction.transactionType==1
                                ? TextThemeFile.black16SemiBold(context)
                                : TextThemeFile.lightGreen16SemiBold(context)),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ],
    );
  },
),
),
);
  }
  void filterEntry() {
    Map<String, List<DataTransactionDeposit>> groupedTransactions = {};
    contestTransactionModel?.data?.forEach((transaction) {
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
        int statusComparison = (a.transactionType ?? 0).compareTo(b.transactionType ?? 0);
        if (statusComparison == 0) {
          // If statusType is the same, sort by amount
          double amountA = double.tryParse(a.entryfee?.toString() ?? '0') ?? 0;
          double amountB = double.tryParse(b.entryfee?.toString() ?? '0') ?? 0;
          if(!entryFilter){
            return amountB.compareTo(amountA);
          }else{
            return amountA.compareTo(amountB);
          }

        }
        return statusComparison;
      });
    });
    // Convert groupedTransactions to a sorted list by date
    List<DataTransactionDeposit> sortedTransactionList = [];
    List<String> sortedDates = groupedTransactions.keys.toList();
    sortedDates.sort((a, b) => DateTime.parse(b).compareTo(DateTime.parse(a)));  // Sort by descending date
    // Combine sorted transactions by date
    for (var date in sortedDates) {
      sortedTransactionList.addAll(groupedTransactions[date]!);
    }
    // Output the sorted list
    contestTransactionModel?.data = sortedTransactionList;
    setState(() {
      refundApplyFilter=false;
      winningApplyFilter=false;
      entryApplyFilter=true;
      entryFilter = !entryFilter;
      // Update the UI with the new sorted list
    });
  }
  void filterWinning() {
    Map<String, List<DataTransactionDeposit>> groupedTransactions = {};
    contestTransactionModel?.data?.forEach((transaction) {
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
        int statusComparison = (b.transactionType ?? 0).compareTo(a.transactionType ?? 0);
        if (statusComparison == 0) {
          // If statusType is the same, sort by amount
          double amountA = double.tryParse(a.winningAmount?.toString() ?? '0') ?? 0;
          double amountB = double.tryParse(b.winningAmount?.toString() ?? '0') ?? 0;
          if(!winningFilter){
            return amountA.compareTo(amountB);
          }else{
            return amountB.compareTo(amountA);
          }
        }
        return statusComparison;
      });
    });
    // Convert groupedTransactions to a sorted list by date
    List<DataTransactionDeposit> sortedTransactionList = [];
    List<String> sortedDates = groupedTransactions.keys.toList();
    sortedDates.sort((a, b) => DateTime.parse(b).compareTo(DateTime.parse(a)));  // Sort by descending date
    // Combine sorted transactions by date
    for (var date in sortedDates) {
      sortedTransactionList.addAll(groupedTransactions[date]!);
    }
    // Output the sorted list
    contestTransactionModel?.data = sortedTransactionList;
    setState(() {
      refundApplyFilter=false;
      entryApplyFilter=false;
      winningApplyFilter=true;
      winningFilter = !winningFilter;
      // Update the UI with the new sorted list
    });
  }
  void filterRefund() {
    Map<String, List<DataTransactionDeposit>> groupedTransactions = {};
    contestTransactionModel?.data?.forEach((transaction) {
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
        int statusComparison = (b.transactionType ?? 0).compareTo(a.transactionType ?? 0);
        if (statusComparison == 0) {
          // If statusType is the same, sort by amount
          double amountA = double.tryParse(a.refund?.toString() ?? '0') ?? 0;
          double amountB = double.tryParse(b.refund?.toString() ?? '0') ?? 0;
          if(!refundFilter){
            return amountA.compareTo(amountB);
          }else{
            return amountB.compareTo(amountA);
          }
        }
        return statusComparison;
      });
    });
    // Convert groupedTransactions to a sorted list by date
    List<DataTransactionDeposit> sortedTransactionList = [];
    List<String> sortedDates = groupedTransactions.keys.toList();
    sortedDates.sort((a, b) => DateTime.parse(b).compareTo(DateTime.parse(a)));  // Sort by descending date
    // Combine sorted transactions by date
    for (var date in sortedDates) {
      sortedTransactionList.addAll(groupedTransactions[date]!);
    }
    // Output the sorted list
    contestTransactionModel?.data = sortedTransactionList;
    setState(() {
      winningApplyFilter=false;
      entryApplyFilter=false;
      refundApplyFilter=true;
      refundFilter = !refundFilter;
      // Update the UI with the new sorted list
    });
  }
}