String? validatePassword(String? value) {
  String pattern =
      r'^(?=.*[A-Za-z])(?=.*\d)(?=.*[@$!%*#?&.])[A-Za-z\d@$!%*#?&.]{8,}$';
  RegExp regExp = RegExp(pattern);
  if (value == null || value.isEmpty) {
    return 'Password is required';
  } else if (!regExp.hasMatch(value)) {
    return 'Password must be at least 8 characters, include an upper case letter,'
        'a number and a special character';
  }
  return null;
}

String? validateEmail(String? value) {
  const pattern = r"(?:[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'"
      r'*+/=?^_`{|}~-]+)*|"(?:[\x01-\x08\x0b\x0c\x0e-\x1f\x21\x23-\x5b\x5d-'
      r'\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])*")@(?:(?:[a-z0-9](?:[a-z0-9-]*'
      r'[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?|\[(?:(?:(2(5[0-5]|[0-4]'
      r'[0-9])|1[0-9][0-9]|[1-9]?[0-9]))\.){3}(?:(2(5[0-5]|[0-4][0-9])|1[0-9]'
      r'[0-9]|[1-9]?[0-9])|[a-z0-9-]*[a-z0-9]:(?:[\x01-\x08\x0b\x0c\x0e-\x1f\'
      r'x21-\x5a\x53-\x7f]|\\[\x01-\x09\x0b\x0c\x0e-\x7f])+)\])';
  final regex = RegExp(pattern);

  return value!.isEmpty || !regex.hasMatch(value)
      ? 'Enter a valid email address'
      : null;
}

String? validateWebsite(String? url) {
  String pattern = r'((http|https):\/\/)?(www\.)?'
      r'[a-zA-Z0-9@:%._\+~#?&//=]'
      r'{2,256}\.[a-z]'
      r'{2,6}\b([-a-zA-Z0-9@:%'
      r'._\+~#?&//=]*)';
  RegExp regExp = RegExp(pattern);
  return url!.isEmpty || !regExp.hasMatch(url)
      ? 'Enter a valid website link'
      : null;
}
