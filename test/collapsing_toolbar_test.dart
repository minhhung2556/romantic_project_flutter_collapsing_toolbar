import 'package:flutter_collapsing_toolbar/flutter_collapsing_toolbar.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const _expanded = 160.0;
const _collapsed = 64.0;

class _Harness extends StatefulWidget {
  const _Harness({
    required this.controller,
    this.onPressed,
    this.useDefaultDecoration = true,
  });

  final ScrollController controller;
  final void Function(BuildContext context, int index)? onPressed;
  final bool useDefaultDecoration;

  @override
  State<_Harness> createState() => _HarnessState();
}

class _HarnessState extends State<_Harness> {
  double offset = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            CollapsingToolbar(
              controller: widget.controller,
              expandedHeight: _expanded,
              collapsedHeight: _collapsed,
              useDefaultDecoration: widget.useDefaultDecoration,
              onCollapsing: (value) => setState(() => offset = value),
              title: const Text('Title'),
              featureCount: 3,
              featureIconBuilder: (context, index) =>
                  Icon(Icons.star, key: ValueKey('icon$index')),
              featureLabelBuilder: (context, index) => Text('Label $index'),
              featureOnPressed: widget.onPressed ?? (context, index) {},
            ),
            Expanded(
              child: SingleChildScrollView(
                controller: widget.controller,
                child: Column(
                  children: [
                    SizedBox(height: offset),
                    const SizedBox(height: 2000),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  group('CollapsingToolbar', () {
    testWidgets('renders title, feature icons and labels when expanded', (
      tester,
    ) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(_Harness(controller: controller));

      expect(find.text('Title'), findsOneWidget);
      for (var i = 0; i < 3; i++) {
        expect(find.byKey(ValueKey('icon$i')), findsOneWidget);
        expect(find.text('Label $i'), findsOneWidget);
      }
      expect(find.byType(CollapsingToolbarDecoration), findsOneWidget);
      expect(
        tester.getSize(find.byType(CollapsingToolbar)).height,
        greaterThanOrEqualTo(_expanded),
      );
    });

    testWidgets('shrinks to the collapsed height when scrolled', (
      tester,
    ) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(_Harness(controller: controller));

      controller.jumpTo(500);
      await tester.pump();

      final opacity = tester.widget<Opacity>(
        find
            .ancestor(of: find.text('Title'), matching: find.byType(Opacity))
            .first,
      );
      expect(opacity.opacity, 0.0);
      final toolbarBox = find.descendant(
        of: find.byType(CollapsingToolbarDecoration),
        matching: find.byType(SizedBox),
      );
      expect(tester.getSize(toolbarBox.first).height, _collapsed);
    });

    testWidgets('reports the collapsing offset through onCollapsing', (
      tester,
    ) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(_Harness(controller: controller));

      controller.jumpTo(40);
      await tester.pump();
      final state = tester.state<_HarnessState>(find.byType(_Harness));
      expect(state.offset, 40);

      controller.jumpTo(1000);
      await tester.pump();
      expect(state.offset, _expanded - _collapsed);
    });

    testWidgets('calls featureOnPressed with the tapped index', (tester) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);
      final pressed = <int>[];
      await tester.pumpWidget(
        _Harness(
          controller: controller,
          onPressed: (context, index) => pressed.add(index),
        ),
      );

      await tester.tap(find.byKey(const ValueKey('icon1')));
      await tester.pump();
      expect(pressed, [1]);
    });

    testWidgets('can skip the default decoration', (tester) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(
        _Harness(controller: controller, useDefaultDecoration: false),
      );
      expect(find.byType(CollapsingToolbarDecoration), findsNothing);
      expect(find.text('Title'), findsOneWidget);
    });

    testWidgets('removes the scroll listener on dispose', (tester) async {
      final controller = ScrollController();
      addTearDown(controller.dispose);
      await tester.pumpWidget(_Harness(controller: controller));
      await tester.pumpWidget(const SizedBox());
      expect(tester.takeException(), isNull);
    });
  });

  group('CollapsingToolbarColorEx', () {
    test('darker subtracts a percentage of 255 and clamps at 0', () {
      const color = Color.fromRGBO(100, 50, 10, 1);
      final result = color.darker(0.1);
      expect((result.r * 255).round(), 75);
      expect((result.g * 255).round(), 25);
      expect((result.b * 255).round(), 0);
    });

    test('lighter adds a percentage of 255 and clamps at 255', () {
      const color = Color.fromRGBO(200, 100, 0, 1);
      final result = color.lighter(0.5);
      expect((result.r * 255).round(), 255);
      expect((result.g * 255).round(), 228);
      expect((result.b * 255).round(), 128);
    });

    test('keeps the alpha channel', () {
      const color = Color.fromRGBO(10, 10, 10, 0.5);
      expect(color.darker(0.1).a, closeTo(0.5, 0.01));
    });
  });
}
