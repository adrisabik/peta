import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import 'package:peta_mobile/core/components/app_card.dart';
import 'package:peta_mobile/core/components/app_text_field.dart';
import 'package:peta_mobile/core/themes/app_shadow.dart';
import 'package:peta_mobile/core/themes/app_size.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/core/utils/app_convert_datetime.dart';
import 'package:peta_mobile/features/home/repositories/menu_data.dart';
import 'package:peta_mobile/main.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  Widget menuCard(MenuData data) {
    return InkWell(
      onTap: data.onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: data.bgColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: SvgPicture.asset(
              data.icon,
              width: 16,
              height: 16,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  data.title,
                  style: appTextTheme(context).labelMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: appColorScheme(context).surface,
                  ),
                ),
                Text(
                  data.subtitle,
                  style: appTextTheme(context).labelMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: appColorScheme(context).surface,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            color: appColorScheme(context).surface,
            height: 24,
            width: 1,
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 3,
            child: Text(
              data.value.toString(),
              style: appTextTheme(context).titleMedium?.copyWith(
                fontWeight: FontWeight.w500,
                color: appColorScheme(context).surface,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget header() {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: context.screenHeight,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppAssets.loginBackground),
              fit: BoxFit.cover,
            ),
          ),
        ),
        Container(
          width: double.infinity,
          height: context.screenHeight * 0.4,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                appColorScheme(context).onPrimaryContainer.withValues(alpha: 0.7),
                appColorScheme(context).secondary.withValues(alpha: 0.7),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              'Halo, Adri Sabik',
                              textAlign: TextAlign.start,
                              style: appTextTheme(context).bodyLarge?.copyWith(
                                 fontWeight: FontWeight.w500,
                                 color: appColorScheme(context).surface,
                               ),
                            ),
                            const SizedBox(width: 4),
                            Lottie.asset(
                              AppAssets.handWaveLottie,
                              width: 28,
                              height: 28,
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              size: 16,
                              color: appColorScheme(context).surface,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              'Jakarta, Indonesia',
                              textAlign: TextAlign.start,
                              style: appTextTheme(context).bodySmall?.copyWith(
                                 fontWeight: FontWeight.w400,
                                 color: appColorScheme(context).surface,
                               ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 24),
                  // Container(
                  //   padding: EdgeInsets.all(8),
                  //   decoration: BoxDecoration(
                  //     shape: BoxShape.circle,
                  //     color: appColorScheme(context).outline,
                  //   ),
                  //   child: Icon(
                  //     Icons.person,
                  //     size: 40,
                  //   ),
                  // ),
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: appColorScheme(context).outline,
                    backgroundImage: AssetImage(AppAssets.avatarDummyImage),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              AppDefaultCard(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                borderRadius: 20,
                backgroundCardColor: appColorScheme(context).onSurface.withValues(alpha: 0.3),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 4,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 12,
                  ),
                  itemCount: listMenuData(context).length,
                  itemBuilder: (context, index) {
                    return menuCard(listMenuData(context)[index]);
                  },
                ),
              )
            ],
          ),
        ),
      ],
    );
  }

  Widget body() {
    return DraggableScrollableSheet(
        initialChildSize: 0.7,
        minChildSize: 0.7,
        maxChildSize: 1.0,
        builder: (context, scrollController) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              boxShadow: appColorScheme(context).shadow3,
            ),
            child: ListView(
              controller: scrollController,
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: Container(
                    width: 52,
                    height: 4,
                    decoration: BoxDecoration(
                      color: appColorScheme(context).outlineVariant,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                AppValidatorTextField(
                  margin: EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                  hintText: "Cari",
                  prefixIcon: Padding(
                    padding: const EdgeInsets.only(left: 12, right: 8),
                    child: Icon(
                      Icons.search,
                      color: appColorScheme(context).outline,
                    ),
                  ),
                ),
                const SizedBox(height: 0),
                ListView.separated(
                  // controller: scrollController,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  separatorBuilder: (context, index) => const SizedBox(height: 16),
                  itemCount: 5,
                  itemBuilder: (context, index) {
                    return AppDefaultCard(
                      padding: EdgeInsets.zero,
                      borderRadius: 12,
                      shadow: appColorScheme(context).shadow1,
                      onTap: () {
                        
                      },
                      child: Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Container(
                              decoration: BoxDecoration(
                                color: appColorScheme(context).primary,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 12),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 12),
                                    child: Text(
                                      'Open',
                                      textAlign: TextAlign.start,
                                      style: appTextTheme(context).bodyMedium?.copyWith(
                                         fontWeight: FontWeight.w600,
                                         color: appColorScheme(context).surface,
                                       ),
                                    ),
                                  ),
                                  const SizedBox(height: 48),
                                  Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: appColorScheme(context).onPrimaryContainer,
                                      borderRadius: BorderRadius.horizontal(right: Radius.circular(20)),
                                    ),
                                    child: Text(
                                      'Proaktif',
                                      textAlign: TextAlign.start,
                                      style: appTextTheme(context).labelSmall?.copyWith(
                                         fontWeight: FontWeight.w700,
                                         color: appColorScheme(context).surface,
                                       ),
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 12),
                                    child: Text(
                                      'Date Created,',
                                      textAlign: TextAlign.start,
                                      style: appTextTheme(context).labelSmall?.copyWith(
                                         fontWeight: FontWeight.w400,
                                         color: appColorScheme(context).surface,
                                       ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 12),
                                    child: Text(
                                      '${AppConvertDateTime().edmy(DateTime.now())} ${AppConvertDateTime().jm24(DateTime.now())}',
                                      textAlign: TextAlign.start,
                                      style: appTextTheme(context).labelSmall?.copyWith(
                                         fontWeight: FontWeight.w700,
                                         color: appColorScheme(context).surface,
                                       ),
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 5,
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              'Merchant Name',
                                              textAlign: TextAlign.start,
                                              style: appTextTheme(context).labelMedium?.copyWith(
                                                 fontWeight: FontWeight.w400,
                                                 color: appColorScheme(context).surfaceDim,
                                               ),
                                            ),
                                            Text(
                                              'Toko Waluya 45',
                                              textAlign: TextAlign.start,
                                              style: appTextTheme(context).bodyMedium?.copyWith(
                                                 fontWeight: FontWeight.w600,
                                                 color: appColorScheme(context).onSurface,
                                               ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'VO Number',
                                            textAlign: TextAlign.start,
                                            style: appTextTheme(context).labelMedium?.copyWith(
                                                fontWeight: FontWeight.w400,
                                                color: appColorScheme(context).surfaceDim,
                                              ),
                                          ),
                                          Text(
                                            '#31458721',
                                            textAlign: TextAlign.start,
                                            style: appTextTheme(context).labelMedium?.copyWith(
                                                fontWeight: FontWeight.w400,
                                                color: appColorScheme(context).onSurface,
                                              ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Merchant Address',
                                        textAlign: TextAlign.start,
                                        style: appTextTheme(context).labelMedium?.copyWith(
                                            fontWeight: FontWeight.w400,
                                            color: appColorScheme(context).surfaceDim,
                                          ),
                                      ),
                                      Text(
                                        'Jl. Taman Seteran barat No. 26, Miroto, Jakarta Barat, DKI Jakarta',
                                        textAlign: TextAlign.start,
                                        style: appTextTheme(context).bodySmall?.copyWith(
                                            fontWeight: FontWeight.w400,
                                            color: appColorScheme(context).onSurface,
                                          ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    'Due Date',
                                    textAlign: TextAlign.center,
                                    style: appTextTheme(context).labelMedium?.copyWith(
                                        fontWeight: FontWeight.w400,
                                        color: appColorScheme(context).surfaceDim,
                                      ),
                                  ),
                                  Text(
                                    '31/12/2025',
                                    textAlign: TextAlign.center,
                                    style: appTextTheme(context).bodySmall?.copyWith(
                                        fontWeight: FontWeight.w400,
                                        color: appColorScheme(context).onSurface,
                                      ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 84),
              ],
            ),
          );
        },
      );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
        children: [
          header(),
          body(),
        ],
      );
  }
}
