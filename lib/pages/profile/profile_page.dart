import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interview_prep/pages/profile/settings_page.dart';
import 'package:interview_prep/pages/profile/widgets/profile_header.dart';
import 'package:interview_prep/pages/profile/widgets/stat_card.dart';
import 'package:interview_prep/pages/profile/widgets/interview_history_card.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        // 防止键盘/内容溢出
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(child: ProfileHeader()), // 1. 头像区
            const SizedBox(height: 30),

            // 2. 统计卡片行（用 Row + 三个 StatCard）
            const Row(
              children: [
                Expanded(child: StatCard(value: '23', label: '已练')),
                SizedBox(width: 10),
                Expanded(child: StatCard(value: '15', label: '掌握')),
                SizedBox(width: 10),
                Expanded(child: StatCard(value: '66', label: '正确')),
              ],
            ),
            const SizedBox(height: 20),

            // 3. 面试历史（封装成一个卡片）
            const InterviewHistoryCard(),
            const SizedBox(height: 16),

            // 4. 设置入口（太简单，直接写）
            Card(
              child: ListTile(
                title: const Text('设置'),
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SettingsPage()),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
