import 'package:flutter/cupertino.dart';
import 'package:material_ui/material_ui.dart';

import 'summon_spacings.dart';

class const SummonSearchField({
  required final String hintText,
  final TextEditingController? controller,
  final FocusNode? focusNode,
  final bool autofocus = false,
  final ValueChanged<String>? onChanged,
  final ValueChanged<String>? onSubmitted,
  final Widget? trailing,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      focusNode: focusNode,
      autofocus: autofocus,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      textAlignVertical: .center,
      decoration: InputDecoration(
        isDense: true,
        hintText: hintText,
        contentPadding: const EdgeInsets.symmetric(
          vertical: SummonSpacings.s,
        ),
        prefixIconConstraints: const BoxConstraints(),
        prefixIcon: const Padding(
          padding: EdgeInsets.symmetric(horizontal: SummonSpacings.s),
          child: Icon(CupertinoIcons.search, size: 18),
        ),
        suffixIconConstraints: const BoxConstraints(maxHeight: 28),
        suffixIcon: Row(
          mainAxisSize: .min,
          children: [
            if (trailing case final trailing?)
              Padding(
                padding: const EdgeInsets.only(
                  left: SummonSpacings.xs,
                  right: SummonSpacings.s,
                ),
                child: trailing,
              )
            else
              const SizedBox(width: SummonSpacings.s),
          ],
        ),
      ),
    );
  }
}
