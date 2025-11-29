import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:peta_mobile/core/components/app_text_field.dart';
import 'package:peta_mobile/core/components/app_card.dart';
import 'package:peta_mobile/core/router/app_router_name.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/main.dart';

class MachinePickingHistoryView extends StatefulWidget {
  final int pageIndex;

  const MachinePickingHistoryView({super.key, this.pageIndex = 0});

  @override
  State<MachinePickingHistoryView> createState() => _MachinePickingHistoryViewState();
}

class _MachinePickingHistoryViewState extends State<MachinePickingHistoryView>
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
              _buildPickingTab(),
              _buildReturnTab(),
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
          Tab(text: 'Picking'),
          Tab(text: 'Return'),
        ],
      ),
    );
  }

  Widget _buildPickingTab() {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        _buildStockCounter(
          'Picking Stock',
          '20',
          AppAssets.edcBlueIcon,
          appColorScheme(context).primary,
          Icons.arrow_back,
        ),
        const SizedBox(height: 16),
        _buildSearchField(),
        const SizedBox(height: 20),
        _buildSectionTitle('Recent Picking'),
        const SizedBox(height: 12),
        _buildPickingCard(
          'Minggu, 13 September 2025 , 15.00pm',
          'Warehouse : Fufu Fafa 66',
          'Branch : Solo tengah',
          'STPCK|092025|00012',
          'Checking\nStock',
          const Color(0xFF10B981),
          Icons.check_circle,
          AppAssets.edcBlueIcon,
        ),
        const SizedBox(height: 16),
        _buildSectionTitle('Previous picking'),
        const SizedBox(height: 12),
        _buildPickingCard(
          'Minggu, 13 Agustus 2025 , 15.00pm',
          'Warehouse : Fufu Fafa 66',
          'Branch : Solo tengah',
          'STPCK|092025|00011',
          null,
          appColorScheme(context).primary,
          Icons.arrow_back,
          AppAssets.edcBlueIcon,
        ),
        const SizedBox(height: 12),
        _buildPickingCard(
          'Minggu, 13 Juli 2025 , 15.00pm',
          'Warehouse : Fufu Fafa 66',
          'Branch : Solo tengah',
          'STPCK|092025|00010',
          null,
          null,
          null,
          AppAssets.edcBlueIcon,
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildReturnTab() {
    return ListView(
      padding: EdgeInsets.zero,
      children: [
        _buildStockCounter(
          'Return Stock',
          '56',
          AppAssets.edcGreenIcon,
          appColorScheme(context).primary,
          Icons.arrow_forward,
          
        ),
        const SizedBox(height: 16),
        _buildSearchField(),
        const SizedBox(height: 20),
        _buildSectionTitle('Recent Return'),
        const SizedBox(height: 12),
        _buildPickingCard(
          'Minggu, 20 September 2025 , 15.00pm',
          'Warehouse : Fufu Fafa 66',
          'Branch : Solo tengah',
          'STPRTN|092025|00012',
          'Waiting\nCheck',
          const Color(0xFF6B7280),
          Icons.access_time,
          AppAssets.edcGreenIcon,
        ),
        const SizedBox(height: 16),
        _buildSectionTitle('Previous Return'),
        const SizedBox(height: 12),
        _buildPickingCard(
          'Minggu, 13 Agustus 2025 , 15.00pm',
          'Warehouse : Fufu Fafa 66',
          'Branch : Solo tengah',
          'STPRTN|092025|00012',
          null,
          const Color(0xFF10B981),
          Icons.arrow_forward,
          AppAssets.edcGreenIcon,
        ),
        const SizedBox(height: 12),
        _buildPickingCard(
          'Minggu, 13 Juli 2025 , 15.00pm',
          'Warehouse : Fufu Fafa 66',
          'Branch : Solo tengah',
          'STPRTN|092025|00012',
          null,
          const Color(0xFF10B981),
          Icons.arrow_forward,
          AppAssets.edcGreenIcon,
        ),
        const SizedBox(height: 20),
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
          // Container(
          //   padding: const EdgeInsets.all(8),
          //   decoration: BoxDecoration(
          //     color: iconColor.withValues(alpha: 0.1),
          //     borderRadius: BorderRadius.circular(8),
          //   ),
          //   child: Row(
          //     children: [
          //       Icon(
          //         iconData,
          //         color: iconColor,
          //         size: 16,
          //       ),
          //       const SizedBox(width: 4),
          //       SvgPicture.asset(
          //         AppAssets.edcIcon,
          //         width: 24,
          //         height: 24,
          //       ),
          //     ],
          //   ),
          // ),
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

  Widget _buildPickingCard(
    String date,
    String warehouse,
    String branch,
    String pickNumber,
    String? statusText,
    Color? statusColor,
    IconData? statusIcon,
    String icon,
  ) {
    return AppDefaultCard(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(16),
      onTap: () {
        context.push(AppRouterName.machinePickingHistoryDetail);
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
            warehouse,
            style: appTextTheme(context).bodySmall?.copyWith(
              fontWeight: FontWeight.w400,
              color: appColorScheme(context).onSurface,
            ),
          ),
          Text(
            branch,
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
                  'Picks Number :',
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
}