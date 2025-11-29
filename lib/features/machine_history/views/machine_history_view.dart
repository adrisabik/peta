import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:peta_mobile/core/components/app_card.dart';
import 'package:peta_mobile/core/router/app_router_name.dart';
import 'package:peta_mobile/core/utils/app_assets.dart';
import 'package:peta_mobile/main.dart';

class MachineHistoryView extends StatefulWidget {
  const MachineHistoryView({super.key});

  @override
  State<MachineHistoryView> createState() => _MachineHistoryViewState();
}

class _MachineHistoryViewState extends State<MachineHistoryView>
    with TickerProviderStateMixin {
  late TabController _mainTabController;
  late TabController _onHandTabController;
  late TabController _outHandTabController;

  @override
  void initState() {
    super.initState();
    _mainTabController = TabController(length: 2, vsync: this);
    _onHandTabController = TabController(length: 3, vsync: this);
    _outHandTabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _mainTabController.dispose();
    _onHandTabController.dispose();
    _outHandTabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildMainTabBar(),
        Expanded(
          child: TabBarView(
            controller: _mainTabController,
            children: [
              _buildOnHandTab(),
              _buildOutHandTab(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMainTabBar() {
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
        controller: _mainTabController,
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
          Tab(text: 'On Hand'),
          Tab(text: 'Out Hand'),
        ],
      ),
    );
  }

  Widget _buildOnHandTab() {
    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) {
        return [
          SliverToBoxAdapter(
            child: _buildSummaryCard(
              'Machine On Hand',
              '5',
              appColorScheme(context).primary,
              [
                _buildSummaryItem('Recent Picking', [
                  'MOVE 3500 SN : 35458897546214 | TID Empty',
                  'MOVE 3500 SN : 35458897546214 | TID Empty',
                  'MOVE 3500 SN : 35458897546214 | TID Empty',
                ]),
                _buildSummaryItem('Recent Transfer (Recieved)', [
                  'MOVE 3500 SN : 35458897546214 | TID Empty',
                ]),
                _buildSummaryItem('Recent Pulling', [
                  'MOVE 3500 SN : 35458897546214 | TID Empty',
                ]),
              ],
            ),
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: _SliverAppBarDelegate(
              _buildSubTabBar(_onHandTabController, ['Picking', 'Transfer (Received)', 'Pulling']),
            ),
          ),
        ];
      },
      body: TabBarView(
        controller: _onHandTabController,
        children: [
          _buildHistoryList('picking'),
          _buildHistoryList('transfer'),
          _buildHistoryList('pulling'),
        ],
      ),
    );
  }

  Widget _buildOutHandTab() {
    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxIsScrolled) {
        return [
          SliverToBoxAdapter(
            child: _buildSummaryCard(
              'Machine Out Hand',
              '5',
              const Color(0xFFEC4899),
              [
                _buildSummaryItem('Recent Installed', [
                  'MOVE 3500 SN : 35458897546214 | TID Empty',
                ]),
                _buildSummaryItem('Recent Transfer', [
                  'MOVE 3500 SN : 35458897546214 | TID Empty',
                ]),
                _buildSummaryItem('Recent Return', [
                  'MOVE 3500 SN : 35458897546214 | TID Empty',
                ]),
              ],
            ),
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: _SliverAppBarDelegate(
              _buildSubTabBar(_outHandTabController, ['Installed', 'Transfer', 'Return']),
            ),
          ),
        ];
      },
      body: TabBarView(
        controller: _outHandTabController,
        children: [
          _buildHistoryList('installed'),
          _buildHistoryList('transfer_out'),
          _buildHistoryList('return'),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(String title, String count, Color iconColor, List<Widget> summaryItems) {
    return AppDefaultCard(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: SvgPicture.asset(
                  AppAssets.edcIcon,
                  width: 20,
                  height: 20,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  title,
                  style: appTextTheme(context).bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: appColorScheme(context).onSurface,
                  ),
                ),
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
          const SizedBox(height: 20),
          ...summaryItems,
        ],
      ),
    );
  }

  Widget _buildSummaryItem(String title, List<String> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Divider(
          color: appColorScheme(context).outlineVariant,
          height: 1,
        ),
        const SizedBox(height: 12),
        Text(
          title,
          style: appTextTheme(context).bodySmall?.copyWith(
            fontWeight: FontWeight.w600,
            color: appColorScheme(context).onSurface,
          ),
        ),
        const SizedBox(height: 8),
        ...items.map((item) => Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '• ',
                style: appTextTheme(context).labelMedium?.copyWith(
                  color: appColorScheme(context).onSurfaceVariant,
                ),
              ),
              Expanded(
                child: Text(
                  item,
                  style: appTextTheme(context).labelMedium?.copyWith(
                    color: appColorScheme(context).onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        )),
        const SizedBox(height: 12),
      ],
    );
  }

  Widget _buildSubTabBar(TabController controller, List<String> tabs) {
    return Container(
      color: appColorScheme(context).surfaceContainerHighest,
      child: TabBar(
        controller: controller,
        labelColor: appColorScheme(context).onSurface,
        unselectedLabelColor: appColorScheme(context).onSurface.withValues(alpha: 0.6),
        labelStyle: appTextTheme(context).bodySmall?.copyWith(
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: appTextTheme(context).bodySmall?.copyWith(
          fontWeight: FontWeight.w400,
        ),
        indicatorSize: TabBarIndicatorSize.tab,
        indicatorColor: appColorScheme(context).onSurface,
        indicatorWeight: 2,
        tabs: tabs.map((tab) => Tab(text: tab)).toList(),
      ),
    );
  }

  Widget _buildHistoryList(String type) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Recent ${_getTypeLabel(type)}',
          style: appTextTheme(context).bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
            color: appColorScheme(context).onSurface,
          ),
        ),
        const SizedBox(height: 16),
        _buildHistoryCard(type, true),
        const SizedBox(height: 16),
        Text(
          'Previous ${_getTypeLabel(type)}',
          style: appTextTheme(context).bodyMedium?.copyWith(
            fontWeight: FontWeight.w500,
            color: appColorScheme(context).onSurface,
          ),
        ),
        const SizedBox(height: 16),
        _buildHistoryCard(type, false),
        const SizedBox(height: 8),
        _buildHistoryCard(type, false),
      ],
    );
  }

  String _getTypeLabel(String type) {
    switch (type) {
      case 'picking':
        return 'Picking';
      case 'transfer':
        return 'Transfer (Received)';
      case 'pulling':
        return 'Pulling';
      case 'installed':
        return 'Installed';
      case 'transfer_out':
        return 'Transfer';
      case 'return':
        return 'Return';
      default:
        return type;
    }
  }

  Widget _buildHistoryCard(String type, bool isRecent) {
    final bool isInstalled = type == 'installed';
    
    return AppDefaultCard(
      padding: const EdgeInsets.all(16),
      onTap: () {
        context.push(AppRouterName.machineHistoryDetail);
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Minggu, 13 September 2025, 15.00pm',
            style: appTextTheme(context).labelMedium?.copyWith(
              color: appColorScheme(context).onSurface.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Text(
                  isInstalled 
                    ? 'Move 3500 → Visit Order #31458721'
                    : 'Move 3500, Move 2500, Move 2500',
                  style: appTextTheme(context).bodySmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: appColorScheme(context).onSurface,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              _buildIconPair(type),
            ],
          ),
          if (!isInstalled) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(
                  Icons.description_outlined,
                  size: 16,
                  color: appColorScheme(context).primary,
                ),
                const SizedBox(width: 4),
                Text(
                  'STPCK|092025|00011',
                  style: appTextTheme(context).labelMedium?.copyWith(
                    color: appColorScheme(context).primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildIconPair(String type) {
    String leftIcon;
    String rightIcon;
    
    switch (type) {
      case 'picking':
      case 'transfer':
      case 'pulling':
        leftIcon = AppAssets.stockPullingIcon;
        rightIcon = AppAssets.stockPickingIcon;
        break;
      case 'installed':
        leftIcon = AppAssets.stockPullingIcon;
        rightIcon = AppAssets.stockTransferIcon;
        break;
      case 'transfer_out':
      case 'return':
        leftIcon = AppAssets.stockPullingIcon;
        rightIcon = AppAssets.stockTransferIcon;
        break;
      default:
        leftIcon = AppAssets.stockPullingIcon;
        rightIcon = AppAssets.stockPickingIcon;
    }

    return Row(
      children: [
        SvgPicture.asset(
            leftIcon,
            width: 24,
            height: 24,
          ),
        const SizedBox(width: 8),
        Icon(
          Icons.arrow_forward,
          size: 16,
          color: appColorScheme(context).onSurface.withValues(alpha: 0.5),
        ),
        const SizedBox(width: 8),
        SvgPicture.asset(
          rightIcon,
          width: 24,
          height: 24,
        ),
      ],
    );
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;

  _SliverAppBarDelegate(this.child);

  @override
  double get minExtent => 48;
  
  @override
  double get maxExtent => 48;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return child;
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return false;
  }
}