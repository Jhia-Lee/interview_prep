# interview_prep

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

interview_prep/                      # 项目根目录
├── lib/
│   ├── main.dart                    # 入口文件
│   ├── models/                      # 数据模型
│   │   ├── question.dart            # 题目模型
│   │   └── user.dart                # 用户模型
│   ├── services/                    # 服务层
│   │   ├── ai_service.dart          # AI接口服务（已写好）
│   │   ├── firestore_service.dart   # Firestore数据库服务
│   │   └── auth_service.dart        # 用户认证服务
│   ├── providers/                   # 状态管理
│   │   └── app_provider.dart        # Riverpod全局状态
│   ├── pages/                       # 页面
│   │   ├── main_page.dart           # 底部导航主页面
│   │   ├── question_bank_page.dart  # 题库页面
│   │   ├── ai_interview_page.dart   # AI面试页面
│   │   ├── favorite_page.dart       # 收藏页面
│   │   └── profile_page.dart        # 个人中心页面
│   └── widgets/                     # 可复用组件
│       ├── question_card.dart       # 题目卡片
│       ├── chat_bubble.dart         # 聊天气泡
│       └── loading_widget.dart      # 加载组件
├── assets/                          # 资源文件
│   └── images/                      # 图片
├── pubspec.yaml                     # 依赖配置
└── README.md                        # 项目说明