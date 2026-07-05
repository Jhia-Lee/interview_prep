class Question {
  final String title;
  // final String description;
  final String category; // 可选字段，比如分类
  final String difficulty; // 可选字段，比如难度
  final String? createtime; // 可选字段，比如分类
  // final String? category; // 可选字段，比如分类

  Question({
    required this.title,
    // required this.description,
    required this.category,
    required this.difficulty,
    this.createtime,
  });
}
