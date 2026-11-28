import 'package:flutter/material.dart';
import '../data/static_data.dart';
import '../models/book.dart';
import '../models/user.dart';

/// Central in-memory state store for the Book Store app.
class AppState extends ChangeNotifier {
  AppState() {
    _users.addAll(StaticData.demoUsers);
    // Set demo user as initial user so screens work directly if needed
    _currentUser = _users.first;
  }

  final List<User> _users = [];
  User? _currentUser;
  final Map<String, List<Book>> _likedBooksByUser = {};

  List<User> get users => List.unmodifiable(_users);
  User? get currentUser => _currentUser;
  List<Book> get likedBooks {
    final user = _currentUser;
    if (user == null) return const [];
    return List.unmodifiable(_likedBooksByUser[user.email.toLowerCase()] ?? []);
  }

  /// Authenticate with email and password.
  bool login(String email, String password) {
    final trimmedEmail = email.trim().toLowerCase();
    final matchIndex = _users.indexWhere(
      (u) => u.email.toLowerCase() == trimmedEmail && u.password == password,
    );

    if (matchIndex != -1) {
      _currentUser = _users[matchIndex];
      notifyListeners();
      return true;
    }
    return false;
  }

  /// Register a new account and log in.
  User register(String email, String password) {
    final trimmedEmail = email.trim();
    final defaultName = trimmedEmail.contains('@')
        ? trimmedEmail.split('@').first
        : trimmedEmail;

    final newUser = User(
      name: defaultName,
      email: trimmedEmail,
      password: password,
      gender: 'Other',
      phone: '',
      imagePath: StaticData.availableAvatars.first,
    );

    _users.add(newUser);
    _currentUser = newUser;
    notifyListeners();
    return newUser;
  }

  /// Update the current logged-in user profile.
  void updateProfile({
    String? name,
    String? imagePath,
    String? gender,
    String? phone,
  }) {
    if (_currentUser == null) return;

    final updated = _currentUser!.copyWith(
      name: name,
      imagePath: imagePath,
      gender: gender,
      phone: phone,
    );

    final idx = _users.indexWhere((u) => u.email == _currentUser!.email);
    if (idx != -1) {
      _users[idx] = updated;
    }
    _currentUser = updated;
    notifyListeners();
  }

  /// Toggle like status for a book.
  void toggleLike(Book book) {
    final user = _currentUser;
    if (user == null) {
      throw StateError('Cannot like a book without a signed-in user.');
    }
    final likedBooks =
        _likedBooksByUser.putIfAbsent(user.email.toLowerCase(), () => []);
    final idx = likedBooks.indexWhere((b) => b.id == book.id);
    if (idx != -1) {
      likedBooks.removeAt(idx);
    } else {
      likedBooks.add(book);
    }
    notifyListeners();
  }

  /// Check whether a book is liked.
  bool isLiked(Book book) {
    return likedBooks.any((b) => b.id == book.id);
  }

  /// Sign out current user.
  void signOut() {
    _currentUser = null;
    notifyListeners();
  }
}

/// InheritedNotifier wrapper providing easy zero-dependency access to [AppState].
class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState appState,
    required super.child,
  }) : super(notifier: appState);

  /// Access the nearest [AppState] and register for rebuilds.
  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'No AppStateScope found in context');
    return scope!.notifier!;
  }
}
