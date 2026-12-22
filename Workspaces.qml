pragma ComponentBehavior: Bound

import QtQuick
import Quickshell.Hyprland

// Workspaces 1–9 as lines: hidden when empty, dim when occupied, bright when
// shown on this screen, blinking when urgent. Click to switch.
Row {
    id: root

    required property real s
    required property string screenName

    // The dispatcher syntax depends on whether Hyprland uses a Lua config.
    function switchTo(number) {
        Hyprland.dispatch(Hyprland.usingLua
            ? `hl.dsp.focus({ workspace = ${number} })`
            : `workspace ${number}`);
    }

    Repeater {
        model: Config.workspaceCount

        // The gap belongs to the slot, so there are no dead spots between lines.
        MouseArea {
            id: slot

            required property int index
            readonly property int number: index + 1
            readonly property var workspace: Hyprland.workspaces.values.find(w => w.id === number) ?? null
            readonly property bool shownHere: (workspace?.active ?? false) && workspace.monitor?.name === root.screenName
            readonly property bool occupied: (workspace?.toplevels.values.length ?? 0) > 0
            readonly property bool urgent: workspace?.urgent ?? false

            width: (Config.workspaceWidth + Config.workspaceGap) * root.s
            height: Config.lineHitHeight * root.s
            hoverEnabled: true
            cursorShape: Qt.PointingHandCursor
            onClicked: root.switchTo(number)

            Mark {
                width: Config.workspaceWidth * root.s
                thickness: Config.lineThickness * root.s
                hoverThickness: Config.workspaceHoverThickness * root.s
                hovered: slot.containsMouse
                color: slot.urgent ? Config.urgent : Config.accent
                strength: slot.shownHere ? 1
                    : slot.occupied ? (slot.containsMouse ? 0.85 : 0.55)
                    : (slot.containsMouse ? 0.35 : 0)
                pulsing: slot.urgent
                pulseMs: Config.urgentBlinkMs
                pulseFloor: 0.25
            }
        }
    }
}
