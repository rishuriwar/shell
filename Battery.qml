import QtQuick
import Quickshell
import Quickshell.Services.UPower

// One line coloured by charge level. It shimmers while charging, pulses when
// nearly empty, and runs a script per mouse button (see Config).
MouseArea {
    id: root

    required property real s

    readonly property var device: UPower.displayDevice
    readonly property bool present: device.ready && device.isLaptopBattery
    readonly property real percent: present ? device.percentage * 100 : 100
    readonly property bool charging: present && device.state === UPowerDeviceState.Charging

    width: (Config.batteryWidth + Config.batteryHitPadding) * s
    height: Config.lineHitHeight * s
    hoverEnabled: true
    cursorShape: Qt.PointingHandCursor
    acceptedButtons: Qt.LeftButton | Qt.RightButton | Qt.MiddleButton | Qt.BackButton | Qt.ForwardButton
    onClicked: mouse => run(scriptFor(mouse.button))

    function scriptFor(button) {
        const scripts = Config.batteryScripts;
        switch (button) {
        case Qt.LeftButton: return scripts.left;
        case Qt.RightButton: return scripts.right;
        case Qt.MiddleButton: return scripts.middle;
        case Qt.BackButton: return scripts.back;
        case Qt.ForwardButton: return scripts.forward;
        }
        return "";
    }

    // The script is passed as an argument, never pasted into the shell code.
    // If it can't be run you get a notification instead of silence.
    function run(script) {
        if (!script)
            return;
        const path = script.startsWith("~/") ? Quickshell.env("HOME") + script.slice(1)
            : script.startsWith("/") ? script
            : Quickshell.shellPath(script);
        Quickshell.execDetached(["sh", "-c",
            'if [ -x "$1" ]; then exec "$1"; fi; notify-send "Shell" "Missing or not executable: $1"',
            "sh", path]);
    }

    Mark {
        id: line

        anchors.right: parent.right
        width: Config.batteryWidth * root.s
        radius: height / 2
        clip: true
        thickness: Config.lineThickness * root.s
        hoverThickness: Config.batteryHoverThickness * root.s
        hovered: root.containsMouse
        color: !root.present ? Config.accent
            : root.charging ? Config.batteryCharging
            : Config.batterySteps.find(step => root.percent >= step.from).color
        pulsing: root.present && !root.charging && root.percent < Config.batteryPulseBelow
        pulseMs: Config.batteryPulseMs
        pulseFloor: 0.3

        // Charging shimmer
        Rectangle {
            visible: root.charging
            width: line.width / 2
            height: line.height
            color: Qt.lighter(Config.batteryCharging, 1.6)
            opacity: 0.55

            NumberAnimation on x {
                running: root.charging
                loops: Animation.Infinite
                from: -line.width / 2
                to: line.width
                duration: Config.shimmerMs
                easing.type: Easing.InOutSine
            }
        }
    }
}
