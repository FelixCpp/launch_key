import '../data_entities/shortcut_with_application.dart';
import '../domain_models/shortcut.dart';

extension ShortcutWithApplicationEntityToDomain on ShortcutWithApplicationEntity {
  Shortcut toDomain() {
    return .new(
      id: ShortcutId(shortcut.id),
      name: ShortcutName(shortcut.name),
      applicationId: ApplicationId(application.id),
      applicationName: ApplicationName(application.name),
      applicationPath: ApplicationPath(application.path),
      applicationBundleId: ApplicationBundleId(application.bundleId),
      isActive: ShortcutIsActive(shortcut.isActive),
      key: .new(
        letter: shortcut.shortcutLetter,
        isCmd: shortcut.shortcutIsCmd,
        isShift: shortcut.shortcutIsShift,
        isCtrl: shortcut.shortcutIsCtrl,
        isOption: shortcut.shortcutIsOption,
      ),
    );
  }
}
