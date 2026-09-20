import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';

/// A [ValueNotifier] whose [update] applies state changes safely.
///
/// When called during the build/layout phase — e.g. a page calls
/// `provider.loadX()` from `initState` — it defers the notification to a
/// post-frame callback instead of calling `notifyListeners()` while the
/// framework is building. Without this, an app-wide provider notifies its
/// dependents mid-build and Flutter throws
/// "setState() or markNeedsBuild() called during build".
///
/// The update is computed lazily at apply time, so sequential updates compose
/// correctly.
class SafeValueNotifier<T> extends ValueNotifier<T> {
  SafeValueNotifier(super.value);

  /// Applies [update] to the current value, deferring to after the current
  /// frame when in the persistent-callbacks phase (build / layout / paint).
  void update(T Function(T current) update) {
    void apply() => value = update(value);
    if (SchedulerBinding.instance.schedulerPhase ==
        SchedulerPhase.persistentCallbacks) {
      SchedulerBinding.instance.addPostFrameCallback((_) => apply());
    } else {
      apply();
    }
  }
}
