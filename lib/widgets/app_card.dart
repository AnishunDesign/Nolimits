import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/app_item.dart';

class AppCard extends StatelessWidget {
  final AppItem app;

  const AppCard({super.key, required this.app});

  Future<void> _launchApp() async {
    final Uri url = Uri.parse(app.urlScheme);
    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url);
      } else {
        // Если схема не работает, пробуем открыть в браузере (для веб-приложений)
        final Uri webUrl = Uri.parse(app.urlScheme);
        if (await canLaunchUrl(webUrl)) {
          await launchUrl(webUrl);
        }
      }
    } catch (e) {
      debugPrint('Ошибка открытия ${app.name}: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: _launchApp,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(app.icon, style: const TextStyle(fontSize: 40)),
              const SizedBox(height: 8),
              Text(
                app.name,
                style: const TextStyle(fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}