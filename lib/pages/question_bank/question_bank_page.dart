import 'package:flutter/material.dart';
import 'package:interview_prep/pages/question_bank/widgets/home_tabs.dart';
import 'package:interview_prep/pages/question_bank/widgets/question_card.dart';
import 'package:interview_prep/pages/question_bank/widgets/search_box.dart';

class QuestionBankPage extends StatefulWidget {
  const QuestionBankPage({super.key});

  @override
  State<QuestionBankPage> createState() => _QuestionBankPageState();
}

class _QuestionBankPageState extends State<QuestionBankPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();

  // 标签数据（与 HomeTabs 保持一致）
  final List<String> _tabs = const [
    '全部',
    'Widget',
    '状态管理',
    '路由',
    '库',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _showFilterOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) => const FilterOptions(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        // 头部：搜索框 + 标签栏（这一部分会固定在上方）
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return [
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const SizedBox(height: 30),
                  // 搜索框
                  SearchBox(
                    controller: _searchController,
                    onChanged: (value) {
                      // 搜索逻辑
                    },
                    onFilterPressed: _showFilterOptions,
                  ),
                  const SizedBox(height: 10),
                ],
              ),
            ),
            // 标签栏（使用 SliverPersistentHeader 使其粘性，或者用 SliverToBoxAdapter）
            SliverPersistentHeader(
              delegate: _SliverTabBarDelegate(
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
                  // labelStyle: const TextStyle(fontWeight: FontWeight.bold),
                  unselectedLabelStyle: const TextStyle(fontSize: 14),
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                ),
              ),
              // 让标签栏固定在顶部（滚动时不会消失）
              pinned: true,
            ),
          ];
        },
        // 内容：TabBarView（可滚动，内部使用 ListView 等）
        body: TabBarView(
          controller: _tabController,
          children: _tabs.map((title) {
            // 这里是每个标签对应的页面内容
            // 你可以替换成自己创建的具体页面，比如 AllPage() 等
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text('当前标签: $title'),
                  const SizedBox(height: 20),
                  // ElevatedButton(
                  //   onPressed: () {
                  //     // 这里可以添加跳转到具体题目列表的逻辑
                  //   },
                  //   child: const Text('查看题目列表'),
                  // ),
                  QuestionCard(title: title, description: 'hkdsaf a')
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

// 为了让 TabBar 在 SliverPersistentHeader 中正确布局，需要一个 delegate
class _SliverTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;

  _SliverTabBarDelegate(this.tabBar);

  @override
  double get minExtent => tabBar.preferredSize.height;
  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.white, // 背景色，保证滚动时不被透传
      child: tabBar,
    );
  }

  @override
  bool shouldRebuild(covariant _SliverTabBarDelegate oldDelegate) {
    return false;
  }
}

// 筛选菜单（保持不变）
class FilterOptions extends StatelessWidget {
  const FilterOptions({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 200,
      padding: const EdgeInsets.all(16),
      child: Column(
        children: const [
          Text('筛选选项', style: TextStyle(fontSize: 18)),
          SizedBox(height: 10),
          Text('在这里放置你的筛选控件，比如 CheckboxListTile 等'),
        ],
      ),
    );
  }
}