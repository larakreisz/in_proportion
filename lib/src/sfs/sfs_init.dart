// Based on flutter_sfs by Praween Kumar (Apache License 2.0).
// Changed by Lara Sophie Kreisz, see CHANGELOG.md.

import 'dart:async';

import 'package:flutter/widgets.dart';

import 'sfs.dart';

/// Scales the sizes of your app to the screen. Wrap your `MaterialApp` or
/// `CupertinoApp` in it.
class SfsInitBuilder extends StatefulWidget {
  const SfsInitBuilder({
    super.key,
    required this.builder,
    this.child,
    this.mobileSize = const Size(350, 650),
    this.orientationAware = false,
  });

  /// Builds your app.
  final TransitionBuilder builder;

  /// Passed on to [builder].
  final Widget? child;

  /// The size of the screen you designed for.
  final Size mobileSize;

  /// Uses the full height instead of half of it, when the window is wider than
  /// high in split screen.
  final bool orientationAware;

  @override
  State<SfsInitBuilder> createState() => _SfsInitBuilderState();
}

class _SfsInitBuilderState extends State<SfsInitBuilder>
    with WidgetsBindingObserver {
  MediaQueryData? _mediaQueryData;
  late Size _displaySize;
  Timer? _debounceTimer;

  Size _getDisplaySize() {
    final view = View.of(context);
    return view.display.size / view.devicePixelRatio;
  }

  void _updateTree(Element element) {
    element.markNeedsBuild();
    element.visitChildren(_updateTree);
  }

  void _handleMetricsChange() {
    if (!mounted) return;

    final mediaQueryData = MediaQueryData.fromView(View.of(context));
    final displaySize = _getDisplaySize();

    if (displaySize != _displaySize ||
        mediaQueryData.size != _mediaQueryData!.size) {
      setState(() {
        _mediaQueryData = mediaQueryData;
        _displaySize = displaySize;
      });
      _updateTree(context as Element);
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_mediaQueryData == null) {
      _mediaQueryData = MediaQueryData.fromView(View.of(context));
      _displaySize = _getDisplaySize();
    } else {
      _handleMetricsChange();
    }
  }

  @override
  void didChangeMetrics() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(
      const Duration(milliseconds: 150),
      _handleMetricsChange,
    );
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mediaQueryData = _mediaQueryData!;

    SFS.init(
      mediaQueryData: mediaQueryData,
      displaySize: _displaySize,
      mobileSize: widget.mobileSize,
      orientationAware: widget.orientationAware,
    );

    return MediaQuery(
      data: mediaQueryData,
      // Keeps the old size of the app until the sizes are recalculated, so that
      // the layout and the sizes change at the same moment.
      child: FittedBox(
        fit: BoxFit.none,
        child: SizedBox.fromSize(
          size: mediaQueryData.size,
          child: Builder(
            builder: (context) => widget.builder(context, widget.child),
          ),
        ),
      ),
    );
  }
}
