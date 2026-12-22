pragma ComponentBehavior: Bound

import QtQuick
import QtQuick.Effects
import Quickshell

// Time as pips at rest. Hovering morphs them into a card with time and date,
// and clicking shuts it again.
//
// This item's bounds are the hover area. While open they always contain the
// idle bounds, so opening the card can never push the pointer outside and make
// it flicker shut again.
Item {
    id: root

    required property real s

    property bool open: false
    property real progress: open ? 1 : 0 // 0 = pips, 1 = card; drives the whole morph

    readonly property real idleWidth: pips.width + 2 * Config.clockHitPadding * s
    readonly property real idleHeight: pips.height
    readonly property real cardY: Config.cardTopMargin * s
    readonly property real cardWidth: label.implicitWidth + 2 * Config.cardPadding * s
    readonly property real cardHeight: Config.cardHeight * s

    width: open ? Math.max(idleWidth, cardWidth) : idleWidth
    height: open ? Math.max(idleHeight, cardY + cardHeight) : idleHeight

    function mix(from, to) {
        return from + (to - from) * progress;
    }

    Behavior on progress {
        NumberAnimation {
            duration: Config.morphMs
            easing.type: Easing.BezierSpline
            easing.bezierCurve: Config.morphCurve
        }
    }

    HoverHandler {
        onHoveredChanged: {
            if (hovered) {
                closeDelay.stop();
                root.open = true;
            } else {
                closeDelay.restart();
            }
        }
    }

    Timer {
        id: closeDelay

        interval: Config.closeDelayMs
        onTriggered: root.open = false
    }

    // A click shuts the card, for when it opens in the way of something. It
    // stays shut until the pointer leaves and comes back. Touchscreens are left
    // out: a quick tap there would hide the card before you could read it.
    TapHandler {
        acceptedDevices: PointerDevice.AllDevices & ~PointerDevice.TouchScreen
        acceptedButtons: Qt.AllButtons
        onTapped: root.open = false
    }

    SystemClock {
        id: clock

        precision: Config.showSeconds ? SystemClock.Seconds : SystemClock.Minutes
    }

    Rectangle {
        id: card

        anchors.horizontalCenter: parent.horizontalCenter
        y: root.cardY
        width: root.mix(root.idleWidth, root.cardWidth)
        height: root.mix(10 * root.s, root.cardHeight)
        radius: root.mix(18 * root.s, Config.cardRadius * root.s)
        opacity: Math.min(1, root.progress * 4)
        visible: opacity > 0
        border.width: 1
        border.color: Config.cardBorder
        gradient: Gradient {
            GradientStop { position: 0; color: Qt.alpha(Config.cardTop, Config.cardOpacity) }
            GradientStop { position: 1; color: Qt.alpha(Config.cardBottom, Config.cardOpacity) }
        }

        layer.enabled: true
        layer.effect: MultiEffect {
            shadowEnabled: true
            shadowColor: Config.shadow
            shadowBlur: 0.7
            shadowVerticalOffset: 3 * root.s
            blurMax: 36 * root.s
        }

        Column {
            id: label

            anchors.centerIn: parent
            spacing: 2 * root.s
            opacity: root.progress * root.progress

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: Qt.formatTime(clock.date, (Config.time12h ? "h:mm" : "HH:mm")
                    + (Config.showSeconds ? ":ss" : "")
                    + (Config.time12h ? " AP" : ""))
                color: Config.text
                font.family: Config.font
                font.pixelSize: Config.timeSize * root.s
                font.weight: Font.DemiBold
                font.features: { "tnum": 1 }
            }

            Text {
                anchors.horizontalCenter: parent.horizontalCenter
                text: Qt.locale("en_US").toString(clock.date, "d MMM, ddd")
                color: Config.textDim
                font.family: Config.font
                font.pixelSize: Config.dateSize * root.s
                font.weight: Font.Medium
                font.capitalization: Font.AllUppercase
                font.letterSpacing: 1.6 * root.s
            }
        }
    }

    Pips {
        id: pips

        anchors.horizontalCenter: parent.horizontalCenter
        s: root.s
        hours: clock.hours
        minutes: clock.minutes
        opacity: 1 - root.progress
        visible: opacity > 0
    }
}
