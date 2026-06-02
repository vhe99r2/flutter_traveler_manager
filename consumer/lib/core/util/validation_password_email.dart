import 'package:email_validator/email_validator.dart';
import '../../widgets/intl_phone_field/phone_number.dart' as intl;

String? validatePassword(String? value) {
  String pattern = r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*#?&])[A-Za-z\d@$!%*#?&]{8,}$';
  RegExp regExp = RegExp(pattern);
  if (value == null || value.isEmpty) {
    return 'Password is required';
  } else if (!regExp.hasMatch(value)) {
    return 'Password must be at least 8 characters, include an upper case letter,'
        'a number and a special character';
  }
  return null;
}

String? validateUsername(String? value) {
  RegExp regExp = RegExp(r'^[a-zA-Z0-9@._-]*$');
  if (value == null || value.isEmpty) {
    return 'Username is required';
  } else if (value.length < 3) {
    return 'Username must be at least 3 characters long';
  } else if (value.length > 20) {
    return 'Username must be less than 20 characters long';
  } else if (!regExp.hasMatch(value)) {
    return 'Username can only contain letters, numbers, @, ., _ and -.';
  }
  return null;
}

String? validateEmail(String? value) {
  if (value == null || value.isEmpty) {
    return 'Email is required';
  }
  if (!EmailValidator.validate(value)) {
    return 'Enter a valid email address';
  }
  return null;
}

bool isValidEmailOrPhone(String value) {
  if (value.isEmpty) return false;
  final text = value.trim();

  // Check Email
  if (EmailValidator.validate(text)) return true;

  // Check Global Phone (7-15 digits, optional leading +)
  final phoneRegExp = RegExp(r'^\+?[0-9]{7,15}$');
  if (phoneRegExp.hasMatch(text)) {
    if (text.startsWith('+')) {
      try {
        return intl.PhoneNumber.fromCompleteNumber(completeNumber: text).isValidNumber();
      } catch (e) {
        return true; // Fallback to basic format if country not found but format is valid
      }
    }
    return true; 
  }
  return false;
}
