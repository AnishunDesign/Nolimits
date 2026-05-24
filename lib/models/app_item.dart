class AppItem {
  final String id;
  final String name;
  final String icon;      // Emoji или путь к иконке
  final String urlScheme; // Ссылка для открытия
  final String category;
  int order;

  AppItem({
    required this.id,
    required this.name,
    required this.icon,
    required this.urlScheme,
    required this.category,
    this.order = 0,
  });

  // Предустановленные приложения
  static List<AppItem> get defaults => [
    AppItem(
      id: 'deepseek',
      name: 'DeepSeek',
      icon: '🤖',
      urlScheme: 'https://chat.deepseek.com',
      category: 'Нейросети',
      order: 1,
    ),
    AppItem(
      id: 'chatgpt',
      name: 'ChatGPT',
      icon: '🧠',
      urlScheme: 'https://chat.openai.com',
      category: 'Нейросети',
      order: 2,
    ),
    AppItem(
      id: 'telegram',
      name: 'Telegram',
      icon: '📱',
      urlScheme: 'tg://',
      category: 'Мессенджеры',
      order: 3,
    ),
    AppItem(
      id: 'ticktick',
      name: 'TickTick',
      icon: '✅',
      urlScheme: 'ticktick://',
      category: 'Задачи',
      order: 4,
    ),
    AppItem(
      id: 'fatsecret',
      name: 'FatSecret',
      icon: '🥗',
      urlScheme: 'fatsecret://',
      category: 'Здоровье',
      order: 5,
    ),
    AppItem(
      id: 'obsidian',
      name: 'Obsidian',
      icon: '📝',
      urlScheme: 'obsidian://',
      category: 'Заметки',
      order: 6,
    ),
    AppItem(
      id: 'readest',
      name: 'Readest',
      icon: '📚',
      urlScheme: 'readest://',
      category: 'Чтение',
      order: 7,
    ),
    AppItem(
      id: 'keepfinance',
      name: 'KeepFinance',
      icon: '💰',
      urlScheme: 'keepfinance://',
      category: 'Финансы',
      order: 8,
    ),
    AppItem(
      id: 'recorder',
      name: 'Диктофон',
      icon: '🎙️',
      urlScheme: 'recorder://',
      category: 'Инструменты',
      order: 9,
    ),
  ];
}