import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../data/providers/theme_provider.dart';

class ThemeSwitcher extends ConsumerWidget {
  const ThemeSwitcher({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentMode = ref.watch(themeModeProvider);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: Row(
          children: [
            const SizedBox(width: 18),
            const Text('主题模式'),
            const Spacer(),
            DropdownButton<ThemeModeOption>(
              value: currentMode,
              items: const [
                DropdownMenuItem(
                  value: ThemeModeOption.light,
                  child: Text('浅色'),
                ),
                DropdownMenuItem(
                  value: ThemeModeOption.dark,
                  child: Text('深色'),
                ),
                DropdownMenuItem(
                  value: ThemeModeOption.system,
                  child: Text('跟随系统'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  ref.read(themeModeProvider.notifier).setTheme(value);
                }
              },
            ),
            const SizedBox(width: 20),
          ],
        ),
      ),
    );
  }
}
