// lib/data/models/interview_record.dart

class InterviewRecord {
  final String id;          // 唯一标识（方便删除或修改）
  final String companyName; // 公司名称
  final String date;        // 面试日期（建议用 String 存 '2023-09-01'，或 DateTime）
  final int score;          // 得分（用 int 方便排序和计算）

  InterviewRecord({
    required this.id,
    required this.companyName,
    required this.date,
    required this.score,
  });

  // 1. 转成 Map（用于存入 Firestore 或本地数据库）
  Map<String, dynamic> toJson() => {
        'id': id,
        'companyName': companyName,
        'date': date,
        'score': score,
      };

  // 2. 从 Map 读取（用于从 Firestore 或本地数据库读取）
  factory InterviewRecord.fromJson(Map<String, dynamic> json) => InterviewRecord(
        id: json['id'],
        companyName: json['companyName'],
        date: json['date'],
        score: json['score'],
      );
}