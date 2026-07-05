import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../themes/app_theme.dart';

// 主题模式枚举
enum ThemeModeOption {
  light,
  dark,
  system,
}

// 这个 Provider 存当前选中的模式（light/dark/system）
final themeModeProvider = StateNotifierProvider<ThemeNotifier, ThemeModeOption>((ref) {
  return ThemeNotifier();
});

// 这个 Provider 存当前实际要用的 ThemeData
final themeDataProvider = Provider<ThemeData>((ref) {
  final mode = ref.watch(themeModeProvider);
  switch (mode) {
    case ThemeModeOption.dark:
      return AppTheme.dark;
    case ThemeModeOption.system:
      // 跟随系统
      final brightness = WidgetsBinding.instance.window.platformBrightness;
      return brightness == Brightness.dark ? AppTheme.dark : AppTheme.light;
    default:
      return AppTheme.light;
  }
});

// 这个 Provider 存 ThemeMode（用于 MaterialApp 的 themeMode 参数）
final themeModeForMaterialApp = Provider<ThemeMode>((ref) {
  final mode = ref.watch(themeModeProvider);
  switch (mode) {
    case ThemeModeOption.dark:
      return ThemeMode.dark;
    case ThemeModeOption.system:
      return ThemeMode.system;
    default:
      return ThemeMode.light;
  }
});

// ========== Notifier（核心逻辑） ==========

class ThemeNotifier extends StateNotifier<ThemeModeOption> {
  ThemeNotifier() : super(ThemeModeOption.system) {
    _loadFromStorage(); // 启动时读取保存的偏好
  }

  // 切换主题
  Future<void> setTheme(ThemeModeOption mode) async {
    state = mode;
    await _saveToStorage(mode);
  }

  // 保存到本地
  Future<void> _saveToStorage(ThemeModeOption mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('theme_mode', mode.name);
  }

  // 从本地读取
  Future<void> _loadFromStorage() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('theme_mode');
    if (saved != null) {
      try {
        state = ThemeModeOption.values.firstWhere(
          (e) => e.name == saved,
          orElse: () => ThemeModeOption.system,
        );
      } catch (_) {
        state = ThemeModeOption.system;
      }
    }
  }
}