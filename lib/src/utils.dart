// Based on flutter_sfs by Praween Kumar (Apache License 2.0).
// Changed by Lara Sophie Kreisz, see CHANGELOG.md.

import 'sfs/sfs.dart';

extension FontSizeExtension on num {
  /// Text size, between 5 and 50. `Text` additionally follows the text size set
  /// in the system.
  double get s => SFS.font(this);
}

extension CardSizeExtension on num {
  /// Width.
  double get w => SFS.w(this);

  /// Height, relative to the height of `mobileSize`.
  double get h => SFS.h(this);

  /// Corner radius, the same as [w].
  double get r => SFS.w(this);
}
