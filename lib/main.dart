import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'data/providers/theme_provider.dart';
import 'themes/app_theme.dart';
import 'pages/main_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SharedPreferences.getInstance(); // 提前初始化
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 监听当前主题
    final theme = ref.watch(themeDataProvider);
    final materialThemeMode = ref.watch(themeModeForMaterialApp);

    return MaterialApp(
      title: 'AI面试助手',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: materialThemeMode, // 关键：让 MaterialApp 跟随
      home: const MainPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}