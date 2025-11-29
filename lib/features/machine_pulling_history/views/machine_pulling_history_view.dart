import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:peta_mobile/core/components/app_text_field.dart';
import 'package:peta_mobile/core/components/app_card.dart';
import 'package:peta_mobile/core/router/app_router_name.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/main.dart';

class MachinePullingHistoryView extends StatefulWidget {
  const MachinePullingHistoryView({super.key});

  @override
  State<MachinePullingHistoryView> createState() => _MachinePullingHistoryViewState();
}

class _MachinePullingHistoryViewState extends State<MachinePullingHistoryView> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _roundedContainer(),
        Expanded(
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              _buildStockCounter(
                'Pulling Stock',
                '12',
                AppAssets.edcBlueIcon,
                appColorScheme(context).primary,
                Icons.arrow_back,
              ),
              const SizedBox(height: 16),
              _buildSearchField(),
              const SizedBox(height: 20),
              _buildSectionTitle('Recent Pulling'),
              const SizedBox(height: 12),
              _buildPullingCard(
                'Minggu, 20 September 2025 , 15.00pm',
                'PIC : Dicky Pahrilahh',
                'Merchant : Papa Lova kilo Alfa',
                'STPPS|092025|00012',
                'Waiting\nApproval',
                const Color(0xFF6B7280),
                Icons.access_time,
                AppAssets.edcBlueIcon,
              ),
              const SizedBox(height: 16),
              _buildSectionTitle('Previous Pulling'),
              const SizedBox(height: 12),
              _buildPullingCard(
                'Minggu, 13 September 2025 , 15.00pm',
                'PIC : Dicky Pahrilahh',
                'Merchant : Papa Lova kilo Alfa',
                'STPPS|092025|00011',
                'Approve',
                const Color(0xFF10B981),
                Icons.check_circle,
                AppAssets.edcBlueIcon,
              ),
              const SizedBox(height: 12),
              _buildPullingCard(
                'Minggu, 13 Agustus 2025 , 15.00pm',
                'PIC : Dicky Pahrilahh',
                'Merchant : Papa Lova kilo Alfa',
                'STPPS|092025|00010',
                null,
                appColorScheme(context).primary,
                Icons.arrow_back,
                AppAssets.edcBlueIcon,
              ),
              const SizedBox(height: 12),
              _buildPullingCard(
                'Minggu, 13 Juli 2025 , 15.00pm',
                'PIC : Dicky Pahrilahh',
                'Merchant : Papa Lova kilo Alfa',
                'STPPS|092025|00009',
                null,
                null,
                null,
                AppAssets.edcBlueIcon,
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ],
    );
  }

  Widget _roundedContainer() {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 20,
          decoration: BoxDecoration(
            color: appColorScheme(context).primary,
          ),
        ),
        Container(
          height: 20,
          decoration: BoxDecoration(
            color: appColorScheme(context).surface,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildStockCounter(String title, String count, String icon, Color iconColor, IconData iconData) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        color: appColorScheme(context).surface,
        border: Border(
          bottom: BorderSide(
            color: appColorScheme(context).outlineVariant,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Row(
            children: [
              Icon(
                iconData,
                color: iconColor,
                size: 16,
              ),
              const SizedBox(width: 4),
              SvgPicture.asset(
                icon,
                width: 28,
                height: 28,
              ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: appTextTheme(context).bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: appColorScheme(context).onSurface,
              ),
            ),
          ),
          Container(
            width: 1,
            height: 24,
            color: appColorScheme(context).outlineVariant,
            margin: const EdgeInsets.symmetric(horizontal: 12),
          ),
          Text(
            count,
            style: appTextTheme(context).headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
              color: appColorScheme(context).onSurface,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(
        children: [
          Expanded(
            child: AppValidatorTextField(
              controller: _searchController,
              withUpperLabel: false,
              hintText: 'Cari',
              textFieldBorderStyle: TextFieldBorderStyle.fullBorder,
              prefixIcon: Icon(
                Icons.search,
                color: appColorScheme(context).onSurface.withValues(alpha: 0.5),
                size: 20,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: appColorScheme(context).surfaceContainerHighest,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: appColorScheme(context).outlineVariant,
                width: 1,
              ),
            ),
            child: Icon(
              Icons.filter_list,
              color: appColorScheme(context).onSurface.withValues(alpha: 0.7),
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Text(
        title,
        style: appTextTheme(context).bodyMedium?.copyWith(
          fontWeight: FontWeight.w600,
          color: appColorScheme(context).onSurface,
        ),
      ),
    );
  }

  Widget _buildPullingCard(
    String date,
    String pic,
    String merchant,
    String pullingNumber,
    String? statusText,
    Color? statusColor,
    IconData? statusIcon,
    String icon,
  ) {
    return AppDefaultCard(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      onTap: () {
        context.push(AppRouterName.machinePullingHistoryDetail);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            date,
            style: appTextTheme(context).labelMedium?.copyWith(
              color: appColorScheme(context).onSurface,
            ),
          ),
          Text(
            pic,
            style: appTextTheme(context).bodySmall?.copyWith(
              fontWeight: FontWeight.w400,
              color: appColorScheme(context).onSurface,
            ),
          ),
          Text(
            merchant,
            style: appTextTheme(context).bodySmall?.copyWith(
              fontWeight: FontWeight.w400,
              color: appColorScheme(context).onSurface,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: Text(
                  'Pulling Number :',
                  style: appTextTheme(context).labelMedium?.copyWith(
                    color: appColorScheme(context).onSurface.withValues(alpha: 0.7),
                  ),
                ),
              ),
              if (statusText != null && statusColor != null) ...[
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (statusIcon != null) ...[
                        Icon(
                          statusIcon,
                          size: 16,
                          color: statusColor,
                        ),
                        const SizedBox(width: 4),
                      ],
                      Text(
                        statusText,
                        textAlign: TextAlign.center,
                        style: appTextTheme(context).labelSmall?.copyWith(
                          color: statusColor,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ] else if (statusIcon != null && statusColor != null) ...[
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        statusIcon,
                        color: statusColor,
                        size: 16,
                      ),
                      const SizedBox(width: 4),
                      SvgPicture.asset(
                        icon,
                        width: 20,
                        height: 20,
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Icon(
                Icons.description_outlined,
                size: 16,
                color: appColorScheme(context).primary,
              ),
              const SizedBox(width: 4),
              Text(
                pullingNumber,
                style: appTextTheme(context).labelMedium?.copyWith(
                  color: appColorScheme(context).primary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
