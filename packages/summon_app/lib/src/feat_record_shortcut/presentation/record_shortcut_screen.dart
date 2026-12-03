import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../design/summon_animated_reveal.dart';
import '../../design/summon_back_button.dart';
import '../../design/summon_bottom_bar.dart';
import '../../design/summon_key_cap.dart';
import '../../design/summon_shapes.dart';
import '../../design/summon_spacings.dart';
import '../../design/summon_step_indicator.dart';
import '../../design/summon_theme.dart';
import '../../domain_models/shortcut_key.dart';
import '../../domain_models/shortcut_key_modifier.dart';
import '../../feat_app_icon/presentation/app_icon.dart';
import '../../feat_shortcut_conflicts/domain/models/shortcut_conflict.dart';
import '../../utility/conditional_callback.dart';
import '../data/datasources/local_record_shortcut_datasource.dart';
import '../data/repositories/record_shortcut_repository_impl.dart';
import '../domain/repositories/record_shortcut_repository.dart';
import 'bloc/record_shortcut_bloc.dart';

class const RecordShortcutScreen({
  super.key,
  required final String applicationName,
  required final String applicationPath,
  required final String applicationBundleId,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<RecordShortcutRepository>(
      create: (context) {
        return RecordShortcutRepositoryImpl(
          LocalRecordShortcutDatasource(
            RepositoryProvider.of(context),
          ),
        );
      },
      child: BlocProvider(
        create: (context) {
          return RecordShortcutBloc(
            RepositoryProvider.of(context),
            RepositoryProvider.of(context),
            RepositoryProvider.of(context),
            applicationName: applicationName,
            applicationPath: applicationPath,
            applicationBundleId: applicationBundleId,
          );
        },
        child:
            BlocPresentationListener<RecordShortcutBloc, RecordShortcutUiEvent>(
              listener: (context, event) {
                event.when(
                  onNavigateBack: () {
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                );
              },
              child: BlocBuilder<RecordShortcutBloc, RecordShortcutState>(
                builder: (context, state) {
                  return _Content(state: state);
                },
              ),
            ),
      ),
    );
  }
}

class const _Content({
  required final RecordShortcutState state,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _RecordShortcutAppBar(
        appName: state.name,
        appPath: state.applicationPath,
      ),
      body: _Body(state: state),
      bottomNavigationBar: _RecordShortcutBottomBar(
        isSaveable: state.canSave,
      ),
    );
  }
}

class const _RecordShortcutAppBar({
  required final String appName,
  required final String appPath,
}) extends StatelessWidget implements PreferredSizeWidget {
  @override
  Size get preferredSize => .fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: SummonBackButton(),
      title: Text("Kürzel aufnehmen."),
      actions: const [SummonStepIndicator(current: 2, total: 2)],
    );
  }
}

class const _Body({
  required final RecordShortcutState state,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: SummonSpacings.pagePadding,
      child: Column(
        spacing: SummonSpacings.m,
        children: [
          Row(
            spacing: SummonSpacings.l,
            children: [
              AppIcon(
                path: state.applicationPath,
                size: 48,
              ),
              Expanded(
                child: _NameField(
                  initialName: state.name,
                  onChanged: (name) {
                    BlocProvider.of<RecordShortcutBloc>(context)
                        .add(.onNameChanged(name: name));
                  },
                ),
              ),
            ],
          ),
          _RecordingField(
            shortcutKey: state.key,
            onKeyRecorded: (key) {
              BlocProvider.of<RecordShortcutBloc>(context)
                  .add(.onKeyRecorded(key));
            },
            onRecordingChanged: (isRecording) {
              BlocProvider.of<RecordShortcutBloc>(context).add(
                isRecording
                    ? const .onRecordingStarted()
                    : const .onRecordingStopped(),
              );
            },
          ),
          _ConflictSection(
            duplicateNames: state.duplicateNames,
            foreignConflicts: state.foreignConflicts,
          ),
        ],
      ),
    );
  }
}

class const _NameField({
  required final String initialName,
  required final ValueChanged<String> onChanged,
}) extends StatefulWidget {
  @override
  State<_NameField> createState() => _NameFieldState();
}

class _NameFieldState extends State<_NameField> {
  late final _controller = TextEditingController(text: widget.initialName);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEmpty = _controller.text.trim().isEmpty;

    return TextField(
      controller: _controller,
      style: context.textTheme.titleLarge,
      textInputAction: .done,
      onChanged: (name) {
        setState(() {});
        widget.onChanged(name);
      },
      decoration: InputDecoration(
        isDense: true,
        hintText: 'Name',
        errorText: isEmpty ? 'Bitte gib einen Namen ein' : null,
        suffixIcon: Tooltip(
          message: 'Name in Summon – die App selbst bleibt unverändert',
          child: Icon(CupertinoIcons.pencil, size: 18),
        ),
      ),
    );
  }
}

class const _ConflictSection({
  required final List<String> duplicateNames,
  required final ForeignConflictCheck? foreignConflicts,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final duplicates = duplicateNames;
    final duplicateNotice = _duplicateNotice(context, duplicates);

    return Column(
      children: [
        SummonAnimatedReveal(child: duplicateNotice),
        SummonAnimatedReveal(
          child: switch (_foreignNotice(context, duplicates)) {
            null => null,
            final notice when duplicateNotice != null => Padding(
              key: notice.key,
              padding: const EdgeInsets.only(top: SummonSpacings.s),
              child: notice,
            ),
            final notice => notice,
          },
        ),
      ],
    );
  }

  Widget? _duplicateNotice(BuildContext context, List<String> duplicates) {
    if (duplicates.isEmpty) {
      return null;
    }

    final colors = context.colors;
    return _Notice(
      key: ValueKey('duplicates-${duplicates.join('|')}'),
      icon: CupertinoIcons.xmark_octagon,
      color: colors.error,
      background: colors.errorContainer,
      title: duplicates.length == 1
          ? 'Bereits vergeben an „${duplicates.single}“'
          : 'Bereits vergeben an ${duplicates.map((name) => '„$name“').join(', ')}',
      lines: const [
        'Zwei Summon-Kürzel mit derselben Kombination funktionieren nicht. '
            'Nimm eine andere auf oder ändere die Sondertasten.',
      ],
    );
  }

  Widget? _foreignNotice(BuildContext context, List<String> duplicates) {
    final colors = context.colors;

    return foreignConflicts?.when(
      checking: (previous) => previous != null
          ? _foreignResult(context, previous, duplicates, isUpdating: true)
          : _Notice(
              key: const ValueKey('checking'),
              icon: CupertinoIcons.search,
              isUpdating: true,
              color: colors.onSurfaceVariant,
              background: colors.surfaceContainerHigh,
              title: 'Suche nach Konflikten mit anderen Apps …',
            ),
      failed: () => _Notice(
        key: const ValueKey('failed'),
        icon: CupertinoIcons.question_circle,
        color: colors.onSurfaceVariant,
        background: colors.surfaceContainerHigh,
        title: 'Konflikte konnten nicht geprüft werden',
      ),
      done: (result) => _foreignResult(context, result, duplicates),
    );
  }

  Widget? _foreignResult(
    BuildContext context,
    ShortcutKeyConflicts result,
    List<String> duplicates, {
    bool isUpdating = false,
  }) {
    final colors = context.colors;
    final (:conflicts, :isAccessibilityTrusted) = result;
    const untrustedLine =
        'Menüs anderer Apps wurden nicht geprüft – der Bedienungshilfen-Zugriff fehlt.';

    if (conflicts.isEmpty) {
      if (duplicates.isNotEmpty && isAccessibilityTrusted) {
        return null;
      }
      return _Notice(
        key: ValueKey('clear-$isAccessibilityTrusted'),
        isUpdating: isUpdating,
        icon: isAccessibilityTrusted
            ? CupertinoIcons.checkmark_circle
            : CupertinoIcons.info_circle,
        color: isAccessibilityTrusted
            ? colors.primary
            : colors.onSurfaceVariant,
        background: colors.surfaceContainerHigh,
        title: isAccessibilityTrusted
            ? 'Keine Konflikte gefunden'
            : 'Keine Konflikte mit macOS gefunden',
        lines: [if (!isAccessibilityTrusted) untrustedLine],
      );
    }

    final sources = {for (final conflict in conflicts) conflict.sourceName};
    return _Notice(
      // Gleicher Inhalt, gleicher Key: dann wird nicht neu animiert.
      key: ValueKey(
        [
          for (final conflict in conflicts)
            '${conflict.sourceName}|${conflict.action}',
          '$isAccessibilityTrusted',
        ].join('\n'),
      ),
      isUpdating: isUpdating,
      icon: CupertinoIcons.exclamationmark_triangle,
      color: context.colorsExt.warning,
      background: context.colorsExt.warningContainer,
      title: 'Auch belegt von ${sources.join(', ')}',
      lines: [
        for (final conflict in conflicts.take(5))
          '${conflict.sourceName}: ${conflict.action}',
        if (conflicts.length > 5) '… und ${conflicts.length - 5} weitere',
        'Summon hat Vorrang – dort löst die Kombination dann nichts mehr aus.',
        if (!isAccessibilityTrusted) untrustedLine,
      ],
    );
  }
}

class const _Notice({
  super.key,
  required final IconData icon,
  final bool isUpdating = false,
  required final Color color,
  required final Color background,
  required final String title,
  final List<String> lines = const [],
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: .infinity,
      padding: SummonSpacings.cardPadding,
      decoration: BoxDecoration(
        color: background,
        borderRadius: SummonRadii.medium,
      ),
      child: Row(
        crossAxisAlignment: .start,
        spacing: SummonSpacings.m,
        children: [
          SizedBox.square(
            dimension: 18,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 150),
              child: isUpdating
                  ? CircularProgressIndicator(
                      key: const ValueKey('updating'),
                      strokeWidth: 2,
                      color: color,
                    )
                  : Icon(icon, size: 18, color: color),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              spacing: SummonSpacings.xxs,
              children: [
                Text(
                  title,
                  style: context.textTheme.titleSmall?.copyWith(color: color),
                ),
                for (final line in lines)
                  Text(
                    line,
                    style: context.textTheme.bodySmall?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class const _RecordShortcutBottomBar({
  required final bool isSaveable,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SummonBottomBar(
      child: Row(
        mainAxisAlignment: .end,
        spacing: SummonSpacings.m,
        children: [
          TextButton(
            onPressed: () {
              BlocProvider.of<RecordShortcutBloc>(context)
                  .add(const .onCancel());
            },
            child: const Text('Abbrechen'),
          ),
          FilledButton(
            onPressed: callbackIf(isSaveable, () {
              BlocProvider.of<RecordShortcutBloc>(context).add(const .onSave());
            }),
            child: const Text('Sichern'),
          ),
        ],
      ),
    );
  }
}

typedef _KeyRecordedCallback = void Function(ShortcutKey);

class const _RecordingField({
  required final ShortcutKey? shortcutKey,
  required final _KeyRecordedCallback onKeyRecorded,
  required final ValueChanged<bool> onRecordingChanged,
}) extends StatefulWidget {
  @override
  State<_RecordingField> createState() => _RecordingFieldState();
}

class _RecordingFieldState extends State<_RecordingField>
    with TickerProviderStateMixin {
  static const _dashLength = 6.0;
  static const _strokeWidth = 2.0;
  static const _gapLength = 4.0 + _strokeWidth;

  final _focusNode = FocusNode();

  late final _activeController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 250),
  );
  late final _active = CurvedAnimation(
    parent: _activeController,
    curve: Curves.easeOutCubic,
    reverseCurve: Curves.easeInCubic,
  );

  late final _loopController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );

  var _isHovered = false;
  var _heldModifiers = const <String>[];
  var _isRecording = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocusChange);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocusChange);
    _focusNode.dispose();
    _active.dispose();
    _activeController.dispose();
    _loopController.dispose();
    super.dispose();
  }

  void _onFocusChange() {
    final isRecording = _focusNode.hasPrimaryFocus;
    if (isRecording == _isRecording) {
      return;
    }

    widget.onRecordingChanged(isRecording);
    if (isRecording) {
      _activeController.forward();
      if (!MediaQuery.disableAnimationsOf(context)) {
        _loopController.repeat();
      }
    } else {
      _activeController.reverse();
      _loopController.stop();
    }
    setState(() {
      _isRecording = isRecording;
      _heldModifiers = const [];
    });
  }

  void _startRecording() => _focusNode.requestFocus();

  void _stopRecording() => _focusNode.unfocus();

  List<String> _currentModifiers() {
    final keyboard = HardwareKeyboard.instance;

    return [
      if (keyboard.isControlPressed) ShortcutKeyModifier.ctrl.displayValue,
      if (keyboard.isAltPressed) ShortcutKeyModifier.option.displayValue,
      if (keyboard.isShiftPressed) ShortcutKeyModifier.shift.displayValue,
      if (keyboard.isMetaPressed) ShortcutKeyModifier.cmd.displayValue,
    ];
  }

  KeyEventResult _onKeyEvent(FocusNode node, KeyEvent event) {
    // Tastendrücke einer fokussierten Kind-Taste blubbern hier hoch: nicht aufnehmen.
    if (!_isRecording) {
      return .ignored;
    }
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.escape) {
      _stopRecording();
      return .handled;
    }

    final label = event.logicalKey.keyLabel;
    if (event is! KeyDownEvent || label.length != 1) {
      setState(() => _heldModifiers = _currentModifiers());
      return .ignored;
    }

    final keyboard = HardwareKeyboard.instance;
    widget.onKeyRecorded(
      .new(
        letter: label.toUpperCase(),
        isCmd: keyboard.isMetaPressed,
        isShift: keyboard.isShiftPressed,
        isCtrl: keyboard.isControlPressed,
        isOption: keyboard.isAltPressed,
      ),
    );
    _focusNode.unfocus();
    return .handled;
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final hasKey = widget.shortcutKey != null;
    final isFieldTappable = _isRecording || !hasKey;

    return Focus(
      focusNode: _focusNode,
      onKeyEvent: _onKeyEvent,
      skipTraversal: hasKey && !_isRecording,
      child: MouseRegion(
        cursor: isFieldTappable ? SystemMouseCursors.click : MouseCursor.defer,
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: GestureDetector(
          behavior: .opaque,
          onTap: switch ((_isRecording, hasKey)) {
            (true, _) => _stopRecording,
            (false, false) => _startRecording,
            (false, true) => null,
          },
          child: AnimatedBuilder(
            animation: Listenable.merge([_active, _loopController]),
            builder: (context, child) {
              final t = _active.value;
              final idleFill = _isHovered && isFieldTappable
                  ? colors.surfaceContainerHighest
                  : colors.surfaceContainerHigh;
              return CustomPaint(
                painter: _RecordingBackgroundPainter(
                  fillColor: Color.lerp(
                    idleFill,
                    colors.primary.withValues(alpha: 0.12),
                    t,
                  )!,
                  strokeColor: colors.primary.withValues(alpha: t),
                  showStroke: t > 0,
                  borderRadius: SummonRadii.medium,
                  strokeWidth: _strokeWidth,
                  dashLength: _dashLength,
                  gapLength: _gapLength,
                  dashPhase:
                      _loopController.value * (_dashLength + _gapLength) * 2,
                ),
                child: child,
              );
            },
            child: SizedBox(
              width: .infinity,
              height: 108,
              child: Padding(
                padding: SummonSpacings.cardPadding,
                child: Column(
                  spacing: SummonSpacings.m,
                  crossAxisAlignment: .start,
                  children: [
                    _StatusRow(
                      active: _active,
                      pulse: _loopController,
                      isRecording: _isRecording,
                      hasKey: hasKey,
                      onRecordAgain: _startRecording,
                    ),
                    Expanded(
                      child: Center(
                        child: AnimatedSwitcher(
                          duration: const Duration(milliseconds: 220),
                          switchInCurve: Curves.easeOutBack,
                          switchOutCurve: Curves.easeIn,
                          transitionBuilder: (child, animation) {
                            return FadeTransition(
                              opacity: animation,
                              child: ScaleTransition(
                                scale: Tween(
                                  begin: 0.85,
                                  end: 1.0,
                                ).animate(animation),
                                child: child,
                              ),
                            );
                          },
                          child: _buildContent(context),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    final key = widget.shortcutKey;

    if (_isRecording && _heldModifiers.isNotEmpty) {
      return _KeyCapRow(
        key: ValueKey('live-${_heldModifiers.join()}'),
        codes: _heldModifiers,
        showPlaceholder: true,
      );
    }
    if (!_isRecording && key != null) {
      return _ModifierToggleRow(
        key: const ValueKey('recorded'),
        shortcutKey: key,
        onChanged: widget.onKeyRecorded,
      );
    }
    return Text(
      _isRecording
          ? "Drücke eine Tastenkombination …"
          : "Noch kein Kürzel aufgenommen",
      key: ValueKey('hint-$_isRecording'),
      style: context.textTheme.bodyMedium?.copyWith(
        color: context.colors.onSurfaceVariant,
      ),
    );
  }
}

class const _ModifierToggleRow({
  super.key,
  required final ShortcutKey shortcutKey,
  required final _KeyRecordedCallback onChanged,
}) extends StatelessWidget {
  static const _size = 36.0;

  @override
  Widget build(BuildContext context) {
    final isLastModifier = shortcutKey.modifierCount == 1;

    return Row(
      mainAxisSize: .min,
      spacing: SummonSpacings.xs,
      children: [
        for (final modifier in ShortcutKeyModifier.values)
          SummonToggleKeyCap(
            label: modifier.displayValue,
            semanticLabel: modifier.displayName,
            value: shortcutKey.has(modifier),
            size: _size,
            tooltip: shortcutKey.has(modifier) && isLastModifier
                ? "Mindestens eine Sondertaste wird benötigt"
                : "${modifier.displayName} umschalten",
            onChanged: shortcutKey.has(modifier) && isLastModifier
                ? null
                : (_) => onChanged(shortcutKey.toggled(modifier)),
          ),
        const SizedBox(width: SummonSpacings.s),
        SummonKeyCap(label: shortcutKey.letter.toUpperCase(), size: _size),
      ],
    );
  }
}

class const _StatusRow({
  required final Animation<double> active,
  required final Animation<double> pulse,
  required final bool isRecording,
  required final bool hasKey,
  required final VoidCallback onRecordAgain,
}) extends StatelessWidget {
  static const _dotSize = 10.0;
  // Feste Höhe, damit der Button rechts die Zeile nicht höher macht und der
  // Inhalt darunter beim Zustandswechsel nicht springt.
  static const _height = 32.0;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([active, pulse]),
      builder: (context, _) => _buildRow(context),
    );
  }

  Widget _buildRow(BuildContext context) {
    final colors = context.colors;
    final accent = Color.lerp(
      colors.onSurfaceVariant,
      colors.primary,
      active.value,
    )!;

    final title = switch ((isRecording, hasKey)) {
      (true, _) => "Aufnahme läuft",
      (false, true) => "Aufgenommen",
      (false, false) => "Klicken, um aufzunehmen",
    };

    final Widget trailing;
    if (isRecording) {
      trailing = Text(
        "Esc zum Abbrechen",
        key: const ValueKey('esc'),
        style: context.textTheme.labelMedium?.copyWith(
          color: colors.onSurfaceVariant,
        ),
      );
    } else if (hasKey) {
      trailing = TextButton.icon(
        key: const ValueKey('again'),
        onPressed: onRecordAgain,
        style: TextButton.styleFrom(visualDensity: .compact),
        icon: const Icon(Icons.refresh, size: 16),
        label: const Text("Neu aufnehmen"),
      );
    } else {
      trailing = const SizedBox.shrink(key: ValueKey('none'));
    }

    return SizedBox(
      height: _height,
      child: Row(
        spacing: SummonSpacings.m,
        children: [
          SizedBox.square(
            dimension: _dotSize,
            child: Stack(
              clipBehavior: .none,
              alignment: .center,
              children: [
                if (isRecording)
                  Transform.scale(
                    scale: 1 + pulse.value * 1.6,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: .circle,
                        color: colors.primary.withValues(
                          alpha: 0.45 * (1 - pulse.value) * active.value,
                        ),
                      ),
                    ),
                  ),
                Container(
                  decoration: BoxDecoration(shape: .circle, color: accent),
                ),
              ],
            ),
          ),
          Expanded(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              layoutBuilder: (current, previous) {
                return Stack(
                  alignment: .centerLeft,
                  children: [...previous, ?current],
                );
              },
              transitionBuilder: (child, animation) {
                return FadeTransition(
                  opacity: animation,
                  child: SlideTransition(
                    position: Tween(
                      begin: const Offset(0, 0.3),
                      end: Offset.zero,
                    ).animate(animation),
                    child: child,
                  ),
                );
              },
              child: Text(
                title,
                key: ValueKey(title),
                // Die Zeile hat eine feste Höhe: lieber kürzen als umbrechen.
                maxLines: 1,
                overflow: .ellipsis,
                style: context.textTheme.titleMedium?.copyWith(color: accent),
              ),
            ),
          ),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: trailing,
          ),
        ],
      ),
    );
  }
}

class const _KeyCapRow({
  super.key,
  required final List<String> codes,
  final bool showPlaceholder = false,
}) extends StatelessWidget {
  static const _size = 36.0;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: .min,
      spacing: SummonSpacings.xs,
      children: [
        for (final code in codes) SummonKeyCap(label: code, size: _size),
        if (showPlaceholder)
          Opacity(
            opacity: 0.4,
            child: SummonKeyCap(label: '', size: _size),
          ),
      ],
    );
  }
}

class const _RecordingBackgroundPainter({
  required final Color fillColor,
  required final Color strokeColor,
  required final BorderRadius borderRadius,
  required final double strokeWidth,
  required final double dashLength,
  required final double gapLength,
  required final double dashPhase,
  final bool showStroke = true,
}) extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final strokePaint = Paint()
      ..style = .stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = .round
      ..strokeJoin = .round
      ..color = strokeColor;

    final fillPaint = Paint()
      ..style = .fill
      ..color = fillColor;

    final rect = (Offset.zero & size).deflate(strokeWidth / 2);
    final roundedRect = RRect.fromRectAndCorners(
      rect,
      topLeft: borderRadius.topLeft,
      topRight: borderRadius.topRight,
      bottomRight: borderRadius.bottomRight,
      bottomLeft: borderRadius.bottomLeft,
    );

    canvas.drawRRect(roundedRect, fillPaint);
    if (!showStroke) {
      return;
    }
    canvas.drawPath(
      _dashPath(
        Path()..addRRect(roundedRect),
        dashLength: dashLength,
        gapLength: gapLength,
        phase: dashPhase,
      ),
      strokePaint,
    );
  }

  static Path _dashPath(
    Path source, {
    required double dashLength,
    required double gapLength,
    double phase = 0,
  }) {
    final period = dashLength + gapLength;
    final dashed = Path();
    for (final metric in source.computeMetrics()) {
      var distance = (phase % period) - period;
      while (distance < metric.length) {
        final start = distance.clamp(0.0, metric.length);
        final end = (distance + dashLength).clamp(0.0, metric.length);
        if (end > start) {
          dashed.addPath(metric.extractPath(start, end), Offset.zero);
        }
        distance += period;
      }
    }
    return dashed;
  }

  @override
  bool shouldRepaint(covariant _RecordingBackgroundPainter oldDelegate) {
    return fillColor != oldDelegate.fillColor ||
        strokeColor != oldDelegate.strokeColor ||
        borderRadius != oldDelegate.borderRadius ||
        strokeWidth != oldDelegate.strokeWidth ||
        dashLength != oldDelegate.dashLength ||
        gapLength != oldDelegate.gapLength ||
        dashPhase != oldDelegate.dashPhase ||
        showStroke != oldDelegate.showStroke;
  }
}
