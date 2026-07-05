// lib/data/providers/history_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/interview_record.dart';
import '../services/history_service.dart';

// 1. 定义 Provider（暴露数据）
final historyProvider = FutureProvider<List<InterviewRecord>>((ref) async {
  final service = HistoryService();
  return await service.fetchHistory();
});

// 2. (可选) 如果后续需要增删改，可以写一个 StateNotifierProvider
// 目前只读的话，FutureProvider 就够了。