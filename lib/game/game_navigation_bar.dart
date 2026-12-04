import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';

class GameNavigationBar extends StatefulWidget {
  const GameNavigationBar({
    super.key,
    required this.onHelp,
    required this.onSettings,
    this.selectedIndex = 0,
  });

  final VoidCallback onHelp;
  final VoidCallback onSettings;
  final int selectedIndex;

  @override
  State<GameNavigationBar> createState() => _GameNavigationBarState();
}

class _GameNavigationBarState extends State<GameNavigationBar> {
  late int _selectedIndex = widget.selectedIndex;

  @override
  void didUpdateWidget(covariant GameNavigationBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex != widget.selectedIndex) {
      _selectedIndex = widget.selectedIndex;
    }
  }

  void _onTap(int index) {
    setState(() => _selectedIndex = index);

    if (index == 0) {
      widget.onHelp();
    } else if (index == 1) {
      widget.onSettings();
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;

    return Material(
      color: colors.surface,
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 66,
          child: Row(
            children: [
              Expanded(
                child: _item(
                  Icons.help_outline_rounded,
                  l10n.help,
                  0,
                  colors,
                ),
              ),
              Expanded(
                child: _item(
                  Icons.settings_outlined,
                  l10n.settings,
                  1,
                  colors,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _item(IconData icon, String label, int index, ColorScheme colors) {
    final selected = _selectedIndex == index;

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _onTap(index),
        child: Tooltip(
          message: label,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 22,
                color: selected ? colors.primary : colors.onSurfaceVariant,
              ),
              Text(
                label,
                style: TextStyle(color: colors.onSurfaceVariant, fontSize: 9),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
