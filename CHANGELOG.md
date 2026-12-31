# Changelog

## 1.0.0
First version, based on flutter_sfs 1.2.1 by Praween Kumar.

Changed compared to flutter_sfs:
- New width rule: the width used for scaling is never wider than half the window height, but at least the width of `mobileSize`. Foldables stay close to phone size, tablets scale up. Works without a reported fold (e.g. iPhone Duo)
- Split screen is detected and scaled by the size of the window
- An iOS device held sideways is not mistaken for split screen
- Sizes are recalculated when the display size changes, e.g. when a phone is unfolded
- One design for all devices: removed `tabletSize`, `desktopSize` and `.v()`
- Only the essentials: `SfsInitBuilder` with `mobileSize` and `orientationAware`, and the extensions `.s`, `.w`, `.h` and `.r`. Everything else is removed, e.g. `.p`, `.wbox`, `.fs()`, `fontSizeRange`, `scaleByHeight`, `sfsWidth` and `mq`
- Removed `respectSystemTextScale`: it applied the text size of the system twice. Texts follow it without this setting
