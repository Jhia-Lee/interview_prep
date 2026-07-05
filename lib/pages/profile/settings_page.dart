import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interview_prep/pages/profile/widgets/theme_switcher.dart';

class SettingsPage extends ConsumerWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('设置'),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const ThemeSwitcher(),
          const SizedBox(height: 10),
          // 其他设置项可以在这里添加
          Card(
            child: ListTile(
              title: const Text('退出登录'),
              onTap: () {
                print('退出登录');
              },
            ),
          )
        ],
      ),
    );
  }
}
