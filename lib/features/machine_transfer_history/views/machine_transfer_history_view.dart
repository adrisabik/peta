import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:peta_mobile/core/components/app_text_field.dart';
import 'package:peta_mobile/core/components/app_card.dart';
import 'package:peta_mobile/core/router/app_router_name.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/main.dart';

class MachineTransferHistoryView extends StatefulWidget {
  final int pageIndex;

  const MachineTransferHistoryView({super.key, this.pageIndex = 0});

  @override
  State<MachineTransferHistoryView> createState() => _MachineTransferHistoryViewState();
}

class _MachineTransferHistoryViewState extends State<MachineTransferHistoryView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _tabController.index = widget.pageIndex;
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _roundedContainer(),
        _buildTabBar(),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildTransferTab(),
              _buildReceiveTab(),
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

  Widget _buildTabBar() {
    return Container(
      decoration: BoxDecoration(
        color: appColorScheme(context).surface,
        border: Border(
          bottom: BorderSide(
            color: appColorScheme(context).outlineVariant,
            width: 1,
          ),
        ),
      ),
      child: TabBar(
        controller: _tabController,
        labelColor: appColorScheme(context).onSurface,
        unselectedLabelColor: appColorScheme(context).onSurface.withValues(alpha: 0.6),
        labelStyle: appTextTheme(context).bodyMedium?.copyWith(
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: appTextTheme(context).bodyMedium?.copyWith(
          fontWeight: FontWeight.w400,
        ),
        indicatorColor: appColorScheme(context).onPrimaryContainer,
        indicatorWeight: 2,
        indicatorSize: TabBarIndicatorSize.tab,
        tabs: const [
          Tab(text: 'Transfer'),
          Tab(text: 'Receive'),
        ],
      ),
    );
  }

  Widget _buildTransferTab() {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        _buildStockCounter(
          'Transfer Stock',
          '12',
          AppAssets.edcBlueIcon,
          appColorScheme(context).primary,
        ),
        const SizedBox(height: 16),
        _buildSearchField(),
        const SizedBox(height: 20),
        _buildSectionTitle('Recent Transfer'),
        const SizedBox(height: 12),
        _buildTransferCard(
          'Minggu, 13 Agustus 2025 , 15.00pm',
          'Ningsih (10469857X)',
          'STPTRN|092025|00013',
          'Waiting\nApproval',
          const Color(0xFF6B7280),
          Icons.access_time,
        ),
        const SizedBox(height: 16),
        _buildSectionTitle('Previous Transfer'),
        const SizedBox(height: 12),
        _buildTransferCard(
          'Minggu, 13 Agustus 2025 , 15.00pm',
          'Ningsih (10469857X)',
          'STPTRN|092025|00013',
          null,
          appColorScheme(context).primary,
          Icons.arrow_forward,
        ),
        const SizedBox(height: 12),
        _buildTransferCard(
          'Minggu, 13 Agustus 2025 , 15.00pm',
          'Djoko Priatno (10469857X)',
          'STPTRN|092025|00014',
          null,
          appColorScheme(context).primary,
          Icons.arrow_forward,
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildReceiveTab() {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        _buildStockCounter(
          'Recieve Stock',
          '12',
          AppAssets.edcBlueIcon,
          appColorScheme(context).primary,
        ),
        const SizedBox(height: 16),
        _buildSearchField(),
        const SizedBox(height: 20),
        _buildSectionTitle('Recent Request Transfer'),
        const SizedBox(height: 12),
        _buildReceiveCard(
          'Minggu, 13 Agustus 2025 , 15.00pm',
          'Sujarwa 56 (10469857X)',
          'STPTRNR|092025|00013',
          'Waiting\nApprove',
          const Color(0xFF10B981),
          Icons.access_time,
        ),
        const SizedBox(height: 16),
        _buildSectionTitle('Recent Request Transfer'),
        const SizedBox(height: 12),
        _buildReceiveCard(
          'Minggu, 13 Agustus 2025 , 15.00pm',
          'Sujarwa 56 (10469857X)',
          'STPTRNR|092025|00013',
          null,
          appColorScheme(context).primary,
          Icons.arrow_forward,
        ),
        const SizedBox(height: 12),
        _buildReceiveCard(
          'Minggu, 13 Agustus 2025 , 15.00pm',
          'Sujarwa 56 (10469857X)',
          'STPTRNR|092025|00014',
          null,
          appColorScheme(context).primary,
          Icons.arrow_forward,
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildStockCounter(String title, String count, String icon, Color iconColor) {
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
          SvgPicture.asset(
            icon,
            width: 28,
            height: 28,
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

  Widget _buildTransferCard(
    String date,
    String transferTo,
    String pickNumber,
    String? statusText,
    Color? statusColor,
    IconData? statusIcon,
  ) {
    return AppDefaultCard(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      onTap: () {
        context.push(AppRouterName.machineTransferHistoryDetail);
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
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Already Transfer to :',
                      style: appTextTheme(context).bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: appColorScheme(context).onSurface,
                      ),
                    ),
                    Text(
                      transferTo,
                      style: appTextTheme(context).bodySmall?.copyWith(
                        fontWeight: FontWeight.w400,
                        color: appColorScheme(context).onSurface,
                      ),
                    ),
                  ],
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
                        AppAssets.edcBlueIcon,
                        width: 20,
                        height: 20,
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Picks Number :',
            style: appTextTheme(context).labelMedium?.copyWith(
              color: appColorScheme(context).onSurface.withValues(alpha: 0.7),
            ),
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
                pickNumber,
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

  Widget _buildReceiveCard(
    String date,
    String transferFrom,
    String number,
    String? statusText,
    Color? statusColor,
    IconData? statusIcon,
  ) {
    return AppDefaultCard(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            date,
            style: appTextTheme(context).labelMedium?.copyWith(
              color: appColorScheme(context).onSurface,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Request Transfer Form :',
                      style: appTextTheme(context).bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: appColorScheme(context).onSurface,
                      ),
                    ),
                    Text(
                      transferFrom,
                      style: appTextTheme(context).bodySmall?.copyWith(
                        fontWeight: FontWeight.w400,
                        color: appColorScheme(context).onSurface,
                      ),
                    ),
                  ],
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
                        AppAssets.edcBlueIcon,
                        width: 20,
                        height: 20,
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Number :',
            style: appTextTheme(context).labelMedium?.copyWith(
              color: appColorScheme(context).onSurface.withValues(alpha: 0.7),
            ),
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
                number,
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
