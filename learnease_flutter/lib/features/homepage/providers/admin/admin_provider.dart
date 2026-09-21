import 'package:learnease_flutter/core/utils/safe_value_notifier.dart';
import 'package:learnease_client/learnease_client.dart';

import '../../services/i_admin_service.dart';
import 'admin_provider_state.dart';

export 'admin_provider_state.dart';

/// Admin console state: settings, users, audit trail, review queue, grants.
///
/// dey_chop provider convention: ValueNotifier + freezed state.
/// POC placeholder actor until auth supplies the real admin profile.
class AdminProvider extends SafeValueNotifier<AdminProviderState> {
  final IAdminService _service;

  AdminProvider(this._service) : super(const AdminProviderState());

  /// Identity stamped on audit entries until auth lands.
  static const actorIdentity = 'admin';

  bool get loading => value.loading;
  String? get error => value.error;
  PlatformSettings? get settings => value.settings;
  List<ManagedUser> get users => value.users;
  List<AuditLogEntry> get audit => value.audit;
  List<TutorApplication> get queue => value.queue;
  List<SubAgentGrant> get grants => value.grants;

  void _update(AdminProviderState Function(AdminProviderState) cb) =>
      update(cb);

  Future<void> loadAll() async {
    _update((s) => s.copyWith(loading: true, error: null));
    try {
      final settings = await _service.getSettings();
      final users = await _service.listUsers();
      final audit = await _service.listAuditLog();
      final queue = await _service.reviewQueue(status: 'pending');
      _update(
        (s) => s.copyWith(
          settings: settings,
          users: users.items,
          audit: audit,
          queue: queue,
          loading: false,
        ),
      );
    } catch (e) {
      _update((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  Future<void> saveSettings(PlatformSettings settings) async {
    final saved = await _service.updateSettings(actorIdentity, settings);
    _update((s) => s.copyWith(settings: saved));
  }

  Future<void> setUserStatus(String identity, UserStatus status) async {
    await _service.setUserStatus(actorIdentity, identity, status);
    await loadUsers();
  }

  Future<void> loadUsers() async {
    try {
      final res = await _service.listUsers();
      _update((s) => s.copyWith(users: res.items, error: null));
    } catch (e) {
      _update((s) => s.copyWith(error: '$e'));
    }
  }

  Future<void> approveApplication(String id) async {
    await _service.approveApplication(actorIdentity, id);
    final queue = await _service.reviewQueue(status: 'pending');
    _update((s) => s.copyWith(queue: queue));
  }

  Future<void> rejectApplication(String id) async {
    await _service.rejectApplication(actorIdentity, id);
    final queue = await _service.reviewQueue(status: 'pending');
    _update((s) => s.copyWith(queue: queue));
  }
}
