import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '电商首页',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const ECommerceHomePage(),
    );
  }
}

class ECommerceHomePage extends StatefulWidget {
  const ECommerceHomePage({super.key});

  @override
  State<ECommerceHomePage> createState() => _ECommerceHomePageState();
}

class _ECommerceHomePageState extends State<ECommerceHomePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: categories.length, vsync: this);
  }
  
  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }
  // 模拟数据
  final List<String> bannerImages = [
    'https://via.placeholder.com/400x200?text=Banner1',
    'https://via.placeholder.com/400x200?text=Banner2',
    'https://via.placeholder.com/400x200?text=Banner3',
  ];

  final List<String> categories = [
    '热门',
    '手机',
    '电脑',
    '食品',
    '服装',
    '家电',
    '美妆',
    '运动',
    '图书',
    '生鲜'
  ];

  final List<String> products = List.generate(20, (index) => '商品 ${index + 1}');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return [
            // 1. 顶部应用栏
            SliverAppBar(
              expandedHeight: 200.0,
              pinned: true, // 即使滚动也保持可见
              floating: true, // 允许轻微下滑就展开
              snap: true, // 与floating配合实现快速展开
              flexibleSpace: FlexibleSpaceBar(
                title: const Text('商城首页'),
                background: Image.network(
                  'https://via.placeholder.com/400x200?text=AppBar+Background',
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // 2. 轮播图区域 - 使用SliverToBoxAdapter包装普通组件
            SliverToBoxAdapter(
              child: SizedBox(
                height: 200,
                child: PageView.builder(
                  itemCount: bannerImages.length,
                  itemBuilder: (context, index) {
                    return Image.network(
                      bannerImages[index],
                      fit: BoxFit.cover,
                    );
                  },
                ),
              ),
            ),

            // 3. 公告栏
            SliverToBoxAdapter(
              child: Container(
                padding: const EdgeInsets.all(12),
                color: Colors.amber[100],
                child: const Row(
                  children: [
                    Icon(Icons.announcement, size: 16),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '重要公告：今日有特大优惠活动！全场5折起！',
                        style: TextStyle(fontSize: 14),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 4. 分类Tabs - 使用SliverPersistentHeader实现吸顶效果
            SliverPersistentHeader(
              pinned: true,
              delegate: _StickyTabBarDelegate(
                child: TabBar(
                  controller: _tabController,
                  isScrollable: true, // 支持横向滚动
                  tabs: categories
                      .map((category) => Tab(text: category))
                      .toList(),
                  labelColor: Colors.blue,
                  unselectedLabelColor: Colors.grey,
                  indicatorSize: TabBarIndicatorSize.label,
                ),
              ),
            ),
          ];
        },
        body: TabBarView(
          controller: _tabController,
          children: categories.map((category) {
            return CustomScrollView(
              // 使用CustomScrollView确保滚动一致性
              slivers: [
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      return ListTile(
                        title: Text('$category - ${products[index]}'),
                        subtitle: Text('描述信息...'),
                        leading: Image.network(
                            'https://via.placeholder.com/60x60?text=P${index + 1}'),
                        trailing: const Text('\$99.99'),
                        onTap: () {
                          // 处理商品点击
                        },
                      );
                    },
                    childCount: products.length,
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}

// 自定义SliverPersistentHeaderDelegate实现吸顶TabBar
class _StickyTabBarDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;

  _StickyTabBarDelegate({required this.child});

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Colors.white,
      child: child,
    );
  }

  @override
  double get maxExtent => 48.0; // 最大高度

  @override
  double get minExtent => 48.0; // 最小高度

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}