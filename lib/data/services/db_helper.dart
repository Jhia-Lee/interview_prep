import 'package:sqflite/sqflite.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart';
import 'dart:io';
import 'dart:convert';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  // 获取数据库实例
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // 初始化数据库
  Future<Database> _initDatabase() async {
    final directory = await getApplicationDocumentsDirectory();
    final path = join(directory.path, 'interview_prep.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  // 创建表
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE cached_questions (
        id TEXT PRIMARY KEY,
        title TEXT,
        options TEXT,
        answer TEXT,
        category TEXT,
        difficulty INTEGER,
        updated_at INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE favorites (
        id TEXT PRIMARY KEY,
        question_id TEXT,
        added_at INTEGER,
        synced INTEGER DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE wrong_questions (
        id TEXT PRIMARY KEY,
        question_id TEXT,
        wrong_at INTEGER,
        synced INTEGER DEFAULT 0
      )
    ''');

    await db.execute('''
      CREATE TABLE interview_history (
        id TEXT PRIMARY KEY,
        questions TEXT,
        scores TEXT,
        average_score INTEGER,
        created_at INTEGER
      )
    ''');
  }

  // ==================== 题库缓存 ====================

  // 保存题目列表到本地
  Future<void> cacheQuestions(List<Map<String, dynamic>> questions) async {
    final db = await database;
    final batch = db.batch();

    for (var q in questions) {
      batch.insert(
        'cached_questions',
        {
          'id': q['id'],
          'title': q['title'],
          'options': jsonEncode(q['options'] ?? []),
          'answer': q['answer'],
          'category': q['category'] ?? '未分类',
          'difficulty': q['difficulty'] ?? 1,
          'updated_at': DateTime.now().millisecondsSinceEpoch,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }

    await batch.commit(noResult: true);
  }

  // 获取本地所有题目
  Future<List<Map<String, dynamic>>> getLocalQuestions() async {
    final db = await database;
    final result = await db.query('cached_questions');
    return result.map((row) {
      row['options'] = jsonDecode(row['options'] as String);
      return row;
    }).toList();
  }

  // 获取题目总数
  Future<int> getQuestionCount() async {
    final db = await database;
    final result = await db.rawQuery('SELECT COUNT(*) as count FROM cached_questions');
    return result.first['count'] as int;
  }

  // 清空题库缓存（用于全量更新）
  Future<void> clearQuestions() async {
    final db = await database;
    await db.delete('cached_questions');
  }

  // ==================== 收藏 ====================

  // 添加收藏
  Future<void> addFavorite(String questionId) async {
    final db = await database;
    await db.insert(
      'favorites',
      {
        'id': 'fav_${DateTime.now().millisecondsSinceEpoch}',
        'question_id': questionId,
        'added_at': DateTime.now().millisecondsSinceEpoch,
        'synced': 0,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // 取消收藏
  Future<void> removeFavorite(String questionId) async {
    final db = await database;
    await db.delete(
      'favorites',
      where: 'question_id = ?',
      whereArgs: [questionId],
    );
  }

  // 获取所有收藏的题目ID
  Future<List<String>> getFavoriteIds() async {
    final db = await database;
    final result = await db.query('favorites');
    return result.map((row) => row['question_id'] as String).toList();
  }

  // 判断是否已收藏
  Future<bool> isFavorite(String questionId) async {
    final db = await database;
    final result = await db.query(
      'favorites',
      where: 'question_id = ?',
      whereArgs: [questionId],
    );
    return result.isNotEmpty;
  }

  // 获取未同步的收藏（用于网络恢复后同步）
  Future<List<Map<String, dynamic>>> getUnsyncedFavorites() async {
    final db = await database;
    return await db.query(
      'favorites',
      where: 'synced = 0',
    );
  }

  // 标记收藏已同步
  Future<void> markFavoriteSynced(String id) async {
    final db = await database;
    await db.update(
      'favorites',
      {'synced': 1},
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // ==================== 错题本 ====================

  // 加入错题本
  Future<void> addWrongQuestion(String questionId) async {
    final db = await database;
    await db.insert(
      'wrong_questions',
      {
        'id': 'wrong_${DateTime.now().millisecondsSinceEpoch}',
        'question_id': questionId,
        'wrong_at': DateTime.now().millisecondsSinceEpoch,
        'synced': 0,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // 获取错题ID列表
  Future<List<String>> getWrongQuestionIds() async {
    final db = await database;
    final result = await db.query('wrong_questions');
    return result.map((row) => row['question_id'] as String).toList();
  }

  // 从错题本移除
  Future<void> removeWrongQuestion(String questionId) async {
    final db = await database;
    await db.delete(
      'wrong_questions',
      where: 'question_id = ?',
      whereArgs: [questionId],
    );
  }

  // ==================== 面试历史 ====================

  // 保存面试记录
  Future<void> saveInterviewHistory({
    required List<String> questions,
    required List<int> scores,
    required int averageScore,
  }) async {
    final db = await database;
    await db.insert(
      'interview_history',
      {
        'id': 'history_${DateTime.now().millisecondsSinceEpoch}',
        'questions': jsonEncode(questions),
        'scores': jsonEncode(scores),
        'average_score': averageScore,
        'created_at': DateTime.now().millisecondsSinceEpoch,
      },
    );
  }

  // 获取最近的历史记录（最多20条）
  Future<List<Map<String, dynamic>>> getRecentHistory({int limit = 20}) async {
    final db = await database;
    final result = await db.query(
      'interview_history',
      orderBy: 'created_at DESC',
      limit: limit,
    );
    return result.map((row) {
      row['questions'] = jsonDecode(row['questions'] as String);
      row['scores'] = jsonDecode(row['scores'] as String);
      return row;
    }).toList();
  }

  // ==================== 工具方法 ====================

  // 清空所有数据
  Future<void> clearAll() async {
    final db = await database;
    await db.delete('cached_questions');
    await db.delete('favorites');
    await db.delete('wrong_questions');
    await db.delete('interview_history');
  }
}