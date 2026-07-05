// lib/home_tabs.dart
import 'package:flutter/material.dart';
import 'package:interview_prep/pages/question_bank/tabs/all_page.dart';
import 'package:interview_prep/pages/question_bank/tabs/library_page.dart';
import 'package:interview_prep/pages/question_bank/tabs/routing_page.dart';
import 'package:interview_prep/pages/question_bank/tabs/state_management_page.dart';
import 'package:interview_prep/pages/question_bank/tabs/widget_page.dart';

class HomeTabs extends StatefulWidget {
  const HomeTabs({super.key});

  @override
  State<HomeTabs> createState() => _HomeTabsState();
}

class _HomeTabsState extends State<HomeTabs> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // 标签列表
  final List<String> _tabs = const [
    '全部',
    'Widget',
    '状态管理',
    '路由',
    '库',
  ];

  // 对应的页面列表（注意顺序要一致）
  final List<Widget> _pages = const [
    AllPage(),
    WidgetPage(),
    StateManagementPage(),
    RoutingPage(),
    LibraryPage(),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // 可滑动的标签栏
        TabBar(
          controller: _tabController,
          isScrollable: true,
          tabs: _tabs.map((title) => Tab(text: title)).toList(),
          indicator: const UnderlineTabIndicator(
            borderSide: BorderSide(width: 6.0, color: Colors.blue),
            insets: EdgeInsets.symmetric(horizontal: 16.0),
          ),
          labelColor: Colors.blue,
          // unselectedLabelColor: Colors.grey,
          labelStyle: const TextStyle(fontWeight: FontWeight.bold),
          unselectedLabelStyle: const TextStyle(fontSize: 14),
          padding: const EdgeInsets.symmetric(horizontal: 8),
        ),
        // 内容区域
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: _pages, // 直接使用页面列表
          ),
        ),
      ],
    );
  }
}