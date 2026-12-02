import 'package:bloc_presentation/bloc_presentation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../design/summon_spacings.dart';
import '../../domain_models/shortcut_key.dart';
import '../../feat_app_icon/presentation/app_icon.dart';
import '../data/datasources/local_record_shortcut_datasource.dart';
import '../data/repositories/record_shortcut_repository_impl.dart';
import '../domain/repositories/record_shortcut_repository.dart';
import 'bloc/record_shortcut_bloc.dart';

class const RecordShortcutScreen({
  super.key,
  required final String applicationName,
  required final String applicationPath,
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
            applicationName: applicationName,
            applicationPath: applicationPath,
          )..add(const .onSetup());
        },
        child: BlocPresentationListener<RecordShortcutBloc, RecordShortcutUiEvent>(
          listener: (context, event) {
            event.when(
              onNavigateBack: () {
                // The shortcut is stored, so leave the whole
                // library → recorder flow and return to the dashboard.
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
}) extends StatefulWidget {
  @override
  State<_Content> createState() => _ContentState();
}

class _ContentState extends State<_Content> {
  late final _nameController = TextEditingController(text: widget.state.name);

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Shortcut settings'),
      ),
      body: ListView(
        padding: SummonSpacings.pagePadding,
        children: [
          _SelectedApp(applicationPath: state.applicationPath),
          const SizedBox(height: SummonSpacings.l),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: 'Name'),
            onChanged: (name) {
              BlocProvider.of<RecordShortcutBloc>(context)
                  .add(.onNameChanged(name: name));
            },
          ),
          const SizedBox(height: SummonSpacings.l),
          _KeyRecorder(
            shortcutKey: state.key,
            onRecorded: (key) {
              BlocProvider.of<RecordShortcutBloc>(context)
                  .add(.onKeyRecorded(key));
            },
          ),
          const SizedBox(height: SummonSpacings.xl),
          FilledButton(
            onPressed: state.canSave
                ? () {
                    BlocProvider.of<RecordShortcutBloc>(context)
                        .add(const .onSave());
                  }
                : null,
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}

class const _SelectedApp({
  required final String applicationPath,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card.filled(
      child: ListTile(
        leading: AppIcon(path: applicationPath, size: 40),
        title: Text(applicationPath, maxLines: 1, overflow: .ellipsis),
      ),
    );
  }
}

class const _KeyRecorder({
  required final ShortcutKey? shortcutKey,
  required final ValueChanged<ShortcutKey> onRecorded,
}) extends StatefulWidget {
  @override
  State<_KeyRecorder> createState() => _KeyRecorderState();
}

class _KeyRecorderState extends State<_KeyRecorder> {
  final _focusNode = FocusNode();

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  KeyEventResult _onKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) {
      return .ignored;
    }
    final label = event.logicalKey.keyLabel;
    if (label.length != 1) {
      return .ignored;
    }
    final keyboard = HardwareKeyboard.instance;
    widget.onRecorded(
      .new(
        letter: label.toUpperCase(),
        isCmd: keyboard.isMetaPressed,
        isShift: keyboard.isShiftPressed,
        isCtrl: keyboard.isControlPressed,
        isOption: keyboard.isAltPressed,
      ),
    );
    return .handled;
  }

  @override
  Widget build(BuildContext context) {
    return Focus(
      focusNode: _focusNode,
      onKeyEvent: _onKeyEvent,
      child: ListenableBuilder(
        listenable: _focusNode,
        builder: (context, _) {
          final key = widget.shortcutKey;
          return InputDecorator(
            isFocused: _focusNode.hasFocus,
            decoration: InputDecoration(
              labelText: 'Shortcut',
              hintText: _focusNode.hasFocus
                  ? 'Press a key combination…'
                  : 'Click to record',
            ),
            isEmpty: key == null,
            child: GestureDetector(
              behavior: .opaque,
              onTap: _focusNode.requestFocus,
              child: Row(
                children: [
                  const Icon(CupertinoIcons.keyboard),
                  const SizedBox(width: SummonSpacings.s),
                  if (key != null) Text(key.label),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

extension on ShortcutKey {
  String get label {
    return [
      if (isCtrl) '⌃',
      if (isOption) '⌥',
      if (isShift) '⇧',
      if (isCmd) '⌘',
      letter,
    ].join();
  }
}
