import 'package:flutter/material.dart';

class SearchBox extends StatelessWidget {
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final String? hintText;
  final VoidCallback? onFilterPressed;

  const SearchBox({
    Key? key,
    this.controller,
    this.onChanged,
    this.hintText = '搜索题目',
    this.onFilterPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48, // 固定高度
      margin: const EdgeInsets.symmetric(horizontal: 16), // 左右间距
      decoration: BoxDecoration(
        color: Colors.white, // 背景色，可以和页面背景区分
        borderRadius: BorderRadius.circular(50), // 圆角胶囊
        border: Border.all(color: Colors.grey.shade300), // 边框
      ),
      child: Row(
        children: [
          // 1. 左侧搜索图标
          const Padding(
            padding: EdgeInsets.only(left: 16),
            child: Icon(Icons.search, color: Colors.grey, size: 20),
          ),

          // 2. 输入框（占满剩余宽度）
          Expanded(
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              decoration: const InputDecoration(
                hintText: '搜索题目',
                border: InputBorder.none, // 去掉输入框自己的边框
                contentPadding: EdgeInsets.symmetric(horizontal: 12),
              ),
              style: const TextStyle(fontSize: 14),
            ),
          ),

          // 3. 右侧筛选按钮（文字）
          // if (onFilterPressed != null)
          Padding(
            padding: const EdgeInsets.only(right: 4),
            child: TextButton(
              onPressed: onFilterPressed,
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).primaryColor,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text(
                '筛选',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
