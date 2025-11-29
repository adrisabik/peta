import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppBarComp {
  static PreferredSizeWidget defaultAppBar(
    BuildContext context,
    String title, {
    bool isBackButton = true,
    Color? backButtonColor,
    List<Widget>? actions,
    Widget? customTitle,
    PreferredSizeWidget? bottom,
    Color? backgroundColor,
    Function()? onBackButtonPressed,
    bool isCenterTitle = false,
    bool useGradient = false,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final bgColor = backgroundColor ?? colorScheme.primary;
    final effectiveBackButtonColor = backButtonColor ?? colorScheme.onPrimary;

    return AppBar(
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
      centerTitle: isCenterTitle,
      titleSpacing: isBackButton ? 0 : 16,
      elevation: 0,
      backgroundColor: useGradient ? Colors.transparent : bgColor,
      flexibleSpace: useGradient
          ? Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    colorScheme.primary,
                    colorScheme.primary.withOpacity(0.85),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            )
          : null,
      leading: isBackButton
          ? IconButton(
              onPressed: onBackButtonPressed ??
                  () {
                    context.pop();
                  },
              icon: const Icon(Icons.arrow_back_ios, size: 20),
              color: effectiveBackButtonColor,
            )
          : null,
      actions: actions,
      bottom: bottom,
      scrolledUnderElevation: 0, // Material 3 default
      automaticallyImplyLeading: isBackButton,
    );
  }

  static PreferredSizeWidget lightAppBar(
    BuildContext context,
    String title, {
    bool isBackButton = true,
    Color? backButtonColor,
    List<Widget>? actions,
    Widget? customTitle,
    PreferredSizeWidget? bottom,
    Function()? onBackButtonPressed,
    bool isCenterTitle = false,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AppBar(
      title: customTitle ??
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.titleSmall?.copyWith(
              color: colorScheme.onSurface, // Teks gelap
              fontWeight: FontWeight.w600,
            ),
          ),
      centerTitle: isCenterTitle,
      elevation: 0,
      backgroundColor: colorScheme.surface, // Putih / light
      titleSpacing: isBackButton ? 0 : 16,
      leading: isBackButton
          ? IconButton(
              onPressed: onBackButtonPressed ?? () => context.pop(),
              icon: const Icon(Icons.arrow_back_ios, size: 20),
              color: backButtonColor ?? colorScheme.onSurface, // Ikon gelap
            )
          : null,
      actions: actions,
      bottom: bottom,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: isBackButton,
    );
  }


  static PreferredSizeWidget transparentAppBar(
    BuildContext context, {
    String title = '',
    bool isBackButton = true,
    Color? backButtonColor,
    List<Widget>? actions,
    Widget? customTitle,
    PreferredSizeWidget? bottom,
    Color? backgroundColor,
    Function()? onBackButtonPressed,
    bool isCenterTitle = false,
  }) {
    return defaultAppBar(
      context,
      title,
      isBackButton: isBackButton,
      backButtonColor: backButtonColor,
      actions: actions,
      customTitle: customTitle,
      bottom: bottom,
      backgroundColor: backgroundColor ?? Colors.transparent,
      onBackButtonPressed: onBackButtonPressed,
      isCenterTitle: isCenterTitle,
      useGradient: false,
    );
  }

  static PreferredSizeWidget gradientAppBar(
    BuildContext context,
    String title, {
    bool isBackButton = true,
    Color? backButtonColor,
    List<Widget>? actions,
    Widget? customTitle,
    PreferredSizeWidget? bottom,
    Function()? onBackButtonPressed,
    bool isCenterTitle = false,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AppBar(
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
      centerTitle: isCenterTitle,
      elevation: 0,
      titleSpacing: isBackButton ? 0 : 16,
      backgroundColor: Colors.transparent,
      leading: isBackButton
          ? IconButton(
              onPressed: onBackButtonPressed ?? () => context.pop(),
              icon: const Icon(Icons.arrow_back_ios, size: 20),
              color: backButtonColor ?? colorScheme.surface,
            )
          : null,
      actions: actions,
      bottom: bottom,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              colorScheme.onPrimaryContainer,
              colorScheme.primary,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: const [0.1, 1.0],
          ),
        ),
      ),
    );
  }
}
