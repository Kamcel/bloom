import 'package:bloom/core/theme/app_dimension.dart';
import 'package:bloom/l10n/app_localizations.dart';
import 'package:flutter/material.dart';

enum _Trimester {
  first(Color(0xFFFF9800)),
  second(Color(0xFF84B87E)),
  third(Color(0xFF6BA6DF));

  const _Trimester(this.selectedColor);

  final Color selectedColor;

  Color get unselectedColor => selectedColor.withValues(alpha: 0.5);

  static _Trimester fromWeek(int week) {
    if (week <= 13) return _Trimester.first;
    if (week <= 27) return _Trimester.second;
    return _Trimester.third;
  }
}

class HorizontalStepSelector extends StatefulWidget {
  const HorizontalStepSelector({
    super.key,
    required this.title,
    required this.weeks,
    required this.selectedWeek,
    required this.onChanged,
    this.tileWidth = 56,
    this.tileHeight = 68,
    this.spacing = 8,
    this.borderRadius = AppRadius.card + 2,
    this.headerWidth = 104,
    this.surfaceColor,
    this.textColor,
  });

  final String title;
  final List<int> weeks;
  final int selectedWeek;
  final ValueChanged<int> onChanged;
  final double tileWidth;
  final double tileHeight;
  final double spacing;
  final double borderRadius;
  final double headerWidth;
  final Color? surfaceColor;
  final Color? textColor;

  @override
  State<HorizontalStepSelector> createState() =>
      _HorizontalStepSelectorState();
}

class _HorizontalStepSelectorState extends State<HorizontalStepSelector> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToWeek(widget.selectedWeek, animate: false);
    });
  }

  @override
  void didUpdateWidget(covariant HorizontalStepSelector oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedWeek != widget.selectedWeek) {
      _scrollToWeek(widget.selectedWeek, animate: true);
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  double _offsetForWeek(int week) {
    final targetIndex = widget.weeks.indexOf(week);
    if (targetIndex <= 0) return 0.0;

    double offset = 0.0;
    _Trimester? previousTrimester;

    for (int i = 0; i < targetIndex; i++) {
      final trimester = _Trimester.fromWeek(widget.weeks[i]);
      if (trimester != previousTrimester) {
        offset += widget.headerWidth + widget.spacing;
        previousTrimester = trimester;
      }
      offset += widget.tileWidth + widget.spacing;
    }

    final targetTrimester = _Trimester.fromWeek(week);
    if (targetTrimester != previousTrimester) {
      offset += widget.headerWidth + widget.spacing;
    }

    return offset;
  }

  void _scrollToWeek(int week, {required bool animate}) {
    if (!widget.weeks.contains(week) || !_scrollController.hasClients) return;

    final maxScroll = _scrollController.position.maxScrollExtent;
    final clampedOffset = _offsetForWeek(week).clamp(0.0, maxScroll);

    if (animate) {
      _scrollController.animateTo(
        clampedOffset,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
      );
    } else {
      _scrollController.jumpTo(clampedOffset);
    }
  }

  void _step(int delta) {
    final currentIndex = widget.weeks.indexOf(widget.selectedWeek);
    if (currentIndex == -1) return;

    final nextIndex = (currentIndex + delta).clamp(0, widget.weeks.length - 1);
    if (nextIndex != currentIndex) {
      widget.onChanged(widget.weeks[nextIndex]);
    }
  }

  String _trimesterLabel(AppLocalizations l10n, _Trimester trimester) {
    return switch (trimester) {
      _Trimester.first => l10n.pregnancyFirstTrimester,
      _Trimester.second => l10n.pregnancySecondTrimester,
      _Trimester.third => l10n.pregnancyThirdTrimester,
    };
  }

  List<Widget> _buildStripChildren(AppLocalizations l10n) {
    final children = <Widget>[];
    _Trimester? previousTrimester;

    for (int i = 0; i < widget.weeks.length; i++) {
      final week = widget.weeks[i];
      final trimester = _Trimester.fromWeek(week);

      if (trimester != previousTrimester) {
        if (children.isNotEmpty) {
          children.add(SizedBox(width: widget.spacing));
        }

        children.add(
          _TrimesterInlineHeader(
            label: _trimesterLabel(l10n, trimester),
            color: trimester.selectedColor,
            width: widget.headerWidth,
            height: widget.tileHeight,
          ),
        );

        previousTrimester = trimester;
      }

      if (children.isNotEmpty) {
        children.add(SizedBox(width: widget.spacing));
      }

      children.add(
        _SelectorTile(
          week: week,
          trimester: trimester,
          isSelected: week == widget.selectedWeek,
          width: widget.tileWidth,
          height: widget.tileHeight,
          borderRadius: widget.borderRadius,
          onTap: () => widget.onChanged(week),
        ),
      );
    }

    return children;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final currentIndex = widget.weeks.indexOf(widget.selectedWeek);
    final canGoBack = currentIndex > 0;
    final canGoForward =
        currentIndex != -1 && currentIndex < widget.weeks.length - 1;

    return Container(
      color: widget.surfaceColor,
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    widget.title,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: widget.textColor,
                      letterSpacing: -0.3,
                    ),
                  ),
                ),
                _StepButton(
                  icon: Icons.chevron_left,
                  enabled: canGoBack,
                  onTap: () => _step(-1),
                ),
                const SizedBox(width: 10),
                _StepButton(
                  icon: Icons.chevron_right,
                  enabled: canGoForward,
                  onTap: () => _step(1),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SingleChildScrollView(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: _buildStripChildren(l10n),
            ),
          ),
        ],
      ),
    );
  }
}

class _TrimesterInlineHeader extends StatelessWidget {
  const _TrimesterInlineHeader({
    required this.label,
    required this.color,
    required this.width,
    required this.height,
  });

  final String label;
  final Color color;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 3,
            height: 24,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              maxLines: 2,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Color(0xFF3E3440),
                height: 1.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SelectorTile extends StatelessWidget {
  const _SelectorTile({
    required this.week,
    required this.trimester,
    required this.isSelected,
    required this.width,
    required this.height,
    required this.borderRadius,
    required this.onTap,
  });

  final int week;
  final _Trimester trimester;
  final bool isSelected;
  final double width;
  final double height;
  final double borderRadius;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fillColor = isSelected
        ? trimester.selectedColor
        : trimester.unselectedColor;

    return Material(
      color: fillColor,
      borderRadius: BorderRadius.circular(borderRadius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(borderRadius),
        child: SizedBox(
          width: width,
          height: height,
          child: Center(
            child: Text(
              '$week',
              style: TextStyle(
                fontSize: 18,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                color: isSelected ? Colors.white : const Color(0xFF2B242D),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StepButton extends StatelessWidget {
  const _StepButton({
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white.withValues(alpha: enabled ? 0.9 : 0.45),
      shape: const CircleBorder(),
      child: InkWell(
        onTap: enabled ? onTap : null,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 38,
          height: 38,
          child: Icon(
            icon,
            size: 22,
            color: enabled
                ? const Color(0xFF3E3440)
                : const Color(0xFF3E3440).withValues(alpha: 0.35),
          ),
        ),
      ),
    );
  }
}