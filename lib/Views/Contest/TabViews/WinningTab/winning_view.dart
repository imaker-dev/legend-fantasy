import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_winning_rank_card.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Utils/localization_language.dart';

class WinningView extends StatefulWidget {
  final List<PrizePool> prizePool;
  final List<PrizePool> flexPool;
  final bool isFlexible;
  const WinningView(
      {super.key,
      required this.prizePool,
      required this.flexPool,
      required this.isFlexible});

  @override
  State<WinningView> createState() => _WinningViewState();
}

class _WinningViewState extends State<WinningView>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    tabController = TabController(vsync: this, length: 2);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (widget.isFlexible) ...[
          Container(
            padding: const EdgeInsets.all(5),
            margin: const EdgeInsets.only(left: 16, right: 16, top: 16),
            decoration: BoxDecoration(
                color: arrowBackground, borderRadius: BorderRadius.circular(5)),
            child: TabBar(
              controller: tabController,
              dividerHeight: 0,
              dividerColor: white,
              overlayColor: WidgetStateProperty.all(transparent),
              padding: const EdgeInsets.all(0), // Remove padding
              labelPadding: EdgeInsets.zero, // Remove extra label padding
              indicatorPadding: EdgeInsets.zero, // Remove indicator padding
              indicator: ShapeDecoration(
                color: mainColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
              labelColor: white,
              unselectedLabelColor: activeText,
              indicatorSize: TabBarIndicatorSize.tab,
              tabs: [
                Tab(
                  height: 35,
                  child: Container(
                    width: double.infinity, // Ensures full width of the tab
                    alignment: Alignment.center,
                    child: Text(LocalizationService()
                        .getString('maxFill', StringConstant.maxFill)),
                  ),
                ),
                Tab(
                  height: 35,
                  child: Container(
                    width: double.infinity, // Ensures full width of the tab
                    alignment: Alignment.center,
                    child: Text(LocalizationService()
                        .getString('currentFill', StringConstant.currentFill)),
                  ),
                ),
              ],
            ),
          ),
          sb(15),
          Expanded(
              child: TabBarView(
            controller: tabController,
            children: [
              ListView.builder(
                padding: const EdgeInsets.only(bottom: 20),
                itemCount: widget.prizePool.length,
                itemBuilder: (context, index) {
                  return CustomWinningRankCard(
                      winningAmount: formatToIndianCurrency(
                          widget.prizePool[index].amountPerParticipant ?? 0),
                      bgColor: (index % 2 == 0) ? fieldBoxBg : white,
                      rankNo: '#${widget.prizePool[index].range ?? ''}');
                },
              ),
              widget.flexPool.isNotEmpty
                  ? ListView.builder(
                      padding: const EdgeInsets.only(bottom: 20),
                      itemCount: widget.flexPool.length,
                      itemBuilder: (context, index) {
                        return CustomWinningRankCard(
                            winningAmount: formatToIndianCurrency(
                                widget.flexPool[index].amountPerParticipant ??
                                    0),
                            bgColor: (index % 2 == 0) ? fieldBoxBg : white,
                            rankNo: '#${widget.flexPool[index].range ?? ''}');
                      },
                    )
                  : Container(
                      margin: const EdgeInsets.only(top: 15),
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(color: arrowBackground),
                      child: Text(
                        'Next Winner will be added when 2 spots fill.',
                        textAlign: TextAlign.center,
                        style: TextThemeFile.black13Poppins(context),
                      ),
                    ),
            ],
          ))
        ] else ...[
          Container(
            alignment: Alignment.centerLeft,
            margin: const EdgeInsets.only(left: 16, right: 16, top: 16),
            child: Text(
                LocalizationService().getString(
                    'beTheFirstContest', StringConstant.beTheFirstContest),
                style: TextThemeFile.activeText14MediumPoppins(context)),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 20),
              itemCount: widget.prizePool.length,
              itemBuilder: (context, index) {
                return CustomWinningRankCard(
                    winningAmount: formatToIndianCurrency(
                        widget.prizePool[index].amountPerParticipant ?? 0),
                    bgColor: (index % 2 == 0) ? fieldBoxBg : white,
                    rankNo: '#${widget.prizePool[index].range ?? ''}');
              },
            ),
          )
        ]
      ],
    );
  }
}
