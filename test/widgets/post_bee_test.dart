import 'package:beecount_business_ui/beecount_business_ui.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('金额空间充足时放大角色，长金额和大字号让出插画空间', (tester) async {
    Future<void> show(String amount, double scale, double width) async {
      await tester.pumpWidget(MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(scale)),
          child: Scaffold(
              body: SizedBox(
                  width: width,
                  child: PostBeeAmountRow(
                    pose: PostBeePose.hello,
                    amount: amount,
                    child:
                        FittedBox(fit: BoxFit.scaleDown, child: Text(amount)),
                  ))),
        ),
      ));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    }

    await show('¥ 126', 1, 380);
    expect(tester.getSize(find.byType(PostBee)), const Size.square(136));
    await show('¥ 123,456,789,012.34', 1, 300);
    expect(find.byType(PostBee), findsNothing);
    expect(find.text('¥ 123,456,789,012.34'), findsOneWidget);
    await show('¥ 126', 1.8, 380);
    expect(find.byType(PostBee), findsNothing);
  });

  testWidgets('已打包全部姿态，减少动态效果时直接呈现静态图', (tester) async {
    for (final pose in PostBeePose.values) {
      await tester.pumpWidget(MaterialApp(
        home: MediaQuery(
            data: const MediaQueryData(disableAnimations: true),
            child: Center(child: PostBee(pose))),
      ));
      await tester.pumpAndSettle();
      final asset =
          'packages/beecount_business_ui/assets/post_bee/${pose.name}.png';
      final bytes = await rootBundle.load(asset);
      expect(bytes.buffer.asUint8List(0, 4), [137, 80, 78, 71],
          reason: pose.name);
      final transforms = tester.widgetList<Transform>(find.descendant(
          of: find.byType(PostBee), matching: find.byType(Transform)));
      expect(transforms, isNotEmpty);
      expect(
          transforms.every((widget) => widget.transform.isIdentity()), isTrue);
    }
    expect(tester.takeException(), isNull);
  });
}
