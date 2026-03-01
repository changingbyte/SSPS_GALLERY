// 🐦 Flutter imports:
import 'package:flutter/widgets.dart';

// 🌎 Project imports:
import 'debouncer_handler.dart';

typedef TapDebouncerFunc = Future<void> Function();

/// Tap debouncer widget
class TapDebouncer extends StatefulWidget {
  const TapDebouncer({
    super.key,
    required this.builder,
    this.waitBuilder,
    this.onTapUp,
    this.onTapDown,
    this.cooldown,
  });

  /// Pass this time to constructor if want to allow only one tap and
  /// then disable button forever
  static const Duration kNeverCooldown = Duration(days: 100000000);

  /// Function that builds button
  /// context is current context
  /// onTap is function to pass to SomeButton or InkWell
  final Widget Function(
    BuildContext context,
    TapDebouncerFunc? onTapUp,
    TapDebouncerFunc? onTapDown,
  ) builder;

  /// Function that builds special button in wait state
  /// context is current context
  /// child is widget returning from builder method with onTap equal null
  final Widget Function(BuildContext context, Widget child)? waitBuilder;

  /// Function to call on tap up
  final Future<void> Function()? onTapUp;

  /// Function to call on tap down
  final Future<void> Function()? onTapDown;

  /// Cooldown duration - delay after onTap executed (successfully or not)
  final Duration? cooldown;

  @override
  State<TapDebouncer> createState() => _TapDebouncerState();
}

class _TapDebouncerState extends State<TapDebouncer> {
  final DebouncerHandler _tapDebouncerHandler = DebouncerHandler();

  @override
  void dispose() {
    _tapDebouncerHandler.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) => StreamBuilder<bool>(
        initialData: false,
        stream: _tapDebouncerHandler.busyStream,
        builder: (BuildContext context, AsyncSnapshot<bool> snapshot) {
          if (snapshot.hasError) {
            throw StateError(
              '_tapDebouncerHandler.busy has error=${snapshot.error}',
            );
          }

          final isBusy = snapshot.data!;

          if (!isBusy) {
            final onTapUp = widget.onTapUp;
            final onTapDown = widget.onTapDown;

            return widget.builder(
              context,
              onTapUp == null
                  ? () async {}
                  : () async => _tapDebouncerHandler.onTap(
                        () async {
                          await onTapUp();

                          final cooldown = widget.cooldown;

                          if (cooldown != null) {
                            await Future<void>.delayed(cooldown);
                          }
                        },
                      ),
              onTapDown == null
                  ? () async {}
                  : () async => _tapDebouncerHandler.onTap(
                        () async {
                          await onTapDown();

                          final cooldown = widget.cooldown;

                          if (cooldown != null) {
                            await Future<void>.delayed(cooldown);
                          }
                        },
                      ),
            );
          }
          return widget.builder(context, () async {}, () async {});
          // final disabledChild = widget.builder(context, null);

          // if (widget.waitBuilder == null) {
          //   return disabledChild;
          // } else {
          // return widget.waitBuilder!(context, disabledChild);
          //   }
        },
      );
}
