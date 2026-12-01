import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

import '../../design/summon_hotkey_hint.dart';
import '../../design/summon_search_field.dart';
import '../../design/summon_shapes.dart';
import '../../design/summon_theme.dart';
import '../../domain_models/shortcut.dart';
import '../../domain_models/shortcut_key.dart';
import '../../feat_app_icon/presentation/app_icon.dart';
import '../../navigation/summon_routes.dart';
import '../data/datasources/local_dashboard_datasource.dart';
import '../data/repositories/dashboard_repository_impl.dart';
import '../domain/repositories/dashboard_repository.dart';
import 'bloc/dashboard_bloc.dart';
import 'dashboard_bottom_bar.dart';

class const DashboardScreen({super.key}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<DashboardRepository>(
      create: (context) {
        return DashboardRepositoryImpl(
          LocalDashboardDatasource(
            RepositoryProvider.of(context),
          ),
        );
      },
      child: BlocProvider(
        create: (context) {
          return DashboardBloc(
            RepositoryProvider.of(context),
            RepositoryProvider.of(context),
          )..add(const .onSetup());
        },
        child: const _Content(),
      ),
    );
  }
}

void _openAppLibrary(BuildContext context) {
  unawaited(Navigator.of(context).pushNamed(SummonRoutes.appLibrary.path));
}

class const _Content() extends StatefulWidget {
  @override
  State<_Content> createState() => _ContentState();
}

class _ContentState extends State<_Content> {
  final _searchFocusNode = FocusNode();

  @override
  void dispose() {
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(
          LogicalKeyboardKey.keyF,
          meta: true,
        ): _searchFocusNode.requestFocus,
        const SingleActivator(
          LogicalKeyboardKey.keyN,
          meta: true,
        ): () {
          _openAppLibrary(context);
        },
      },
      child: Focus(
        autofocus: true,
        child: _buildContent(context),
      ),
    );
  }

  Widget _buildContent(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: DashboardBottomBar(
        onAddApp: () => _openAppLibrary(context),
        onOpenSettings: () {},
        onCloseApp: () {
          BlocProvider.of<DashboardBloc>(context).add(const .onClose());
        },
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
            child: SummonSearchField(
              focusNode: _searchFocusNode,
              hintText: 'Apps oder Kürzel suchen',
              trailing: const SummonHotkeyHint(keys: '\u2318F'),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    "KÜRZEL",
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.colors.onSurfaceVariant,
                    ),
                    overflow: .ellipsis,
                  ),
                ),
                TextButton(
                  onPressed: () {},
                  child: Text("Alle bearbeiten"),
                ),
              ],
            ),
          ),
          const Expanded(child: _ShortcutList()),
        ],
      ),
    );
  }
}

const _listAnimationDuration = Duration(milliseconds: 250);

class const _ShortcutList() extends StatefulWidget {
  @override
  State<_ShortcutList> createState() => _ShortcutListState();
}

class _ShortcutListState extends State<_ShortcutList> {
  final _listKey = GlobalKey<AnimatedListState>();
  late List<Shortcut> _items;

  @override
  void initState() {
    super.initState();
    _items = List.of(BlocProvider.of<DashboardBloc>(context).state.shortcuts);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<DashboardBloc, DashboardState>(
      listener: (context, state) => _sync(state.shortcuts),
      child: AnimatedList(
        key: _listKey,
        initialItemCount: _items.length,
        itemBuilder: (context, index, animation) {
          return _buildRow(_items.elementAt(index), animation);
        },
      ),
    );
  }

  void _sync(List<Shortcut> shortcuts) {
    final listState = _listKey.currentState;
    if (listState == null) {
      setState(() => _items = List.of(shortcuts));
      return;
    }

    setState(() {
      _removeMissing(listState, shortcuts);
      _insertOrUpdate(listState, shortcuts);
    });
  }

  void _removeMissing(AnimatedListState listState, List<Shortcut> shortcuts) {
    final remainingIds = shortcuts.map((shortcut) => shortcut.id).toSet();

    for (var index = _items.length - 1; index >= 0; index--) {
      if (remainingIds.contains(_items.elementAt(index).id)) {
        continue;
      }

      final removed = _items.removeAt(index);
      listState.removeItem(
        index,
        (context, animation) => _buildRow(removed, animation),
        duration: _listAnimationDuration,
      );
    }
  }

  void _insertOrUpdate(AnimatedListState listState, List<Shortcut> shortcuts) {
    final isInitialFill = _items.isEmpty;

    for (var index = 0; index < shortcuts.length; index++) {
      final shortcut = shortcuts.elementAt(index);
      final existing = _items.indexWhere((item) => item.id == shortcut.id);

      if (existing == -1) {
        _items.insert(index, shortcut);
        listState.insertItem(
          index,
          duration: isInitialFill ? Duration.zero : _listAnimationDuration,
        );
      } else {
        _items[existing] = shortcut;
      }
    }
  }

  Widget _buildRow(Shortcut shortcut, Animation<double> animation) {
    return SizeTransition(
      sizeFactor: animation.drive(CurveTween(curve: Curves.easeInOut)),
      child: FadeTransition(
        opacity: animation,
        child: _ShortcutRow(shortcut: shortcut),
      ),
    );
  }
}

class const _ShortcutRow({
  required final Shortcut shortcut,
}) extends StatefulWidget {
  @override
  State<_ShortcutRow> createState() => _ShortcutRowState();
}

class _ShortcutRowState extends State<_ShortcutRow> {
  var _isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: ListTile(
        leading: AppIcon(
          path: widget.shortcut.applicationPath,
          size: 42,
        ),
        title: Text(widget.shortcut.name),
        subtitle: Text(widget.shortcut.applicationPath),
        trailing: Stack(
          alignment: .centerRight,
          children: [
            IgnorePointer(
              ignoring: !_isHovered,
              child: AnimatedOpacity(
                opacity: _isHovered ? 1.0 : 0.0,
                duration: const .new(milliseconds: 200),
                child: IconButton(
                  color: context.colors.error,
                  onPressed: () {
                    BlocProvider.of<DashboardBloc>(context)
                        .add(.onRemove(widget.shortcut));
                  },
                  icon: Icon(CupertinoIcons.delete),
                ),
              ),
            ),
            IgnorePointer(
              ignoring: _isHovered,
              child: AnimatedOpacity(
                opacity: _isHovered ? 0.0 : 1.0,
                duration: const .new(milliseconds: 200),
                child: _ShortcutKeys(shortcutKey: widget.shortcut.key),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class const _ShortcutKeys({
  required final ShortcutKey shortcutKey,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 8.0,
      mainAxisSize: .min,
      children: [
        for (final ch in shortcutKey.label.codeUnits)
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: context.colors.surfaceContainer,
              borderRadius: SummonRadii.small,
              border: .all(color: context.colors.outline, width: 2.0),
            ),
            alignment: .center,
            child: Text(.fromCharCode(ch)),
          ),
      ],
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
