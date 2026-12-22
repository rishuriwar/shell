pragma ComponentBehavior: Bound

import QtQuick

// The time as marks either side of a divider: hours (12-hour) on the left,
// five-minute steps on the right. A long bar counts 3, a dash counts 1, and
// bars sit next to the divider. Each side has room for 11, so the divider
// stays put as the time changes.
Item {
    id: root

    required property real s
    required property int hours
    required property int minutes

    readonly property real sideWidth: (3 * Config.pipBarWidth + 2 * Config.pipDashWidth + 4 * Config.pipSpacing) * s

    implicitWidth: 2 * (sideWidth + Config.pipDividerGap * s) + divider.width
    implicitHeight: Config.pipDividerHeight * s

    component Side: Row {
        id: side

        required property real s
        required property int units
        readonly property int bars: Math.floor(units / 3)

        spacing: Config.pipSpacing * s

        Repeater {
            model: side.bars + side.units % 3

            Rectangle {
                required property int index

                width: (index < side.bars ? Config.pipBarWidth : Config.pipDashWidth) * side.s
                height: Config.lineThickness * side.s
                radius: height / 2
                color: Config.accent
                opacity: 0.9
            }
        }
    }

    Side {
        anchors.right: divider.left
        anchors.rightMargin: Config.pipDividerGap * root.s
        layoutDirection: Qt.RightToLeft
        s: root.s
        units: root.hours % 12
    }

    Rectangle {
        id: divider

        anchors.horizontalCenter: parent.horizontalCenter
        width: 1
        height: parent.height
        color: Config.accent
        opacity: 0.25
    }

    Side {
        anchors.left: divider.right
        anchors.leftMargin: Config.pipDividerGap * root.s
        s: root.s
        units: Math.floor(root.minutes / 5)
    }
}
