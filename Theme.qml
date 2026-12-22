pragma Singleton
import QtQuick
import Quickshell

/**

* Pill palette. Two sources: the curated washi/flame hex below is the identity
* and the default, used whenever the dynamic-palette flag is off. With the flag
* on, the surfaces and the whole accent ramp follow the wallpaper through the
* matugen-fed `Dyn` singleton, while the text family, light veils and shadow
* stay locked here so copy keeps its contrast on any generated background. Each
* token is a single ternary, so static mode renders byte-identical to the fixed
* theme and only the colours that should breathe with the wallpaper do.
  */
  Singleton {
  readonly property bool dyn: Flags.paletteMode !== "static"

  /**

  * Cool blue-white accent based around #6f89ba.
    */
    readonly property color onGlow: dyn ? Dyn.primary : "#d9dce2"

  readonly property color verm:     dyn ? Qt.darker(Dyn.primary, 1.18) : "#b8bdc7"
  readonly property color vermLit:  dyn ? Dyn.primary : "#c8ccd4"
  readonly property color vermDeep: dyn ? Dyn.primaryContainer : "#a3a9b4"

  readonly property color cream:    dyn ? Dyn.cream : "#f1f2f4"
  readonly property color bright:   dyn ? Dyn.bright : "#ffffff"
  readonly property color dim:      dyn ? Dyn.dim : "#92959c"

  readonly property color cardTop:  dyn ? Dyn.surfaceContainerHigh : "#3a3c40"
  readonly property color cardBot:  dyn ? Dyn.surfaceContainerLow : "#2d2f33"
  readonly property color border:   dyn ? Dyn.outlineVariant : "#484b51"

  readonly property color shadow: Qt.rgba(0, 0, 0, 0.55)

  readonly property color tileBg: dyn ? Dyn.surface : "#282a2e"

  readonly property color subtle:  dyn ? Dyn.subtle : "#c0c3c9"
  readonly property color faint:   dyn ? Dyn.faint : "#858991"
  readonly property color iconDim: dyn ? Dyn.iconDim : "#d2d4d9"

  readonly property color hair:     Qt.alpha(cream, 0.13)
  readonly property color hairSoft: Qt.alpha(cream, 0.08)
  readonly property color sheen:    Qt.alpha(cream, 0.07)

  readonly property color vermDim:     dyn ? Qt.darker(Dyn.primary, 1.5) : "#7d828b"
  readonly property color vermDimDeep: dyn ? Qt.darker(Dyn.primary, 2.2) : "#5e626a"
  readonly property color vermBurn:    dyn ? Qt.darker(Dyn.primaryContainer, 1.1) : "#858a93"

  readonly property color tickRest: dyn ? Dyn.tickRest : "#d7d9de"

  readonly property color threadBg: Qt.alpha(cream, 0.13)

  readonly property color flameCore: dyn ? Qt.lighter(onGlow, 1.03) : "#f3f4f6"
  readonly property color flameGlow: dyn ? onGlow : "#d9dce2"

  /**

  * Flame canvas ramp: literal hex strings (color type won't work), fed
  * directly to Canvas addColorStop/strokeStyle. A color property serializes
  * to #aarrggbb and corrupts the gradient render, so the dynamic branch passes
  * matugen's raw hex strings through untouched rather than any Qt.darker math.
    */
    readonly property string flameInk:   dyn ? Dyn.primary : "#c8ccd4"
    readonly property string flameEmber: dyn ? Dyn.primaryContainer : "#a3a9b4"
    readonly property string flameBurn:  dyn ? Dyn.primaryContainer : "#858a93"
    readonly property string flameTip:   dyn ? Dyn.onPrimaryContainer : "#e4e6e9"

  readonly property color todayWarm: dyn ? onGlow : "#e4e6e9"

  readonly property color ghost: dyn ? Dyn.surfaceContainerHighest : "#555960"

  readonly property color frameBg:     Qt.alpha(cream, 0.055)
  readonly property color frameBorder: Qt.alpha(cream, 0.10)
  readonly property color creamMenu:   Qt.alpha(cream, 0.82)

  readonly property real shadowOpacity: 0.5

  readonly property var fontFamilies: Qt.fontFamilies()
  readonly property string font: (Flags.uiFont.length > 0 && fontFamilies.indexOf(Flags.uiFont) >= 0) ? Flags.uiFont : "Outfit"
  readonly property string fontJp: "Zen Kaku Gothic New"

  /**

  * MPRIS trackArtists arrives as a JS array from some players and as a
  * plain string from others (Spotify); calling join on the string throws
  * and kills the whole binding. Handles both, falls back to trackArtist.
    */
    function joinArtists(artists, single) {
    if (artists && typeof artists.join === "function" && artists.length > 0)
    return artists.join(", ");
    if (artists && String(artists).length > 0)
    return String(artists);
    return single ? String(single) : "";
    }
    }

