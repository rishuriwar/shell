import QtQuick

// A thin line hanging from the top edge. It thickens on hover and can pulse to
// ask for attention.
Rectangle {
    id: root

    property bool hovered: false
    property real thickness
    property real hoverThickness
    property real strength: 1 // opacity while not pulsing
    property bool pulsing: false
    property int pulseMs
    property real pulseFloor
    property real pulse: 1

    height: hovered ? hoverThickness : thickness
    opacity: pulsing ? pulse : strength

    Behavior on height {
        NumberAnimation { duration: Config.hoverMs; easing.type: Easing.OutQuad }
    }
    Behavior on strength {
        NumberAnimation { duration: Config.hoverMs }
    }
    Behavior on color {
        ColorAnimation { duration: Config.colorMs }
    }

    SequentialAnimation on pulse {
        running: root.pulsing
        loops: Animation.Infinite

        NumberAnimation { from: 1; to: root.pulseFloor; duration: root.pulseMs / 2; easing.type: Easing.InOutSine }
        NumberAnimation { from: root.pulseFloor; to: 1; duration: root.pulseMs / 2; easing.type: Easing.InOutSine }
    }
}
