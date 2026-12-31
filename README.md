# in_proportion

**Looks right on your phone. Looks right on theirs.**

You design your app on a Google Pixel 10 Pro, and everything sits exactly where you want it. Then you open it on a Xiaomi Mi 10 Pro, a Samsung Galaxy A20e or an iPhone, and something looks off. A card almost touches the edge. A title suddenly needs two lines. The spacing that felt airy now feels cramped.

You didn't make a mistake. The proportions of your design changed, because the screen did. Every Flutter developer who has tested an app on a second phone knows this moment.

## Why it happens

Phones look alike, but their screens aren't equally wide, and Flutter doesn't scale your sizes. A card with `width: 360` is 360 wide everywhere:

| Phone | Screen width | Space left beside the card | With `360.w` |
|---|---|---|---|
| Google Pixel 10 Pro (your design) | 411 | 51 | 51 |
| iPhone 17 Pro | 402 | 42 | 50 |
| Samsung Galaxy S24 | 360 | **0** | 45 |

The same card, and on the Galaxy S24 its margin is gone. On foldables and tablets, the difference gets even bigger.

`in_proportion` fixes this. You tell it which screen you designed for, and it scales your sizes for all the others:

- **Phones:** your design keeps its proportions, on narrower and on wider phones
- **Foldables** like iPhone Duo or Galaxy Z Fold: sizes stay close to those on a phone, instead of blowing up when the device is unfolded
- **Tablets:** the design grows with the screen

## Getting started

Add the package to your `pubspec.yaml`:

```yaml
dependencies:
  in_proportion:
    git:
      url: https://github.com/larakreisz/in_proportion.git
      ref: v1.0.0
```

Wrap your app once and pass the size of the screen you designed for:

```dart
import 'package:flutter/material.dart';
import 'package:in_proportion/in_proportion.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return SfsInitBuilder(
      // The screen you designed for, here a Google Pixel 10 Pro. Replace it with
      // the size of your own device: MediaQuery.sizeOf(context) tells you.
      mobileSize: const Size(411.4, 918.1),
      orientationAware: true,
      builder: (context, child) => const MaterialApp(home: HomeScreen()),
    );
  }
}
```

Then add an extension to your sizes:

```dart
Container(
  width: 160.w,
  padding: EdgeInsets.all(16.w),
  decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.r)),
  child: Text('Hello', style: TextStyle(fontSize: 16.s)),
)
```

## Extensions

| Extension | Use it for |
|---|---|
| `16.s` | Text size, between 5 and 50 |
| `16.w` | Width, gaps and padding |
| `16.h` | Height, relative to the height of `mobileSize` |
| `16.r` | Corner radius |

`.w` and `.h` both follow the width of the screen, so shapes don't get distorted. `16.w` is exactly 16 on the screen you designed for. `16.h` is not: use it when you think in parts of the screen height.

## How it scales

The width used for scaling is the width of the window, but

- never more than half the height of the window
- and never limited to less than the width of `mobileSize`

This is why an unfolded phone, which is almost square, doesn't get huge sizes. It only needs the size of the window, so it also works on devices that don't report a fold. In split screen, the width is limited by the size of the window alone.

## Good to know

The package keeps your design at the right size, but it can't create space. On very short screens, such as the outer screen of a flip phone, your content still needs to scroll.

## Credits

`in_proportion` is based on [flutter_sfs](https://github.com/praween-link/flutter_sfs) by Praween Kumar, licensed under the Apache License 2.0.

It was created to add dedicated support for foldables, which flutter_sfs does not include: designs made for phones keep their intended size on unfolded devices such as iPhone Duo, Google Pixel 9 Pro Fold, Samsung Galaxy Z Fold8, ... . All differences are listed in the [changelog](CHANGELOG.md).
