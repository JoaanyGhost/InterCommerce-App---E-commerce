import 'package:intl/intl.dart';

class Formatters {
  // Currency Formatter
  static String currency(double amount, {String symbol = '\$'}) {
    final formatter = NumberFormat.currency(symbol: symbol, decimalDigits: 2);
    return formatter.format(amount);
  }

  // Compact Currency (e.g., $1.5K, $2.3M)
  static String compactCurrency(double amount, {String symbol = '\$'}) {
    final formatter = NumberFormat.compactCurrency(
      symbol: symbol,
      decimalDigits: 1,
    );
    return formatter.format(amount);
  }

  // Number with thousand separators
  static String number(num value) {
    final formatter = NumberFormat('#,###');
    return formatter.format(value);
  }

  // Percentage
  static String percentage(double value, {int decimals = 0}) {
    return '${(value * 100).toStringAsFixed(decimals)}%';
  }

  // Date Formats
  static String date(DateTime date) {
    return DateFormat('dd/MM/yyyy').format(date);
  }

  static String dateTime(DateTime dateTime) {
    return DateFormat('dd/MM/yyyy HH:mm').format(dateTime);
  }

  static String time(DateTime time) {
    return DateFormat('HH:mm').format(time);
  }

  static String monthYear(DateTime date) {
    return DateFormat('MMMM yyyy', 'es').format(date);
  }

  // Relative Time (e.g., "hace 2 horas", "ayer")
  static String relativeTime(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inDays > 365) {
      final years = (difference.inDays / 365).floor();
      return 'hace ${years} ${years == 1 ? 'año' : 'años'}';
    } else if (difference.inDays > 30) {
      final months = (difference.inDays / 30).floor();
      return 'hace ${months} ${months == 1 ? 'mes' : 'meses'}';
    } else if (difference.inDays > 0) {
      return difference.inDays == 1 ? 'ayer' : 'hace ${difference.inDays} días';
    } else if (difference.inHours > 0) {
      return 'hace ${difference.inHours} ${difference.inHours == 1 ? 'hora' : 'horas'}';
    } else if (difference.inMinutes > 0) {
      return 'hace ${difference.inMinutes} ${difference.inMinutes == 1 ? 'minuto' : 'minutos'}';
    } else {
      return 'justo ahora';
    }
  }

  // File Size
  static String fileSize(int bytes) {
    if (bytes < 1024) return '$bytes B';
    if (bytes < 1024 * 1024) {
      return '${(bytes / 1024).toStringAsFixed(1)} KB';
    }
    if (bytes < 1024 * 1024 * 1024) {
      return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(bytes / (1024 * 1024 * 1024)).toStringAsFixed(1)} GB';
  }

  // Rating (e.g., 4.5 → "4.5★")
  static String rating(double rating, {int decimals = 1}) {
    return '${rating.toStringAsFixed(decimals)}★';
  }
}
