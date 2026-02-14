import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_list_tile.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/statement_type_model.dart';
import 'package:fantasy_app/Model/verify_detail_model.dart';
import 'package:fantasy_app/Utils/pdf_download.dart';
import 'package:fantasy_app/bloc_files/statement_detail_bloc/statement_cubit.dart';

class StatementDetails extends StatefulWidget {
  const StatementDetails({super.key});

  @override
  State<StatementDetails> createState() => _StatementDetailsState();
}

class _StatementDetailsState extends State<StatementDetails> {
  String? selectedMonth;
  String? selectedYear;
  List<String> months = [
    'Last 1 Month',
    'Last 3 Month',
    // 'Last 6 Month',
    // 'Last 1 Year',
  ];
  List<String> financialYears = [
    'Financial Year 2024-2025',
    'Financial Year 2023-2024',
    'Financial Year 2022-2023',
  ];
  VerifyDetailModel? verifyDetailModel;
  StatementTypeModel? statementTypeModel;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => StatementCubit(),
      child: Scaffold(
        backgroundColor: bodyBg,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(55),
          child: GradientAppBar(
            title: StringConstant.statementDetails,
          ),
        ),
        body: BlocConsumer<StatementCubit, StatementState>(
          listener: (context, state) async {
            if (state is StatementLoaded) {
              verifyDetailModel = state.data;
              String cleanUrl =
                  verifyDetailModel?.data?.first.path?.split('?').first ?? "";
              // Extract filename from URL
              String fileName = cleanUrl.split('/').last;
              // Decode URL encoding if present
              fileName = Uri.decodeFull(fileName);
              try {
                final filePath = await PDFDownloader.downloadPDF(
                    verifyDetailModel?.data?.first.path ?? "", fileName);
                if (filePath != null) {
                  showTopSnackBar(
                      context, "Invoice downloaded successfully", sucessToast);
                } else {
                  showTopSnackBar(
                      context,
                      "Failed to download Invoice, please try again",
                      errorToast);
                }
              } catch (e) {
                showTopSnackBar(
                    context,
                    "Failed to download Invoice, please try again $e",
                    errorToast);
              }
            }
          },
          builder: (context, state) {
            if (state is StatementInitial) {
              context.read<StatementCubit>().statementType();
            }
            if (state is StatementLoadedList) {
              statementTypeModel = state.data;
            }
            return LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: IntrinsicHeight(
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: state is StatementLoading
                          ? showProgressBar()
                          : Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  StringConstant.getAll,
                                  style: TextThemeFile.black16SemiBold(context),
                                ),
                                Text(StringConstant.shareStatement,
                                    style: TextThemeFile.activeText10Poppins(
                                        context)),
                                sb(20),
                                ExpansionTile(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  collapsedBackgroundColor: white,
                                  collapsedShape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  backgroundColor: white,
                                  leading: SvgPicture.asset(
                                      ImagePathConstant.transaction),
                                  title: Text(
                                      StringConstant.transactionStatement,
                                      style: TextThemeFile.black14MediumPoppins(
                                          context)),
                                  subtitle: Text(StringConstant.downloadRecords,
                                      style: TextThemeFile.activeText10Poppins(
                                          context)),
                                  trailing: SvgPicture.asset(
                                      ImagePathConstant.arrowDown),
                                  children: [
                                    ListView.builder(
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemCount: statementTypeModel?.data
                                              ?.transactionStatement?.length ??
                                          0,
                                      itemBuilder: (context, index) {
                                        final data = statementTypeModel?.data
                                            ?.transactionStatement?[index];
                                        return ListTile(
                                          minTileHeight: 35,
                                          title: Text(data?.name ?? "",
                                              style: TextThemeFile
                                                  .black10PoppinsRegular(
                                                      context)),
                                          trailing: Radio<String>(
                                            value: data?.value ?? "",
                                            activeColor: green,
                                            groupValue: selectedMonth,
                                            onChanged: (value) {
                                              setState(() {
                                                selectedMonth = value;
                                              });
                                            },
                                          ),
                                          tileColor: white,
                                          visualDensity: VisualDensity.compact,
                                          contentPadding:
                                              const EdgeInsets.symmetric(
                                                  horizontal: 16.0),
                                        );
                                      },
                                    ),
                                    CustomButton(
                                      title: "Download".toUpperCase(),
                                      onPress: () {
                                        if (state is! StatementLoading) {
                                          if (selectedMonth != null) {
                                            context
                                                .read<StatementCubit>()
                                                .downloadStatement(
                                                    selectedMonth);
                                          } else {
                                            showTopSnackBar(
                                                context,
                                                "Select Statement month",
                                                errorToast);
                                          }
                                        }
                                      },
                                      padding: const EdgeInsets.all(12.0),
                                      margin: const EdgeInsets.all(15),
                                      bgColor: green,
                                      // height: deviceHeight(context) * .06,
                                      // width: deviceWidth(context) * .4,
                                      borderRadius: 8,
                                      textStyle:
                                          TextThemeFile.white12BoldPoppins(
                                              context),
                                    ),
                                  ],
                                ),
                                sb(10),
                                ExpansionTile(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  collapsedBackgroundColor: white,
                                  collapsedShape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  backgroundColor: white,
                                  leading:
                                      SvgPicture.asset(ImagePathConstant.tds),
                                  title: Text(
                                    StringConstant.tdsStatement,
                                    style: TextThemeFile.black14MediumPoppins(
                                        context),
                                  ),
                                  subtitle: Text(StringConstant.downloadTDS,
                                      style: TextThemeFile.activeText10Poppins(
                                          context)),
                                  trailing: SvgPicture.asset(
                                      ImagePathConstant.arrowDown),
                                  children: [
                                    ...financialYears.map((year) {
                                      return ListTile(
                                        minTileHeight: 35,
                                        title: Text(year,
                                            style: TextThemeFile
                                                .black10PoppinsRegular(
                                                    context)),
                                        trailing: Radio<String>(
                                          value: year,
                                          activeColor: green,
                                          groupValue: selectedYear,
                                          onChanged: (value) {
                                            setState(() {
                                              selectedYear = value;
                                            });
                                          },
                                        ),
                                        tileColor: white,
                                        visualDensity: VisualDensity.compact,
                                        contentPadding:
                                            const EdgeInsets.symmetric(
                                                horizontal: 16.0),
                                      );
                                    }),
                                    CustomButton(
                                      title: "Download".toUpperCase(),
                                      onPress: () {},
                                      padding: const EdgeInsets.all(12.0),
                                      margin: const EdgeInsets.all(15),
                                      bgColor: green,
                                      borderRadius: 8,
                                      textStyle:
                                          TextThemeFile.white12BoldPoppins(
                                              context),
                                    ),
                                  ],
                                ),
                                sb(20),
                                const Spacer(),
                                CustomListTile(
                                  height: deviceHeight(context) * 0.07,
                                  leadingIconPath: ImagePathConstant.tax,
                                  radius: BorderRadius.circular(12),
                                  title: StringConstant.moreAboutTDS,
                                  trailingIconPath:
                                      ImagePathConstant.rightArrow,
                                ),
                              ],
                            ),
                    ),
                  ),
                ),
              );
            });
          },
        ),
      ),
    );
  }
}
