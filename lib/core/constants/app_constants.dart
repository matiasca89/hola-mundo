class AppConstants {
  // App info
  static const String appName = 'Expense Tracker';
  static const String appVersion = '1.0.0';

  // Default values
  static const String defaultCurrency = 'UYU';
  static const String defaultLanguage = 'es';

  // Supported currencies
  static const List<String> supportedCurrencies = [
    'USD', // US Dollar
    'EUR', // Euro
    'UYU', // Uruguayan Peso
    'ARS', // Argentine Peso
    'BRL', // Brazilian Real
    'CLP', // Chilean Peso
    'MXN', // Mexican Peso
    'GBP', // British Pound
    'JPY', // Japanese Yen
    'CNY', // Chinese Yuan
  ];

  // Supported locales
  static const List<String> supportedLocales = ['en', 'es'];

  // Date formats
  static const String dateFormat = 'dd/MM/yyyy';
  static const String monthYearFormat = 'MMMM yyyy';
  static const String shortDateFormat = 'dd/MM/yy';

  // Pagination
  static const int transactionsPerPage = 50;

  // Validation
  static const int minPasswordLength = 6;
  static const int maxDescriptionLength = 200;

  // Storage keys
  static const String themeKey = 'theme_mode';
  static const String localeKey = 'locale';
  static const String currencyKey = 'currency';

  // Icon names for categories
  static const List<String> categoryIcons = [
    'restaurant',
    'directions_car',
    'movie',
    'shopping_bag',
    'local_hospital',
    'receipt',
    'attach_money',
    'home',
    'flight',
    'school',
    'fitness_center',
    'pets',
    'sports_soccer',
    'music_note',
    'computer',
    'phone_android',
    'coffee',
    'local_cafe',
    'category',
  ];

  // Chart colors
  static const List<int> chartColors = [
    0xFFFF6B6B, // Red
    0xFF4ECDC4, // Teal
    0xFFFFE66D, // Yellow
    0xFF95E1D3, // Mint
    0xFFFFA07A, // Light Salmon
    0xFF98D8C8, // Turquoise
    0xFFF7DC6F, // Light Yellow
    0xFFBB8FCE, // Purple
    0xFF85C1E2, // Light Blue
    0xFFF8B500, // Orange
  ];
}
