# Romantic Project - Flutter Collapsing Toolbar

A collapsing toolbar with a row of feature buttons that shrinks as the user scrolls. It stands alone from your scroll view, so you can drop it into any `SingleChildScrollView`, `ListView` or other scrollable.

![Demo](./demo.gif)

## Features

- **Standalone:** it only listens to your `ScrollController`, so it works with any scrollable.
- **Built-in app bar:** `leading`, `title` and `actions` handled for you.
- **Feature buttons:** build the icon, label and press handler of each button yourself.
- **Default decoration:** an animated background drawn with overlay ellipses, which you can replace.
- **Customizable:** heights, paddings, animation curve, button style and colors.

## Usage samples

The [example](https://pub.dev/packages/flutter_collapsing_toolbar/example) shows the full screen. The samples below cover options that the example does not show.

**Use your own background instead of the default decoration**

```dart
CollapsingToolbar(
  controller: controller,
  expandedHeight: 160,
  collapsedHeight: 64,
  useDefaultDecoration: false,
  onCollapsing: (offset) => setState(() => headerOffset = offset),
  featureCount: 4,
  featureIconBuilder: (context, index) => Icon(icons[index]),
  featureLabelBuilder: (context, index) => Text(labels[index]),
  featureOnPressed: (context, index) {},
)
```

**Style the feature buttons and soften the collapse**

```dart
CollapsingToolbar(
  // ...
  animationCurve: Curves.easeOut,
  featureCollapsedFactor: 0.8,
  featureButtonStyle: ButtonStyle(
    backgroundColor: WidgetStateProperty.all(Colors.white24),
    shape: WidgetStateProperty.all(const CircleBorder()),
  ),
)
```

## Customization

`CollapsingToolbar`

| Parameter | Type | Default | Description |
|---|---|---|---|
| `controller` | `ScrollController` | required | The controller of your scroll view. It is used to calculate the animation. |
| `expandedHeight` | `double` | required | Height of the toolbar when it is fully expanded. |
| `collapsedHeight` | `double` | required | Height of the toolbar when it is fully collapsed. |
| `onCollapsing` | `Function(double offset)` | required | Called while scrolling with the collapsed distance. Use it as the top padding of your scroll view. |
| `animationCurve` | `Curve` | `Curves.easeIn` | Curve of the collapsing animation. |
| `leading` | `Widget?` | `null` | Leading widget of the app bar. |
| `title` | `Widget?` | `null` | Title of the app bar. It fades and scales while collapsing. |
| `actions` | `List<Widget>?` | `null` | Action widgets on the right of the app bar. |
| `featureIconBuilder` | `Widget Function(BuildContext context, int index)` | required | Builds the icon of a feature button. |
| `featureLabelBuilder` | `Widget Function(BuildContext context, int index)` | required | Builds the label of a feature button. It fades out while collapsing. |
| `featureCount` | `int` | required | Number of feature buttons. |
| `featureOnPressed` | `Function(BuildContext context, int index)` | required | Called when a feature button is pressed. |
| `featureButtonStyle` | `ButtonStyle?` | `null` | Style of the feature buttons. `null` uses a transparent circular button. |
| `featureCollapsedFactor` | `double` | `0.6` | Scale of the feature button row when collapsed. |
| `horizontalPadding` | `double` | `12` | Horizontal padding and margin of the whole widget. |
| `verticalPadding` | `double` | `12` | Vertical padding and margin of the whole widget. |
| `decorationBackgroundColor` | `Color` | `Colors.white` | Background color of the default decoration. |
| `decorationForegroundColor` | `Color` | `Color(0xfff42222)` | Color of the ellipses of the default decoration. |
| `useDefaultDecoration` | `bool` | `true` | Set to `false` to skip the default decoration. |

`CollapsingToolbarDecoration`

| Parameter | Type | Default | Description |
|---|---|---|---|
| `child` | `Widget` | required | Your `CollapsingToolbar`. |
| `backgroundColor` | `Color` | required | Background color. |
| `foregroundColor` | `Color` | required | Color of the overlay ellipses. |
| `animationValue` | `double` | required | Value from 1 (expanded) to 0 (collapsed). |

## Development environment

```
Flutter 3.50.1 (channel stable), Dart 3.14.0
```

Requires Flutter >= 3.47.0. This package uses [`material_ui`](https://pub.dev/packages/material_ui) instead of `package:flutter/material.dart`. If your app still imports `package:flutter/material.dart`, see the [migration guide](https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui).
