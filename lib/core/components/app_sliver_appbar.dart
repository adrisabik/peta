import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppSliverAppBar extends StatelessWidget {
  final String title;
  final bool isBackButton;
  final Color? backButtonColor;
  final List<Widget>? actions;
  final Widget? customTitle;
  final double expandedHeight;
  final Widget? flexibleSpace;
  final bool pinned;
  final bool floating;
  final bool snap;
  final Color? backgroundColor;
  final Function()? onBackButtonPressed;
  final bool isCenterTitle;
  final bool useGradient;

  const AppSliverAppBar({
    super.key,
    required this.title,
    this.isBackButton = true,
    this.backButtonColor,
    this.actions,
    this.customTitle,
    this.expandedHeight = 180,
    this.flexibleSpace,
    this.pinned = true,
    this.floating = false,
    this.snap = false,
    this.backgroundColor,
    this.onBackButtonPressed,
    this.isCenterTitle = false,
    this.useGradient = false,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final bgColor = backgroundColor ?? colorScheme.primary;
    final effectiveBackButtonColor = backButtonColor ?? colorScheme.onPrimary;

    return SliverAppBar(
      pinned: pinned,
      floating: floating,
      snap: snap,
      expandedHeight: expandedHeight,
      elevation: 0,
      backgroundColor: useGradient ? Colors.transparent : bgColor,
      centerTitle: isCenterTitle,
      automaticallyImplyLeading: false,
      leading: isBackButton
          ? IconButton(
              onPressed: onBackButtonPressed ?? () => context.pop(),
              icon: const Icon(Icons.arrow_back_ios, size: 20),
              color: effectiveBackButtonColor,
            )
          : null,
      title: customTitle ??
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.titleSmall?.copyWith(
              color: colorScheme.surface,
              fontWeight: FontWeight.w600,
            ),
          ),
      actions: actions,
      flexibleSpace: flexibleSpace ??
          (useGradient
              ? Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        colorScheme.primary,
                        colorScheme.primary.withValues(alpha: 0.85),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                )
              : null),
    );
  }
}
