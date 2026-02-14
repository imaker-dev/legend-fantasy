import 'dart:core';

import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_contest_filter_card.dart';
import 'package:fantasy_app/Custom/height_box.dart';

class FilterBottomSheet extends StatefulWidget {
  final Function(List<String> entry, List<String> spot, List<String> price,
      List<String> contest) applyClick;
  final List<String> entry;
  final List<String> spot;
  final List<String> price;
  final List<String> contest;
  final VoidCallback clearTap;

  const FilterBottomSheet(
      {super.key,
      required this.applyClick,
      required this.entry,
      required this.spot,
      required this.price,
      required this.contest, required this.clearTap});

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  bool filterSelected = false;
  List<String> entry = [];
  List<String> spot = [];
  List<String> price = [];
  List<String> contest = [];

  @override
  void initState() {
    super.initState();
    entry = widget.entry;
    spot = widget.spot;
    price = widget.price;
    contest = widget.contest;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: deviceWidth(context),
      //height: deviceHeight(context) * 0.97,
      decoration: BoxDecoration(color: arrowBackground),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            margin: const EdgeInsets.only(bottom: 24),
            decoration: const BoxDecoration(color: white),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () {
                    pop(context);
                  },
                  child: Container(
                      alignment: Alignment.center,
                      height: 35,
                      width: 35,
                      decoration: BoxDecoration(
                          color: fieldBoxBg,
                          borderRadius: BorderRadius.circular(30)),
                      child: const Icon(
                        Icons.clear,
                        color: blackBg,
                      )),
                ),
                Text(LocalizationService().getString('filter',StringConstant.filter)
                  ,
                  style: TextThemeFile.black20Bold(context),
                ),
                InkWell(
                  onTap: () {
                    spot.clear();
                    entry.clear();
                    price.clear();
                    contest.clear();
                    widget.clearTap();
                    setState(() {
                      pop(context);
                    });
                  },
                  child: Text(LocalizationService().getString('clear',StringConstant.clear),
                      style: (spot.isNotEmpty ||
                              entry.isNotEmpty ||
                              price.isNotEmpty ||
                              contest.isNotEmpty)
                          ? TextThemeFile.black16BoldPoppins(context)
                          : TextThemeFile.activeText15Poppins(context)),
                ),
              ],
            ),
          ),
          Expanded(
              child: SingleChildScrollView(
            child: Column(
              children: [
                CustomContestFilterCard(
                  fontSize: 12,
                  cardBorderRadius: 15,
                  fontWeight: FontWeight.w500,
                  title: LocalizationService().getString('entry',StringConstant.entry) ,
                  itemWidget: Column(
                    children: [
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              if (entry.contains('1-50')) {
                                entry.remove('1-50');
                              } else {
                                entry.add('1-50');
                              }
                              setState(() {});
                            },
                            child: Container(
                              margin: const EdgeInsets.only(
                                top: 10,
                                right: 8,
                              ),
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                              decoration: BoxDecoration(
                                  color: entry
                                          .contains('1-50')
                                      ? activeText.withOpacity(0.3)
                                      : transparent,
                                  borderRadius: BorderRadius.circular(45),
                                  border: Border.all(
                                      color: entry.contains(
                                              '1-50')
                                          ? activeText
                                          : myMatchCardBg)),
                              child: Text(StringConstant.entryFilter1),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              if (entry.contains('51-100')) {
                                entry.remove('51-100');
                              } else {
                                entry.add('51-100');
                              }
                              setState(() {});
                            },
                            child: Container(
                              margin: const EdgeInsets.only(
                                top: 10,
                              ),
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                              decoration: BoxDecoration(
                                  color: entry
                                          .contains('51-100')
                                      ? activeText.withOpacity(0.3)
                                      : transparent,
                                  borderRadius: BorderRadius.circular(45),
                                  border: Border.all(
                                      color: entry.contains(
                                          '51-100')
                                          ? activeText
                                          : myMatchCardBg)),
                              child: Text(StringConstant.entryFilter2),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              if (entry.contains('101-1000')) {
                                entry.remove('101-1000');
                              } else {
                                entry.add('101-1000');
                              }
                              setState(() {});
                            },
                            child: Container(
                              margin: const EdgeInsets.only(
                                  top: 10, right: 8, bottom: 10),
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                              decoration: BoxDecoration(
                                  color: entry
                                          .contains('101-1000')
                                      ? activeText.withOpacity(0.3)
                                      : transparent,
                                  borderRadius: BorderRadius.circular(45),
                                  border: Border.all(
                                      color: entry.contains(
                                          '101-1000')
                                          ? activeText
                                          : myMatchCardBg)),
                              child: Text(StringConstant.entryFilter3),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              if (entry.contains('1001-max')) {
                                entry.remove('1001-max');
                              } else {
                                entry.add('1001-max');
                              }
                              setState(() {});
                            },
                            child: Container(
                              margin:
                                  const EdgeInsets.only(top: 10, bottom: 10),
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                              decoration: BoxDecoration(
                                  color: entry
                                          .contains('1001-max')
                                      ? activeText.withOpacity(0.3)
                                      : transparent,
                                  borderRadius: BorderRadius.circular(45),
                                  border: Border.all(
                                      color: entry.contains(
                                          '1001-max')
                                          ? activeText
                                          : myMatchCardBg)),
                              child: Text(StringConstant.entryFilter4),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                  cardBgColor: white,
                  margin:
                      const EdgeInsets.only(left: 17, right: 17, bottom: 16),
                ),
                CustomContestFilterCard(
                  fontSize: 12,
                  cardBorderRadius: 15,
                  fontWeight: FontWeight.w500,
                  title: LocalizationService().getString('spots',StringConstant.spots),
                  itemWidget: Column(
                    children: [
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              if (spot.contains('2')) {
                                spot.remove('2');
                              } else {
                                spot.add('2');
                              }
                              setState(() {});
                            },
                            child: Container(
                              margin: const EdgeInsets.only(
                                top: 10,
                                right: 8,
                              ),
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                              decoration: BoxDecoration(
                                  color:
                                      spot.contains('2')
                                          ? activeText.withOpacity(0.3)
                                          : transparent,
                                  borderRadius: BorderRadius.circular(45),
                                  border: Border.all(
                                      color: spot.contains(
                                          '2')
                                          ? activeText
                                          : myMatchCardBg)),
                              child: Text(StringConstant.spotFilter1),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              if (spot.contains('3-10')) {
                                spot.remove('3-10');
                              } else {
                                spot.add('3-10');
                              }
                              setState(() {});
                            },
                            child: Container(
                              margin: const EdgeInsets.only(top: 10, right: 8),
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                              decoration: BoxDecoration(
                                  color:
                                      spot.contains('3-10')
                                          ? activeText.withOpacity(0.3)
                                          : transparent,
                                  borderRadius: BorderRadius.circular(45),
                                  border: Border.all(
                                      color: spot.contains(
                                          '3-10')
                                          ? activeText
                                          : myMatchCardBg)),
                              child: Text(StringConstant.spotFilter2),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              if (spot.contains('11-100')) {
                                spot.remove('11-100');
                              } else {
                                spot.add('11-100');
                              }
                              setState(() {});
                            },
                            child: Container(
                              margin: const EdgeInsets.only(
                                top: 10,
                              ),
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                              decoration: BoxDecoration(
                                  color:
                                      spot.contains('11-100')
                                          ? activeText.withOpacity(0.3)
                                          : transparent,
                                  borderRadius: BorderRadius.circular(45),
                                  border: Border.all(
                                      color: spot.contains(
                                          '11-100')
                                          ? activeText
                                          : myMatchCardBg)),
                              child: Text(StringConstant.spotFilter3),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              if (spot.contains('101-1000')) {
                                spot.remove('101-1000');
                              } else {
                                spot.add('101-1000');
                              }
                              setState(() {});
                            },
                            child: Container(
                              margin: const EdgeInsets.only(
                                  top: 10, right: 8, bottom: 10),
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                              decoration: BoxDecoration(
                                  color:
                                      spot.contains('101-1000')
                                          ? activeText.withOpacity(0.3)
                                          : transparent,
                                  borderRadius: BorderRadius.circular(45),
                                  border: Border.all(
                                      color: spot.contains(
                                          '101-1000')
                                          ? activeText
                                          : myMatchCardBg)),
                              child: Text(StringConstant.spotFilter4),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              if (spot.contains('1,001-max')) {
                                spot.remove('1,001-max');
                              } else {
                                spot.add('1,001-max');
                              }
                              setState(() {});
                            },
                            child: Container(
                              margin:
                                  const EdgeInsets.only(top: 10, bottom: 10),
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                              decoration: BoxDecoration(
                                  color:
                                      spot.contains('1,001-max')
                                          ? activeText.withOpacity(0.3)
                                          : transparent,
                                  borderRadius: BorderRadius.circular(45),
                                  border: Border.all(
                                      color: spot.contains(
                                          '1,001-max')
                                          ? activeText
                                          : myMatchCardBg)),
                              child: Text(StringConstant.spotFilter5),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                  cardBgColor: white,
                  margin:
                      const EdgeInsets.only(left: 17, right: 17, bottom: 16),
                ),
                CustomContestFilterCard(
                  fontSize: 12,
                  cardBorderRadius: 15,
                  fontWeight: FontWeight.w500,
                  title:LocalizationService().getString('pricePoolSmall',StringConstant.pricePoolSmall),
                  itemWidget: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              if (price
                                  .contains('1-10000')) {
                                price.remove('1-10000');
                              } else {
                                price.add('1-10000');
                              }
                              setState(() {});
                            },
                            child: Container(
                              margin: const EdgeInsets.only(
                                top: 10,
                                right: 8,
                              ),
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                              decoration: BoxDecoration(
                                  color: price.contains(
                                      '1-10000')
                                      ? activeText.withOpacity(0.3)
                                      : transparent,
                                  borderRadius: BorderRadius.circular(45),
                                  border: Border.all(
                                      color: price.contains(
                                          '1-10000')
                                          ? activeText
                                          : myMatchCardBg)),
                              child: Text(StringConstant.pricePoolFilter1),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              if (price
                                  .contains('10000-100000')) {
                                price.remove('10000-100000');
                              } else {
                                price.add('10000-100000');
                              }
                              setState(() {});
                            },
                            child: Container(
                              margin: const EdgeInsets.only(top: 10, right: 8),
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                              decoration: BoxDecoration(
                                  color: price.contains(
                                      '10000-100000')
                                      ? activeText.withOpacity(0.3)
                                      : transparent,
                                  borderRadius: BorderRadius.circular(45),
                                  border: Border.all(
                                      color: price.contains(
                                          '10000-100000')
                                          ? activeText
                                          : myMatchCardBg)),
                              child: Text(StringConstant.pricePoolFilter2),
                            ),
                          ),
                        ],
                      ),
                      InkWell(
                        onTap: () {
                          if (price.contains('100000-1000000')) {
                            price.remove('100000-1000000');
                          } else {
                            price.add('100000-1000000');
                          }
                          setState(() {});
                        },
                        child: Container(
                          margin: const EdgeInsets.only(
                            top: 10,
                            right: 8,
                          ),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              color: price
                                      .contains('100000-1000000')
                                  ? activeText.withOpacity(0.3)
                                  : transparent,
                              borderRadius: BorderRadius.circular(45),
                              border: Border.all(
                                  color: price.contains(
                                      '100000-1000000')
                                      ? activeText
                                      : myMatchCardBg)),
                          child: Text(StringConstant.pricePoolFilter3),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          if (price.contains('1000000-2500000')) {
                            price.remove('1000000-2500000');
                          } else {
                            price.add('1000000-2500000');
                          }
                          setState(() {});
                        },
                        child: Container(
                          margin: const EdgeInsets.only(
                            top: 10,
                          ),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              color: price
                                      .contains('1000000-2500000')
                                  ? activeText.withOpacity(0.3)
                                  : transparent,
                              borderRadius: BorderRadius.circular(45),
                              border: Border.all(
                                  color: price.contains(
                                      '1000000-2500000')
                                      ? activeText
                                      : myMatchCardBg)),
                          child: Text(StringConstant.pricePoolFilter4),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          if (price.contains('2500000-max')) {
                            price.remove('2500000-max');
                          } else {
                            price.add('2500000-max');
                          }
                          setState(() {});
                        },
                        child: Container(
                          margin: const EdgeInsets.only(
                            top: 10,
                          ),
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                              color: price
                                      .contains('2500000-max')
                                  ? activeText.withOpacity(0.3)
                                  : transparent,
                              borderRadius: BorderRadius.circular(45),
                              border: Border.all(
                                  color: price.contains(
                                      '2500000-max')
                                      ? activeText
                                      : myMatchCardBg)),
                          child: Text(StringConstant.pricePoolFilter5),
                        ),
                      ),
                    ],
                  ),
                  cardBgColor: white,
                  margin:
                      const EdgeInsets.only(left: 17, right: 17, bottom: 16),
                ),
                CustomContestFilterCard(
                  fontSize: 12,
                  cardBorderRadius: 15,
                  fontWeight: FontWeight.w500,
                  title: LocalizationService().getString('contestType',StringConstant.contestType),
                  itemWidget: Column(
                    children: [
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              if (contest.contains(
                                  StringConstant.contestTypeFilter1)) {
                                contest
                                    .remove(StringConstant.contestTypeFilter1);
                              } else {
                                contest.add(StringConstant.contestTypeFilter1);
                              }
                              setState(() {});
                            },
                            child: Container(
                              margin: const EdgeInsets.only(
                                top: 10,
                                right: 8,
                              ),
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                              decoration: BoxDecoration(
                                  color: contest.contains(
                                          StringConstant.contestTypeFilter1)
                                      ? activeText.withOpacity(0.3)
                                      : transparent,
                                  borderRadius: BorderRadius.circular(45),
                                  border: Border.all(
                                      color: contest.contains(
                                              StringConstant.contestTypeFilter1)
                                          ? activeText
                                          : myMatchCardBg)),
                              child: Text(LocalizationService().getString('contestTypeFilter1',StringConstant.contestTypeFilter1)),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              if (contest.contains(
                                  StringConstant.contestTypeFilter2)) {
                                contest
                                    .remove(StringConstant.contestTypeFilter2);
                              } else {
                                contest.add(StringConstant.contestTypeFilter2);
                              }
                              setState(() {});
                            },
                            child: Container(
                              margin: const EdgeInsets.only(
                                top: 10,
                              ),
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                              decoration: BoxDecoration(
                                  color: contest.contains(
                                          StringConstant.contestTypeFilter2)
                                      ? activeText.withOpacity(0.3)
                                      : transparent,
                                  borderRadius: BorderRadius.circular(45),
                                  border: Border.all(
                                      color: contest.contains(
                                              StringConstant.contestTypeFilter2)
                                          ? activeText
                                          : myMatchCardBg)),
                              child: Text(LocalizationService().getString('contestTypeFilter2',StringConstant.contestTypeFilter2)),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              if (contest.contains(
                                  StringConstant.contestTypeFilter3)) {
                                contest
                                    .remove(StringConstant.contestTypeFilter3);
                              } else {
                                contest.add(StringConstant.contestTypeFilter3);
                              }
                              setState(() {});
                            },
                            child: Container(
                              margin: const EdgeInsets.only(
                                top: 10,
                                right: 8,
                              ),
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                              decoration: BoxDecoration(
                                  color: contest.contains(
                                          StringConstant.contestTypeFilter3)
                                      ? activeText.withOpacity(0.3)
                                      : transparent,
                                  borderRadius: BorderRadius.circular(45),
                                  border: Border.all(
                                      color: contest.contains(
                                              StringConstant.contestTypeFilter3)
                                          ? activeText
                                          : myMatchCardBg)),
                              child: Text(LocalizationService().getString('contestTypeFilter3',StringConstant.contestTypeFilter3)),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              if (contest.contains(
                                  StringConstant.contestTypeFilter4)) {
                                contest
                                    .remove(StringConstant.contestTypeFilter4);
                              } else {
                                contest.add(StringConstant.contestTypeFilter4);
                              }
                              setState(() {});
                            },
                            child: Container(
                              margin: const EdgeInsets.only(
                                top: 10,
                              ),
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                              decoration: BoxDecoration(
                                  color: contest.contains(
                                          StringConstant.contestTypeFilter4)
                                      ? activeText.withOpacity(0.3)
                                      : transparent,
                                  borderRadius: BorderRadius.circular(45),
                                  border: Border.all(
                                      color: contest.contains(
                                              StringConstant.contestTypeFilter4)
                                          ? activeText
                                          : myMatchCardBg)),
                              child: Text(LocalizationService().getString('contestTypeFilter4',StringConstant.contestTypeFilter4) ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          InkWell(
                            onTap: () {
                              if (contest.contains(
                                  StringConstant.contestTypeFilter5)) {
                                contest
                                    .remove(StringConstant.contestTypeFilter5);
                              } else {
                                contest.add(StringConstant.contestTypeFilter5);
                              }
                              setState(() {});
                            },
                            child: Container(
                              margin: const EdgeInsets.only(
                                  top: 10, right: 8, bottom: 10),
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                              decoration: BoxDecoration(
                                  color: contest.contains(
                                          StringConstant.contestTypeFilter5)
                                      ? activeText.withOpacity(0.3)
                                      : transparent,
                                  borderRadius: BorderRadius.circular(45),
                                  border: Border.all(
                                      color: contest.contains(
                                              StringConstant.contestTypeFilter5)
                                          ? activeText
                                          : myMatchCardBg)),
                              child: Text(LocalizationService().getString('contestTypeFilter5',StringConstant.contestTypeFilter5)),
                            ),
                          ),
                          InkWell(
                            onTap: () {
                              if (contest.contains(
                                  StringConstant.contestTypeFilter6)) {
                                contest
                                    .remove(StringConstant.contestTypeFilter6);
                              } else {
                                contest.add(StringConstant.contestTypeFilter6);
                              }
                              setState(() {});
                            },
                            child: Container(
                              margin:
                                  const EdgeInsets.only(top: 10, bottom: 10),
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                              decoration: BoxDecoration(
                                  color: contest.contains(
                                          StringConstant.contestTypeFilter6)
                                      ? activeText.withOpacity(0.3)
                                      : transparent,
                                  borderRadius: BorderRadius.circular(45),
                                  border: Border.all(
                                      color: contest.contains(
                                              StringConstant.contestTypeFilter6)
                                          ? activeText
                                          : myMatchCardBg)),
                              child: Text(LocalizationService().getString('contestTypeFilter6',StringConstant.contestTypeFilter6)),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  cardBgColor: white,
                  margin:
                      const EdgeInsets.only(left: 17, right: 17, bottom: 16),
                ),
              ],
            ),
          )),
          Container(
              width: MediaQuery.of(context).size.width,
              decoration: const BoxDecoration(color: white),
              child: Column(
                children: [
                  CustomButton(
                    title:LocalizationService().getString('apply',StringConstant.apply).toUpperCase(),
                    onPress: () {
                      widget.applyClick(entry, spot, price, contest);
                      pop(context);
                    },
                    padding: const EdgeInsets.fromLTRB(0, 8, 0, 8),
                    margin: const EdgeInsets.only(
                        top: 12, bottom: 12, right: 0, left: 0),
                    bgColor: (spot.isNotEmpty ||
                            entry.isNotEmpty ||
                            price.isNotEmpty ||
                            contest.isNotEmpty)
                        ? black
                        : black.withOpacity(0.5),
                    height: 45,
                    width: 180,
                    borderRadius: 30,
                    textStyle: TextThemeFile.white12w600Poppins(context),
                  ),
                ],
              ))
        ],
      ),
    );
  }
}
