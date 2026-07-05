// lib/tabs/all_page.dart
import 'package:flutter/material.dart';

class WidgetPage extends StatelessWidget {
  const WidgetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        '全部内容',
        style: TextStyle(fontSize: 24),
      ),
    );
  }
}