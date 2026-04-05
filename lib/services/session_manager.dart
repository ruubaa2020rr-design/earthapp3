import '../data/models/user_model.dart';

/// Simple session manager to hold the current user state.
///
/// In a production app this would use a proper state management solution
/// (Provider, Riverpod, BLoC, etc.). For now this singleton is enough
/// to coordinate account-type-aware navigation across the app.
///
/// When you integrate with the backend, replace the mock calls in screen
/// code with calls to the repository through this manager, or replace
/// this entirely with a state-management solution.
class SessionManager {
  SessionManager._();
  static final SessionManager instance = SessionManager._();

  UserModel? _currentUser;

  UserModel? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  bool get isBeneficiary =>
      _currentUser?.accountType == AccountType.beneficiary;

  /// Name shown in greeting headers.
  String get displayName => _currentUser?.firstName ?? 'User';

  void setUser(UserModel user) {
    _currentUser = user;
  }

  void clear() {
    _currentUser = null;
  }
}
