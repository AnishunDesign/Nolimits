import 'package:flutter/material.dart';
import '../models/app_item.dart';
import '../widgets/app_card.dart';

class LauncherScreen extends StatefulWidget {
  const LauncherScreen({super.key});

  @override
  State<LauncherScreen> createState() => _LauncherScreenState();
}

class _LauncherScreenState extends State<LauncherScreen> {
  List<AppItem> apps = [];

  @override
  void initState() {
    super.initState();
    _loadApps();
  }

  void _loadApps() {
    // Пока загружаем стандартный список
    // Позже добавим сохранение настроек пользователя
    setState(() {
      apps = AppItem.defaults;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('No Limits Hub'),
        centerTitle: true,
        backgroundColor: Colors.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Приветствие
            Text(
              'Быстрый доступ',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Ваши любимые инструменты в одном месте',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),
            // Сетка приложений
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,  // 3 колонки
                  childAspectRatio: 0.8,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: apps.length,
                itemBuilder: (context, index) {
                  return AppCard(app: apps[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}