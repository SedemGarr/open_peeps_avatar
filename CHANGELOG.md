## 0.4.0

- Tapping a locked item now shows the hint inside the studio, above its sheet or dialog. It used to go to the app's `ScaffoldMessenger`, whose snackbars sit underneath, so nobody saw it.
- New `PeepStudio.lockedMessage` sets the hint's text per item. **Behaviour change:** `onLockedTap` no longer replaces the hint; it's now only a notification (for analytics, say). If you showed your own message from it, move the text to `lockedMessage`.
- Picking the outfit or pose that's already selected no longer leaves the preview to switch between sticker and full body by itself at the next rebuild.
- Option thumbnails stay visible on dark themes: when the look's pen colour has too little contrast with the tile (black ink on a dark card), they're drawn in a readable ink instead. The "Auto", "Classic" and "Plain" labels pick a readable colour too.
- New `PeepTheme.contrast(a, b)`: the WCAG contrast ratio of two colours.

## 0.3.0

- Built on the `material_ui` package instead of `package:flutter/material.dart`, which Flutter 3.47 deprecated. `PeepTheme` is now a `material_ui` `ThemeExtension`, so add it to a `material_ui` `ThemeData`. Apps still on `package:flutter/material.dart` should stay on 0.2.x.
- Needs Flutter 3.47 or later.

## 0.2.3

- `AvatarLook.decode` no longer throws a `RangeError` on a malformed code (such as one read back from storage); out-of-range parts wrap round instead. Valid codes decode exactly as before.
- `PeepGenerator` can now pick the last head, face, facial hair and accessory in each set; it never chose them before.
- `.DS_Store` files are no longer shipped inside the assets.

## 0.2.2

- `PeepStudio.onClose` and `onStats` now run just after the studio is disposed rather than during it, so they can call `setState` or update state without throwing.

## 0.2.1

- The studio's pattern tiles were blank apart from Plain; they now show each pattern.

## 0.2.0

- `PeepCutout`: a die-cut outline around any peep, so dark-ink peeps stand out on dark backgrounds.
- `PeepCapture` and `PeepCaptureController`: capture a peep (or a whole share card) as an image or PNG bytes.
- `semanticLabel` on `PeepSticker`, `PeepCard` and `PeepFigure`. Peeps without one are now hidden from screen readers instead of exposing an unlabelled image per SVG part.
- `PeepSticker.reservePropSpace` grows the sticker to fit its crown or sparkle, which otherwise draws outside it.

## 0.1.1

- Add an Open Peeps illustration to the README.

## 0.1.0

- Initial release.
- `AvatarLook`: head, face, facial hair, accessory, skin, pen colour, outfit, pose, background and pattern in one int, backwards compatible with `open_peeps`' v1 serializer.
- `PeepSticker`, `PeepCard`, `PeepFigure`, `PeepBust`, `PeepPortrait` and `PeepAvatar` widgets, with moods and props.
- `PeepStudio` editor with shuffle, undo, saved looks and locked items; text, icons and widgets are customisable.
- `PeepTheme` theme extension and configurable `AvatarUnlocks`.
