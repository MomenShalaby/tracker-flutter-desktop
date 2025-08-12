import 'dart:math';

class ValidationUtils {
  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  static bool isValidProjectName(String name) {
    return name.trim().length >= 2 && name.trim().length <= 50;
  }

  static bool isValidDescription(String description) {
    return description.trim().length <= 500;
  }

  static bool isValidHourlyRate(double? rate) {
    return rate == null || (rate >= 0 && rate <= 10000);
  }

  static bool isValidScreenshotInterval(int interval) {
    return interval >= 1 && interval <= 60;
  }

  static bool isValidIdleThreshold(int threshold) {
    return threshold >= 1 && threshold <= 30;
  }

  static String? validateProjectName(String? name) {
    if (name == null || name.trim().isEmpty) {
      return 'Project name is required';
    }
    
    if (name.trim().length < 2) {
      return 'Project name must be at least 2 characters';
    }
    
    if (name.trim().length > 50) {
      return 'Project name cannot exceed 50 characters';
    }
    
    return null;
  }

  static String? validateDescription(String? description) {
    if (description != null && description.trim().length > 500) {
      return 'Description cannot exceed 500 characters';
    }
    
    return null;
  }

  static String? validateHourlyRate(String? rate) {
    if (rate == null || rate.trim().isEmpty) {
      return null; // Optional field
    }
    
    final doubleRate = double.tryParse(rate);
    if (doubleRate == null) {
      return 'Please enter a valid number';
    }
    
    if (doubleRate < 0) {
      return 'Hourly rate cannot be negative';
    }
    
    if (doubleRate > 10000) {
      return 'Hourly rate seems too high';
    }
    
    return null;
  }
}

class StringUtils {
  static String generateId() {
    return DateTime.now().millisecondsSinceEpoch.toString() +
        Random().nextInt(1000).toString();
  }

  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  static String truncate(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  static String getInitials(String name) {
    if (name.isEmpty) return '';
    
    final words = name.trim().split(' ');
    if (words.length == 1) {
      return words[0][0].toUpperCase();
    }
    
    return '${words[0][0]}${words[1][0]}'.toUpperCase();
  }

  static bool containsIgnoreCase(String text, String query) {
    return text.toLowerCase().contains(query.toLowerCase());
  }
}
