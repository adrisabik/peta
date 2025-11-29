import 'package:flutter/material.dart';
import 'package:peta_mobile/main.dart';

class AppBottomSheet extends StatelessWidget {
  final Widget body;
  final double height;
  final String? title;

  const AppBottomSheet(
    this.body, {
    this.title,
    this.height = 300,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: appColorScheme(context).surface,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(16.0),
          topRight: Radius.circular(16.0),
        ),
      ),
      height: height,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          const SizedBox(height: 16.0),
          Align(
            alignment: Alignment.center,
            child: Container(
              width: 56,
              height: 6.0,
              decoration: BoxDecoration(
                color: appColorScheme(context).outlineVariant,
                borderRadius: BorderRadius.circular(2.0),
              ),
            ),
          ),
          title == null
              ? const SizedBox()
              : Column(
                  children: [
                    const SizedBox(height: 16.0),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            title!,
                            textAlign: TextAlign.start,
                            style: appTextTheme(context).bodyMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                          InkWell(
                            onTap: Navigator.of(context).pop,
                            child: Icon(
                              Icons.close,
                              size: 20,
                              color: appColorScheme(context).surfaceDim,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16.0),
                    Divider(
                      color: appColorScheme(context).outlineVariant,
                    ),
                  ],
                ),
          const SizedBox(height: 16.0),
          Expanded(child: body),
        ],
      ),
    );
  }
}
