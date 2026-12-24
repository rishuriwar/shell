pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Io

// Every setting for the shell. Sizes are pixels on a 1080p screen; each bar
// scales them to its own screen height.
Singleton {
    // ── Colours ─────────────────────────────────────────────────────────
    readonly property color accent: "#c8ccd4" // pips and workspaces
    readonly property color urgent: "#e25a5a"
    readonly property color text: "#f1f2f4"
    readonly property color textDim: "#92959c"
    readonly property color cardTop: "#3a3c40"
    readonly property color cardBottom: "#2d2f33"
    readonly property color cardBorder: "#484b51"
    readonly property color shadow: Qt.rgba(0, 0, 0, 0.5)

    // Battery: one colour while charging, otherwise by charge level (the first
    // step reached wins).
    readonly property color batteryCharging: accent
    readonly property var batterySteps: [
        { from: 60, color: "#7fae8c" }, // green
        { from: 40, color: "#a8b07a" }, // yellow-green
        { from: 30, color: "#c9a35a" }, // yellow
        { from: 10, color: "#c97f4f" }, // orange
        { from: 0, color: "#c0584f" } //   red
    ]
    readonly property int batteryPulseBelow: 10

    // ── Timing (ms) ─────────────────────────────────────────────────────
    readonly property real motionScale: flags.reduceMotion ? 0.4 : 1
    readonly property int hoverMs: 100 * motionScale
    readonly property int morphMs: 220 * motionScale
    readonly property var morphCurve: [0.16, 1, 0.3, 1, 1, 1]
    readonly property int colorMs: 200
    readonly property int closeDelayMs: 300
    readonly property int urgentBlinkMs: 600
    readonly property int batteryPulseMs: 900
    readonly property int shimmerMs: 1600

    // ── Lines (workspaces and battery) ──────────────────────────────────
    readonly property real lineThickness: 2
    readonly property real lineHitHeight: 5 // strip along the edge that takes input

    // ── Workspaces, top left ────────────────────────────────────────────
    readonly property int workspaceCount: 9
    readonly property real workspaceWidth: 18
    readonly property real workspaceGap: 3.5
    readonly property real workspaceHoverThickness: 5

    // Scrolling a workspace line adjusts brightness or volume instead of
    // switching it. The first `workspaceBrightnessCount` lines (1-based) are
    // brightness, the last `workspaceVolumeCount` are volume; any line in the
    // middle does nothing on scroll. Up raises, down lowers. The command
    // prefixes can be swapped for another OSD tool.
    readonly property int workspaceBrightnessCount: 2
    readonly property int workspaceVolumeCount: 7
    readonly property int brightnessStep: 5
    readonly property int volumeStep: 5
    readonly property string brightnessCommand: "swayosd-client --brightness"
    readonly property string volumeCommand: "swayosd-client --output-volume"

    // ── Battery, top right ──────────────────────────────────────────────
    readonly property real batteryWidth: 12
    readonly property real batteryHitPadding: 4 // extra width that takes input
    readonly property real batteryHoverThickness: 4

    // Scripts run by clicking the battery line: a full path, ~/…, or a path
    // starting at this folder. "" does nothing.
    readonly property var batteryScripts: ({
        left: "~/dotfiles/scripts/vicinaetoggle.sh",
        right: "~/dotfiles/scripts/osk.sh",
        middle: "~/dotfiles/scripts/tts-edge.sh",
        back: "",
        forward: ""
    })

    // ── Clock, top centre ───────────────────────────────────────────────
    readonly property real pipBarWidth: 15
    readonly property real pipDashWidth: 7
    readonly property real pipSpacing: 4
    readonly property real pipDividerGap: 26
    readonly property real pipDividerHeight: 12
    readonly property real clockHitPadding: 8 // extra width that takes input

    readonly property real cardTopMargin: 8
    readonly property real cardHeight: 58
    readonly property real cardPadding: 60
    readonly property real cardRadius: 7
    readonly property real cardOpacity: Math.min(flags.pillOpacity, 0.88)
    readonly property real timeSize: 22
    readonly property real dateSize: 10.5
    readonly property string font: Qt.fontFamilies().includes(flags.uiFont) ? flags.uiFont : "Outfit"
    readonly property bool time12h: flags.time12h
    readonly property bool showSeconds: flags.clockSeconds

    // ── User toggles ────────────────────────────────────────────────────
    // Read (never written) from the Ricelin flags file, and reloaded when it
    // changes. The file is optional; these are the defaults without it.
    FileView {
        path: (Quickshell.env("XDG_STATE_HOME") || Quickshell.env("HOME") + "/.local/state") + "/ricelin/flags.json"
        blockLoading: true
        watchChanges: true
        printErrors: false
        onFileChanged: reload()

        JsonAdapter {
            id: flags

            property bool time12h: false
            property bool clockSeconds: false
            property bool reduceMotion: false
            property string uiFont: ""
            property real pillOpacity: 1.0
        }
    }
}
