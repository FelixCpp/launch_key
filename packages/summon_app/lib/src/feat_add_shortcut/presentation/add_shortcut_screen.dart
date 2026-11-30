import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain_models/shortcut_key.dart';
import '../data/datasources/local_add_shortcut_datasource.dart';
import '../data/repositories/add_shortcut_repository_impl.dart';
import '../domain/repositories/add_shortcut_repository.dart';
import 'bloc/add_shortcut_bloc.dart';

class const AddShortcutScreen({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<AddShortcutRepository>(
      create: (context) {
        return AddShortcutRepositoryImpl(
          LocalAddShortcutDatasource(
            RepositoryProvider.of(context),
          ),
        );
      },
      child: BlocProvider(
        create: (context) {
          return AddShortcutBloc(
            RepositoryProvider.of(context),
            RepositoryProvider.of(context),
          )..add(const .onSetup());
        },
        child: BlocConsumer<AddShortcutBloc, AddShortcutState>(
          listenWhen: (previous, current) => previous.status != current.status,
          listener: (context, state) {
            if (state.status == .saved) {
              Navigator.of(context).pop();
            }
          },
          builder: (context, state) {
            return _Content(state: state);
          },
        ),
      ),
    );
  }
}

class const _Content({
  required final AddShortcutState state,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Shortcut'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            decoration: const InputDecoration(labelText: 'Name'),
            onChanged: (name) {
              BlocProvider.of<AddShortcutBloc>(context)
                  .add(.onNameChanged(name: name));
            },
          ),
          const SizedBox(height: 16),
          TextField(
            decoration: const InputDecoration(
              labelText: 'Application path',
              hintText: '/Applications/Safari.app',
            ),
            onChanged: (applicationPath) {
              BlocProvider.of<AddShortcutBloc>(context).add(
                .onApplicationPathChanged(applicationPath: applicationPath),
              );
            },
          ),
          const SizedBox(height: 16),
          _KeyRecorder(
            shortcutKey: state.key,
            onRecorded: (key) {
              BlocProvider.of<AddShortcutBloc>(context)
                  .add(.onKeyRecorded(key: key));
            },
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: state.canSave
                ? () {
                    BlocProvider.of<AddShortcutBloc>(context)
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
                  const SizedBox(width: 8),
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
