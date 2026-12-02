import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'summon_search_field.dart';
import 'summon_spacings.dart';
import 'summon_theme.dart';

class const SummonSearchBottomBar({
  required final String searchHint,
  required final ValueChanged<String> onFilterChanged,
  final ValueChanged<String>? onSubmitted,
  final List<Widget> leading = const [],
  final List<Widget> trailing = const [],
  super.key,
}) extends StatefulWidget {
  @override
  State<SummonSearchBottomBar> createState() => _SummonSearchBottomBarState();
}

class _SummonSearchBottomBarState extends State<SummonSearchBottomBar> {
  final _searchController = TextEditingController();
  var _isSearching = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openSearch() {
    setState(() => _isSearching = true);
  }

  void _closeSearch() {
    _searchController.clear();
    widget.onFilterChanged('');
    setState(() => _isSearching = false);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: .min,
      children: [
        const Divider(),
        Padding(
          padding: SummonSpacings.barPadding,
          child: AnimatedSwitcher(
            duration: const .new(milliseconds: 200),
            child: _isSearching
                ? CallbackShortcuts(
                    key: const ValueKey('search'),
                    bindings: {
                      const SingleActivator(LogicalKeyboardKey.escape):
                          _closeSearch,
                    },
                    child: Row(
                      spacing: SummonSpacings.m,
                      children: [
                        Expanded(
                          child: SummonSearchField(
                            controller: _searchController,
                            autofocus: true,
                            hintText: widget.searchHint,
                            onChanged: widget.onFilterChanged,
                            onSubmitted: widget.onSubmitted,
                          ),
                        ),
                        SummonBarIconButton(
                          icon: CupertinoIcons.xmark,
                          tooltip: 'Suche schließen',
                          onPressed: _closeSearch,
                        ),
                      ],
                    ),
                  )
                : Row(
                    key: const ValueKey('actions'),
                    spacing: SummonSpacings.m,
                    children: [
                      SummonBarIconButton(
                        icon: CupertinoIcons.search,
                        tooltip: 'Suchen',
                        onPressed: _openSearch,
                      ),
                      ...widget.leading,
                      Expanded(
                        child: Row(
                          mainAxisAlignment: .end,
                          spacing: SummonSpacings.m,
                          children: [
                            for (final action in widget.trailing)
                              Flexible(child: action),
                          ],
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}

class const SummonBarIconButton({
  required final IconData icon,
  required final String tooltip,
  required final VoidCallback? onPressed,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return IconButton(
      style: IconButton.styleFrom(
        backgroundColor: context.colors.surfaceContainerHigh,
        foregroundColor: context.colors.onSurfaceVariant,
      ),
      tooltip: tooltip,
      onPressed: onPressed,
      icon: Icon(icon),
    );
  }
}
