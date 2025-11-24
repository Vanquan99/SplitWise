import 'package:flutter/material.dart';
import 'package:split_wise/core/constants/color_constants.dart';
import 'bottom_item.dart';

/// {@macro ashpr.lib.core.common.bottom.customBottom}
class CustomBottom extends StatelessWidget {
  /// {@template ashpr.lib.core.common.bottom.customBottom}
  /// Creates a Custom Bottom.
  ///
  /// Add [BottomItem] to children.
  ///
  ///  * [item1], [BottomItem] which is placed 1st postion
  ///  * [item2], [BottomItem] which is placed 2nd postion
  ///  * [item3], [BottomItem] which is placed 3rd postion
  ///  * [item4], [BottomItem] which is placed 4th postion
  ///
  /// The custom widget displayed in the bottom.
  ///
  /// Becomes the middle component of the bottomNavigationBar
  /// built by this widget.
  ///
  /// For example:
  ///
  /// ```dart
  /// Scaffold(
  ///     appBar: AppBar(
  ///       backgroundColor: context.theme.colors.mainColor,
  ///       title: Assets.images.logoBottom.image(
  ///         scale: 0.5,
  ///       ),
  ///       centerTitle: true,
  ///       leading: const SizedBox.shrink(),
  ///     ),
  ///    bottomNavigationBar: CustomBottom(
  ///       item4: BottomItem(
  ///         text: '設定'.hardcode,
  ///         iconData: Icons.settings,
  ///         onTap: () {},
  ///       ),
  ///     ),
  ///  ),
  /// ```
  /// {@endtemplate}
  const CustomBottom({
    super.key,
    this.item1,
    this.item2,
    this.item3,
    this.item4,
    this.numberOfWidget = 4,
  })  : assert(numberOfWidget < 5),
        assert(numberOfWidget > 2);

  final Widget? item1;
  final Widget? item2;
  final Widget? item3;
  final Widget? item4;
  final int numberOfWidget;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (ctx, constraints) {
        return Container(
          color: AppColors.primary,
          height: 100,
          child: Row(
            mainAxisAlignment: numberOfWidget == 3
                ? MainAxisAlignment.spaceBetween
                : MainAxisAlignment.spaceAround,
            children: [
              if (numberOfWidget == 3) ...[
                item1 ?? const SizedBox.shrink(),
                item2 ?? const SizedBox.shrink(),
                item3 ?? const SizedBox.shrink(),
              ],
              if (numberOfWidget == 4) ...[
                Expanded(
                  child: item1 ?? const SizedBox.shrink(),
                ),
                Expanded(
                  child: item2 ?? const SizedBox.shrink(),
                ),
                Expanded(
                  child: item3 ?? const SizedBox.shrink(),
                ),
                Expanded(
                  child: item4 ?? const SizedBox.shrink(),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
