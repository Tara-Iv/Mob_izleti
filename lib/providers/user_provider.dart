import 'package:flutter/material.dart';
import 'package:easy_trip/consts/dummy_data.dart';
import 'package:easy_trip/models/user_model.dart';
import 'package:uuid/uuid.dart';

class UserProvider with ChangeNotifier {
  final List<UserModel> _users = DummyData.users
      .map((json) => UserModel.fromJson(json))
      .toList();

  UserModel? _currentUser;

  UserModel? get getUser {
    return _currentUser;
  }

  bool get isLoggedIn => _currentUser != null;

  bool get isAdmin => _currentUser?.isAdmin ?? false;

  List<UserModel> get getUsers {
    return _users;
  }

  UserModel? findByUserId(String userId) {
    if (_users.where((element) => element.id == userId).isEmpty) {
      return null;
    }
    return _users.firstWhere((element) => element.id == userId);
  }

  UserModel? _findByEmail(String email) {
    final String search = email.trim().toLowerCase();
    if (_users.where((user) => user.email.toLowerCase() == search).isEmpty) {
      return null;
    }
    return _users.firstWhere((user) => user.email.toLowerCase() == search);
  }

  String? login({required String email, required String password}) {
    final UserModel? user = _findByEmail(email);
    if (user == null || user.password != password) {
      return "Pogrešan email ili lozinka";
    }
    _currentUser = user;
    notifyListeners();
    return null;
  }

  String? register({
    required String name,
    required String email,
    required String password,
  }) {
    if (_findByEmail(email) != null) {
      return "Korisnik već postoji";
    }
    final UserModel user = UserModel(
      id: const Uuid().v4(),
      name: name.trim(),
      email: email.trim(),
      password: password,
    );
    _users.add(user);
    _currentUser = user;
    notifyListeners();
    return null;
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  String? updateProfile({
    required String name,
    required String email,
    required String password,
  }) {
    if (_currentUser == null) return "Korisnik nije pronađen";
    final UserModel? sameEmail = _findByEmail(email);
    if (sameEmail != null && sameEmail.id != _currentUser!.id) {
      return "Korisnik već postoji";
    }
    final UserModel updated = _currentUser!.copyWith(
      name: name.trim(),
      email: email.trim(),
      password: password.isEmpty ? null : password,
    );
    _replaceUser(updated);
    return null;
  }

  String? updateUser({
    required String userId,
    required String name,
    required String email,
    required bool isAdmin,
  }) {
    final UserModel? user = findByUserId(userId);
    if (user == null) return "Korisnik nije pronađen";
    final UserModel? sameEmail = _findByEmail(email);
    if (sameEmail != null && sameEmail.id != userId) {
      return "Korisnik već postoji";
    }
    _replaceUser(
      user.copyWith(name: name.trim(), email: email.trim(), isAdmin: isAdmin),
    );
    return null;
  }

  String? deleteUser({required String userId}) {
    final UserModel? user = findByUserId(userId);
    if (user == null) return "Korisnik nije pronađen";
    if (user.isAdmin) return "Ne možeš obrisati admin korisnika";
    _users.removeWhere((element) => element.id == userId);
    notifyListeners();
    return null;
  }

  void _replaceUser(UserModel updated) {
    final int index = _users.indexWhere((user) => user.id == updated.id);
    if (index >= 0) _users[index] = updated;
    if (_currentUser?.id == updated.id) _currentUser = updated;
    notifyListeners();
  }
}