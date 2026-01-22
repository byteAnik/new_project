import 'dart:async';
import 'package:flutter/widgets.dart';
import 'package:visibility_detector/visibility_detector.dart';

/// --------------------
/// VisibilityStack & Direction
/// --------------------

enum AnimationDirection { toStart, toEnd }

class VisibilityStack {
  final Duration delay;
  Duration showItemInterval;
  AnimationDirection direction = AnimationDirection.toEnd;

  final Set<Key> _animatedKeys = {};

  VisibilityStack({
    this.delay = Duration.zero,
    this.showItemInterval = const Duration(milliseconds: 150),
  });

  /// Check if the widget with this key has already been animated
  bool isAlreadyAnimated(Key? key) {
    if (key == null) return false;
    return _animatedKeys.contains(key);
  }

  /// Add a widget key to the stack and call its animation callback
  void add(Key? key, VoidCallback onAnimate) {
    if (key == null) return;
    if (!_animatedKeys.contains(key)) {
      Future.delayed(delay + showItemInterval, onAnimate);
      _animatedKeys.add(key);
    }
  }

  void dispose() {
    _animatedKeys.clear();
  }
}

/// --------------------
/// AnimateIfVisible
/// --------------------

const double defaultVisibilityFraction = 0.025;

typedef AutoAnimatedBuilder = Widget Function(
  BuildContext context,
  Animation<double> animation,
);

class AnimateIfVisible extends StatefulWidget {
  const AnimateIfVisible({
    required Key key,
    required this.builder,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 250),
    this.reAnimateOnVisibility = false,
    this.visibleFraction = defaultVisibilityFraction,
  })  : assert(visibleFraction > 0 && visibleFraction < 1),
        super(key: key);

  final AutoAnimatedBuilder builder;
  final Duration duration, delay;
  final double visibleFraction;
  final bool reAnimateOnVisibility;

  @override
  State<AnimateIfVisible> createState() => _AnimateIfVisibleState();
}

class _AnimateIfVisibleState extends State<AnimateIfVisible>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  _VisibilityStackProvider? _wrapper;

  @override
  void initState() {
    super.initState();

    _wrapper = _VisibilityStackProvider.of(context);
    final itemAlreadyShowed =
        _wrapper?.stack?.isAlreadyAnimated(widget.key) == true &&
            !widget.reAnimateOnVisibility;

    _controller = AnimationController(
      value: itemAlreadyShowed ? 1 : 0,
      duration: widget.duration,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => VisibilityDetector(
        key: widget.key!,
        onVisibilityChanged: _visibilityChanged,
        child: widget.builder(context, _controller.view),
      );

  void _visibilityChanged(VisibilityInfo info) {
    if (info.visibleFraction > widget.visibleFraction &&
        !_controller.isCompleted) {
      Future.delayed(widget.delay, () {
        if (_wrapper?.stack != null) {
          _wrapper!.stack!.add(widget.key, () {
            if (mounted) _controller.forward();
          });
        } else {
          if (mounted) _controller.forward();
        }
      });
    } else if (info.visibleFraction <= widget.visibleFraction &&
        mounted &&
        widget.reAnimateOnVisibility &&
        !info.visibleBounds.isEmpty) {
      _controller.reverse();
    } else if (info.visibleFraction <= widget.visibleFraction &&
        mounted &&
        widget.reAnimateOnVisibility &&
        info.visibleBounds.isEmpty) {
      _controller.reset();
    }
  }
}

/// --------------------
/// AnimateIfVisibleWrapper
/// --------------------

class AnimateIfVisibleWrapper extends StatefulWidget {
  const AnimateIfVisibleWrapper({
    required this.child,
    this.delay = Duration.zero,
    this.showItemInterval = const Duration(milliseconds: 150),
    this.controller,
    Key? key,
  }) : super(key: key);

  final ScrollController? controller;
  final Widget child;
  final Duration delay, showItemInterval;

  @override
  State<AnimateIfVisibleWrapper> createState() =>
      _AnimateIfVisibleWrapperState();
}

class _AnimateIfVisibleWrapperState extends State<AnimateIfVisibleWrapper> {
  late VisibilityStack _stack;
  double _lastScrollOffset = 0;

  @override
  void initState() {
    super.initState();

    _stack = VisibilityStack(
      delay: widget.delay,
      showItemInterval: widget.showItemInterval,
    );

    if (widget.controller != null && widget.controller!.hasClients) {
      widget.controller!.addListener(_handleScrollController);
    }
  }

  @override
  void dispose() {
    _stack.dispose();
    widget.controller?.removeListener(_handleScrollController);
    super.dispose();
  }

  @override
  void didUpdateWidget(AnimateIfVisibleWrapper oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.showItemInterval != widget.showItemInterval) {
      _stack.showItemInterval = widget.showItemInterval;
    }
  }

  @override
  Widget build(BuildContext context) => _VisibilityStackProvider(
        stack: _stack,
        child: NotificationListener<ScrollNotification>(
          onNotification: _handleScrollNotifications,
          child: widget.child,
        ),
      );

  void _handleScrollController() {
    _setDirection(
      widget.controller!.offset,
      widget.controller!.position.minScrollExtent,
      widget.controller!.position.maxScrollExtent,
    );
  }

  bool _handleScrollNotifications(ScrollNotification scrollInfo) {
    _setDirection(
      scrollInfo.metrics.pixels,
      scrollInfo.metrics.minScrollExtent,
      scrollInfo.metrics.maxScrollExtent,
    );
    return true;
  }

  void _setDirection(double offset, double minExtent, double maxExtent) {
    if (offset < minExtent || offset > maxExtent) return;

    if (offset > _lastScrollOffset + 2.5) {
      _stack.direction = AnimationDirection.toEnd;
    } else if (offset < _lastScrollOffset - 2.5) {
      _stack.direction = AnimationDirection.toStart;
    }
    _lastScrollOffset = offset;
  }
}

/// --------------------
/// VisibilityStack Provider
/// --------------------

class _VisibilityStackProvider extends InheritedWidget {
  const _VisibilityStackProvider({
    required Widget child,
    required this.stack,
    Key? key,
  }) : super(key: key, child: child);

  final VisibilityStack stack;

  static _VisibilityStackProvider? of(BuildContext context) =>
      context.getElementForInheritedWidgetOfExactType<_VisibilityStackProvider>()?.widget
          as _VisibilityStackProvider?;

  @override
  bool updateShouldNotify(_VisibilityStackProvider oldWidget) =>
      oldWidget.stack != stack;
}
