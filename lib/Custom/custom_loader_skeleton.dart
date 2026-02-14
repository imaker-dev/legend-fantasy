import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class CustomLoaderSkeleton extends StatelessWidget {
  final Widget widget;
  final int listLength;
  final EdgeInsetsGeometry? padding;
  final double? separatorBuilderHeight;

  const CustomLoaderSkeleton(
      {super.key, required this.widget,required   this.listLength, this.padding, this.separatorBuilderHeight});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding??const EdgeInsets.all(16),
      child: Shimmer.fromColors(
        enabled: true,
        period:const Duration(seconds: 1),
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child:listLength > 1 ? ListView.separated(
            itemBuilder: (context, index) => widget,
            separatorBuilder: (context, index) =>   SizedBox(
                  height: separatorBuilderHeight??16,
                ),
            itemCount: listLength ):widget,
      ),
    );
  }
}
