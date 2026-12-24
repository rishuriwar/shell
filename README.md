# shell

A near-invisible top bar for Hyprland, built with Quickshell. Thin marks sit on
the top edge of every screen and only show detail when you hover them. It
reserves no space and only takes input where the marks and the open card are.

| Where      | At rest                                                                                     | Hover and click                  |
|------------|---------------------------------------------------------------------------------------------|----------------------------------|
| Top left   | Workspaces 1–9: hidden if empty, dim if occupied, bright if shown, blinking red if urgent   | Click to switch; scroll for brightness/volume |
| Top centre | Time as pips: hours left, 5-minute steps right. A bar is 3, a dash is 1                     | Time and date; click to close    |
| Top right  | Battery: colour by charge, shimmers while charging, pulses under 10%                        | Each mouse button can run a script |

## Run

Needs Quickshell 0.3 or newer, Hyprland, UPower, `notify-send`, `swayosd-client`
and the Outfit font.

```sh
qs -p /path/to/this/folder
```

## Configure

Colours, sizes, timings and click scripts are in `Config.qml`. Scripts must be
executable. A script path can be a full path, start with `~/`, or be relative to
this folder.

Scrolling workspace lines 1–2 adjusts brightness, and lines 4–9 adjust volume;
line 3 does nothing on scroll. Scroll up increases the value and scroll down
decreases it. The defaults use `swayosd-client --brightness ±1` and
`swayosd-client --output-volume ±2`. Change `workspaceBrightnessCount`,
`workspaceVolumeCount`, `brightnessStep`, `volumeStep`, `brightnessCommand` or
`volumeCommand` in `Config.qml` to customise this.

12-hour time, seconds, reduced motion, font and card opacity are read from
`~/.local/state/ricelin/flags.json`, if it exists:

```json
{ "time12h": false, "clockSeconds": false, "reduceMotion": false, "uiFont": "", "pillOpacity": 1.0 }
```

## Files

| File             | What it does                                    |
|------------------|-------------------------------------------------|
| `shell.qml`      | Puts one `Bar` on each screen                   |
| `Bar.qml`        | The overlay window and its input mask           |
| `Clock.qml`      | Hover behaviour and the card                    |
| `Pips.qml`       | Draws the time as marks                         |
| `Workspaces.qml` | The nine workspace lines                        |
| `Battery.qml`    | Battery line and click actions                  |
| `Mark.qml`       | The thin line shared by workspaces and battery  |
| `Config.qml`     | Every setting                                   |
