import 'dart:math' as math;

import 'package:beecount_ui/beecount_ui.dart';
import 'package:flutter/material.dart';

/// One illustration per business context. Short gestures only run on entry or
/// an explicit change of context, never on amount or keyboard rebuilds.
enum PostBeePose {
  hello(520, 136, Color(0xfffff1cc), Color(0xff59482c)),
  inspect(380, 110, Color(0xffe7eff7), Color(0xff283d55)),
  write(300, 88, Color(0xffffefb0), Color(0xff504529)),
  coin(360, 108, Color(0xffcde8db), Color(0xff254a43)),
  letter(420, 100, Color(0xffe3eafb), Color(0xff344261)),
  cheer(500, 42, Color(0xfffff1cc), Color(0xff59482c));

  const PostBeePose(this.ms, this.size, this.light, this.dark);
  final int ms;
  final double size;
  final Color light, dark;

  Color surface(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;
}

class PostBee extends StatefulWidget {
  const PostBee(this.pose, {super.key, this.size, this.motionKey});
  final PostBeePose pose;
  final double? size;
  final Object? motionKey;

  @override
  State<PostBee> createState() => _PostBeeState();
}

class _PostBeeState extends State<PostBee> with SingleTickerProviderStateMixin {
  late final controller = AnimationController(vsync: this);
  bool active = false;

  void play() {
    controller.duration = Duration(milliseconds: widget.pose.ms);
    if (active) controller.forward(from: 0);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final next =
        TickerMode.of(context) && !MediaQuery.disableAnimationsOf(context);
    if (next == active) return;
    active = next;
    if (active) {
      play();
    } else {
      controller.stop();
      controller.value = 1;
    }
  }

  @override
  void didUpdateWidget(covariant PostBee oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.pose != widget.pose ||
        oldWidget.motionKey != widget.motionKey) {
      play();
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = widget.size ?? widget.pose.size;
    return ExcludeSemantics(
        child: IgnorePointer(
            child: SizedBox.square(
      dimension: size,
      child: AnimatedBuilder(
        animation: controller,
        child: Image.asset('assets/post_bee/${widget.pose.name}.png',
            package: 'beecount_business_ui',
            fit: BoxFit.contain,
            cacheWidth: (size * MediaQuery.devicePixelRatioOf(context))
                .ceil()
                .clamp(1, 512)
                .toInt(),
            filterQuality: FilterQuality.medium),
        builder: (_, child) {
          final swing = active ? math.sin(controller.value * math.pi) : 0.0;
          final (dx, dy, angle) = switch (widget.pose) {
            PostBeePose.hello => (-2.0, -3.0, -.055),
            PostBeePose.inspect => (-3.0, 0.0, -.085),
            PostBeePose.write => (-1.0, 2.0, -.052),
            PostBeePose.coin => (0.0, -2.0, .036),
            PostBeePose.letter => (0.0, 0.0, -.051),
            PostBeePose.cheer => (0.0, -5.0, -.095),
          };
          return Transform.translate(
              offset: Offset(dx * swing, dy * swing),
              child: Transform.rotate(angle: angle * swing, child: child));
        },
      ),
    )));
  }
}

/// Reserve space for the formatted number, yielding the illustration first on
/// narrow screens, with large accessibility type, or long currency expressions.
class PostBeeAmountRow extends StatelessWidget {
  const PostBeeAmountRow(
      {super.key,
      required this.pose,
      required this.amount,
      required this.child,
      this.motionKey,
      this.maxExtent,
      this.showBee = true});
  final PostBeePose pose;
  final String amount;
  final Widget child;
  final Object? motionKey;
  final bool showBee;
  final double? maxExtent;

  @override
  Widget build(BuildContext context) {
    if (!showBee) return child;
    return LayoutBuilder(builder: (context, constraints) {
      final scale = MediaQuery.textScalerOf(context);
      final measure = TextPainter(
          text: TextSpan(
              text: amount,
              style:
                  const TextStyle(fontSize: 38, fontWeight: FontWeight.w700)),
          textScaler: scale,
          textDirection: Directionality.of(context))
        ..layout();
      final reserved = math.max(measure.width + 12, scale.scale(118));
      measure.dispose();
      final extent = math.min(math.min(pose.size, maxExtent ?? pose.size),
          constraints.maxWidth - reserved - 8);
      if (extent < 52 || scale.scale(16) > 25) return child;
      return Row(children: [
        Expanded(child: child),
        const SizedBox(width: 8),
        PostBee(pose, size: extent, motionKey: motionKey)
      ]);
    });
  }
}

/// Use the host's surface and blur for user-selected translucent skins.
Widget? postBeeBackground(BuildContext context, PostBeePose pose) {
  if (BeeCardTheme.of(context).surface.a < .99) return null;
  return ColoredBox(color: pose.surface(context));
}
