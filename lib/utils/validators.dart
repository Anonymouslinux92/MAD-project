String? validateName(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'Please enter a name';
  }
  return null;
}

String? validatePhone(String? value) {
  final pattern = RegExp(r'^03\d{2}-?\d{7}$');
  if (value == null || !pattern.hasMatch(value.trim())) {
    return 'Enter a valid number, e.g. 0300-1234567';
  }
  return null;
}
String? validateEmail(String? value) {
  final pattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  if (value == null || !pattern.hasMatch(value.trim())) {
    return 'Enter a valid email address';
  }
  return null;
}

String? validatePassword(String? value) {
  if (value == null || value.length < 6) {
    return 'Password must be at least 6 characters';
  }
  return null;
}

String authErrorMessage(String code) {
  switch (code) {
    case 'invalid-email':
      return 'The email address is not valid';
    case 'invalid-credential':
    case 'wrong-password':
    case 'user-not-found':
      return 'Incorrect email or password';
    case 'email-already-in-use':
      return 'An account already exists with this email';
    case 'weak-password':
      return 'Please choose a stronger password';
    case 'network-request-failed':
      return 'Please check your internet connection';
    default:
      return 'Something went wrong. Please try again';
  }
}