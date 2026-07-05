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

lib/
├── main.dart                         # 入口（不变）
│
├── core/                             # 🔥 1. 只放“死”的配置（主题、路由、常量）
│   ├── constants.dart                # 颜色、间距、图片路径（放一起就行）
│   ├── app_theme.dart                # 亮色/暗色主题
│   └── app_router.dart               # 路由（等页面多了再加，现在可以不写）
│
├── data/                             # 🔥 2. 数据和状态（合并在一起，好找）
│   ├── models/                       # 数据模型（原封不动）
│   │   ├── question.dart
│   │   └── user.dart
│   ├── services/                     # 后端接口（原封不动）
│   │   ├── ai_service.dart
│   │   ├── firestore_service.dart
│   │   └── auth_service.dart
│   └── providers/                    # Riverpod 状态（可以只保留一个文件，或按模块分）
│       ├── question_provider.dart    # 题库状态
│       └── user_provider.dart        # 用户状态
│
├── pages/                            # 🔥 3. 页面文件夹（关键改动在这里）
│   ├── main_page.dart                # 底部导航（壳）
│   │
│   ├── question_bank/                # 题库模块 👇 所有相关东西关在一起
│   │   ├── question_bank_page.dart   # 页面主体
│   │   └── widgets/                  # 👈 只属于题库的组件（如 QuestionCard）
│   │       └── question_card.dart    # 你的题目卡片
│   │
│   ├── interview/                    # AI面试模块 👇
│   │   ├── ai_interview_page.dart
│   │   └── widgets/                  # 👈 只属于面试的组件（如 ChatBubble）
│   │       └── chat_bubble.dart
│   │
│   ├── favorites/                    
│   │   └── favorite_page.dart        # 如果很简单，直接放文件，不用建 widgets 子文件夹
│   │
│   └── profile/                      
│       └── profile_page.dart
│
└── shared/                           # 🔥 4. 真正的全局复用组件（少于3个页面用到就别放这里）
    └── widgets/
        ├── loading_widget.dart       # 加载转圈（每个页面都用）
        └── empty_state.dart          # 空状态占位（列表为空时显示）