/// Local persistence (POC: `shared_preferences` behind this interface).
///
/// Holds the client-side state that must survive app restarts — currently
/// just the auth session token. Role/profile are intentionally NOT stored:
/// on launch the session is restored by re-resolving them from the server
/// via the token.
abstract class ILocaldbService {
  /// Opens the backing store. Called once during app startup; the service
  /// is registered in get_it already initialized.
  Future<void> init();

  /// The token minted by the server at the last login, or null when no
  /// session was stored.
  String? get authToken;

  /// Whether a (non-empty) auth token is stored. Does not mean the server
  /// will still accept it — session restore verifies that.
  bool get isAuthenticated;

  /// Persists the auth session after a successful login.
  Future<void> saveAuthSession({required String token});

  /// Drops the stored session (logout / server rejected the token).
  Future<void> clearSession();
}
