import 'package:flutter/material.dart';

class QuestionCard extends StatelessWidget {
  // 定义需要传入的数据字段（final 确保不可变）
  final String title;
  final String description;
  final VoidCallback? onTap; // 可选的点击回调

  // 构造方法，必传参数用 required 标记
  const QuestionCard({
    super.key,
    required this.title,
    required this.description,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        // 如果传入 onTap，则卡片可点击
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title, // 使用传入的标题
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(description), // 使用传入的描述
            ],
          ),
        ),
      ),
    );
  }
}