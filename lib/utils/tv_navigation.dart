import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// TV navigation utilities for Android TV D-pad remote control
class TVNavigation {
  /// Wrap a widget with TV-friendly focus highlight
  static Widget focusable({
    required Widget child,
    FocusNode? focusNode,
    bool autofocus = false,
    VoidCallback? onPressed,
    Color? focusColor,
    double borderRadius = 8.0,
    Duration animationDuration = const Duration(milliseconds: 200),
  }) {
    return _TVFocusableWidget(
      focusNode: focusNode,
      autofocus: autofocus,
      onPressed: onPressed,
      focusColor: focusColor,
      borderRadius: borderRadius,
      animationDuration: animationDuration,
      child: child,
    );
  }
}

class _TVFocusableWidget extends StatefulWidget {
  final Widget child;
  final FocusNode? focusNode;
  final bool autofocus;
  final VoidCallback? onPressed;
  final Color? focusColor;
  final double borderRadius;
  final Duration animationDuration;

  const _TVFocusableWidget({
    required this.child,
    this.focusNode,
    this.autofocus = false,
    this.onPressed,
    this.focusColor,
    this.borderRadius = 8.0,
    this.animationDuration = const Duration(milliseconds: 200),
  });

  @override
  State<_TVFocusableWidget> createState() => _TVFocusableWidgetState();
}

class _TVFocusableWidgetState extends State<_TVFocusableWidget> {
  late FocusNode _focusNode;

  @override
  void initState() {
    super.initState();
    _focusNode = widget.focusNode ?? FocusNode();
  }

  @override
  void dispose() {
    if (widget.focusNode == null) _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = widget.focusColor ?? Theme.of(context).colorScheme.primary;
    return GestureDetector(
      onTap: widget.onPressed,
      child: Focus(
        focusNode: _focusNode,
        autofocus: widget.autofocus,
        onKeyEvent: (node, event) {
          if ((event is KeyDownEvent || event is KeyRepeatEvent) &&
              (event.logicalKey == LogicalKeyboardKey.select ||
               event.logicalKey == LogicalKeyboardKey.enter)) {
            widget.onPressed?.call();
            return KeyEventResult.handled;
          }
          return KeyEventResult.ignored;
        },
        child: AnimatedContainer(
          duration: widget.animationDuration,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            border: _focusNode.hasFocus
                ? Border.all(color: color, width: 3.0)
                : Border.all(color: Colors.transparent),
          ),
          child: child,
        ),
      ),
    );
  }
}
