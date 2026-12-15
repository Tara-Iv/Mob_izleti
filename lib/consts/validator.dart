class MyValidators {
  static String? displayNamevalidator(String? displayName) {
    if (displayName == null || displayName.isEmpty) {
      return 'Unesite ime i prezime';
    }
    if (displayName.length < 3 || displayName.length > 30) {
      return 'Ime mora imati između 3 i 30 karaktera';
    }
    return null;
  }

  static String? emailValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Unesite email adresu';
    }
    if (!RegExp(r'\b[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}\b')
        .hasMatch(value)) {
      return 'Unesite ispravnu email adresu';
    }
    return null;
  }

  static String? passwordValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Unesite lozinku';
    }
    if (value.length < 6) {
      return 'Lozinka mora imati najmanje 6 karaktera';
    }
    return null;
  }

  static String? repeatPasswordValidator({String? value, String? password}) {
    if (value != password) {
      return 'Lozinke se ne poklapaju';
    }
    return null;
  }

  static String? phoneValidator(String? value) {
    if (value == null || value.isEmpty) {
      return 'Unesite kontakt telefon';
    }
    if (!RegExp(r'^\+?[0-9 /-]{6,15}$').hasMatch(value)) {
      return 'Unesite ispravan broj telefona';
    }
    return null;
  }
}