// lib/pages/profile/widgets/interview_history_card.dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:interview_prep/data/models/interview_record.dart';
import 'package:interview_prep/data/providers/history_provider.dart';

class InterviewHistoryCard extends ConsumerWidget {  // 1. 改为 ConsumerWidget
  const InterviewHistoryCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 2. 监听数据
    final historyAsync = ref.watch(historyProvider);

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 头部（保持不变）
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '面试历史',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                _ViewAllButton(), // 这个小组件保持原样
              ],
            ),
          ),

          // 3. 动态内容区域（根据加载状态显示不同 UI）
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: historyAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, stack) => Center(child: Text('加载失败: $err')),
              data: (records) {
                // 如果数据为空，显示占位提示
                if (records.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text('暂无面试记录'),
                  );
                }

                // 4. 用 Column 展示所有记录（最多显示 3 条，防止页面太长）
                return Column(
                  children: records.take(3).map((record) {
                    return _HistoryItem(record: record);
                  }).toList(),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// 提取“单条历史记录”为独立组件（保持代码整洁）
class _HistoryItem extends StatelessWidget {
  final InterviewRecord record;
  const _HistoryItem({required this.record});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Text(record.date, style: const TextStyle(fontSize: 14)),
              const SizedBox(width: 16),
              Text(record.companyName, style: const TextStyle(fontSize: 16)),
            ],
          ),
          Text(
            '${record.score}分',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

// “查看全部”按钮（保持不变）
class _ViewAllButton extends StatelessWidget {
  const _ViewAllButton();

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => print('查看全部'),
      child: const Padding(
        padding: EdgeInsets.all(4.0),
        child: Text(
          '查看全部 ->',
          style: TextStyle(fontSize: 14, color: Colors.blueAccent),
        ),
      ),
    );
  }
}