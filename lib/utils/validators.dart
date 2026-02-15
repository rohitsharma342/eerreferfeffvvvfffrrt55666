class Validators {
  static String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Name is required';
    }
    if (value.trim().length < 2) {
      return 'Name must be at least 2 characters';
    }
    return null;
  }

  static String? validateAddress(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Address is required';
    }
    if (value.trim().length < 5) {
      return 'Please enter a valid address';
    }
    return null;
  }

  static String? validateCity(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'City is required';
    }
    return null;
  }

  static String? validateZip(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'ZIP is required';
    }
    if (value.trim().length < 4) {
      return 'Invalid ZIP';
    }
    return null;
  }

  static String? validateCountry(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Country is required';
    }
    return null;
  }

  static String? validateCardNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Card number is required';
    }
    final cleanValue = value.replaceAll(' ', '');
    if (cleanValue.length != 16) {
      return 'Card number must be 16 digits';
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(cleanValue)) {
      return 'Invalid card number';
    }
    return null;
  }

  static String? validateExpiry(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Expiry is required';
    }
    final cleanValue = value.replaceAll('/', '');
    if (cleanValue.length != 4) {
      return 'Invalid format';
    }
    final month = int.tryParse(cleanValue.substring(0, 2));
    final year = int.tryParse(cleanValue.substring(2, 4));
    if (month == null || month < 1 || month > 12) {
      return 'Invalid month';
    }
    if (year == null) {
      return 'Invalid year';
    }
    final now = DateTime.now();
    final currentYear = now.year % 100;
    if (year < currentYear || (year == currentYear && month < now.month)) {
      return 'Card expired';
    }
    return null;
  }

  static String? validateCVV(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'CVV required';
    }
    if (value.length != 3) {
      return 'Invalid CVV';
    }
    if (!RegExp(r'^[0-9]+$').hasMatch(value)) {
      return 'Invalid CVV';
    }
    return null;
  }
}