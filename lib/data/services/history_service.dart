// lib/data/services/history_service.dart
import '../models/interview_record.dart';

class HistoryService {
  // 模拟从服务器或本地数据库获取数据
  Future<List<InterviewRecord>> fetchHistory() async {
    // 模拟网络延迟
    await Future.delayed(const Duration(milliseconds: 500));

    // 这里硬编码几条测试数据（未来替换成 Firestore 查询）
    return [
      InterviewRecord(
        id: '1',
        companyName: '字节跳动',
        date: '2024-12-01',
        score: 85,
      ),
      InterviewRecord(
        id: '2',
        companyName: '阿里巴巴',
        date: '2024-11-20',
        score: 92,
      ),
      InterviewRecord(
        id: '3',
        companyName: '腾讯',
        date: '2024-11-05',
        score: 78,
      ),
    ];
  }

  // 未来可以添加 addHistory, deleteHistory 等方法
}