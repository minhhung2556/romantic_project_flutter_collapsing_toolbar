import 'package:flutter_collapsing_toolbar/flutter_collapsing_toolbar.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const MyApp());

const kSampleIcons = [
  Icons.track_changes_outlined,
  Icons.receipt_long_outlined,
  Icons.wifi_protected_setup_outlined,
  Icons.add_to_home_screen_outlined,
  Icons.account_box_outlined,
];
const kSampleImages = [
  'https://images.unsplash.com/photo-1506744038136-46273834b3fb?w=600&q=70',
  'https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=600&q=70',
  'https://images.unsplash.com/photo-1441974231531-c6227db76b6e?w=600&q=70',
  'https://images.unsplash.com/photo-1470071459604-3b5ec3a7fe05?w=600&q=70',
  'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=600&q=70',
  'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=600&q=70',
];
const kSampleIconLabels = [
  'Promotions',
  'History',
  'Transfer',
  'Top up',
  'Account',
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Example',
      theme: ThemeData(colorSchemeSeed: Colors.red),
      home: const Home(),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final controller = ScrollController();
  double headerOffset = 0.0;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void _show(BuildContext context, String label) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Pressed: $label'),
          duration: const Duration(milliseconds: 1200),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top;
    return Scaffold(
      body: Container(
        margin: EdgeInsets.only(top: topPadding),
        child: Column(
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: CollapsingToolbar(
                controller: controller,
                expandedHeight: 160,
                collapsedHeight: 64,
                decorationForegroundColor: const Color(0xffd90000),
                decorationBackgroundColor: Colors.white,
                onCollapsing: (double offset) {
                  setState(() {
                    headerOffset = offset;
                  });
                },
                leading: Container(
                  margin: const EdgeInsets.only(left: 12),
                  padding: const EdgeInsets.all(4),
                  decoration: const ShapeDecoration(
                    color: Colors.white,
                    shape: CircleBorder(),
                  ),
                  child: const Icon(
                    Icons.person,
                    size: 24,
                    color: Colors.black38,
                  ),
                ),
                title: const Text(
                  'Romantic Developer',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                actions: [
                  ElevatedButton(
                    onPressed: () => _show(context, 'Search'),
                    style: ButtonStyle(
                      shape: WidgetStateProperty.all(const CircleBorder()),
                      backgroundColor: WidgetStateProperty.all(
                        Colors.transparent,
                      ),
                      elevation: WidgetStateProperty.all(0.0),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Icon(Icons.search, color: Colors.white, size: 24),
                    ),
                  ),
                ],
                featureCount: kSampleIcons.length,
                featureIconBuilder: (context, index) {
                  return Icon(
                    kSampleIcons[index],
                    size: 54,
                    color: Colors.white,
                  );
                },
                featureLabelBuilder: (context, index) {
                  return Text(
                    kSampleIconLabels[index],
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    style: const TextStyle(fontSize: 12, color: Colors.white),
                  );
                },
                featureOnPressed: (context, index) {
                  _show(context, kSampleIconLabels[index]);
                },
              ),
            ),
            Expanded(
              child: Container(
                color: Colors.white,
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  controller: controller,
                  child: Column(
                    children: [
                      SizedBox(height: headerOffset + topPadding),
                      for (final url in kSampleImages)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              url,
                              height: 220,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
