import QtQuick
import Quickshell
import Quickshell.Wayland

// One transparent strip along the top of a screen, above everything, reserving
// no space. Each module's bounds are its hover/click area, so the input mask
// just lists the modules and can't drift away from what you see.
PanelWindow {
    id: bar

    required property var modelData
    readonly property real s: modelData ? modelData.height / 1080 : 1

    screen: modelData
    anchors {
        top: true
        left: true
        right: true
    }
    // Room for the open clock card and its shadow. It's fixed, so the surface
    // never resizes mid-animation; the mask keeps the empty part click-through.
    implicitHeight: Math.ceil((Config.cardTopMargin + Config.cardHeight + 32) * s)
    color: "transparent"
    exclusionMode: ExclusionMode.Ignore
    WlrLayershell.layer: WlrLayer.Overlay

    mask: Region {
        Region { item: workspaces }
        Region { item: clock }
        Region { item: battery }
    }

    Workspaces {
        id: workspaces

        anchors.top: parent.top
        anchors.left: parent.left
        s: bar.s
        screenName: bar.modelData?.name ?? ""
    }

    Clock {
        id: clock

        anchors.top: parent.top
        anchors.horizontalCenter: parent.horizontalCenter
        s: bar.s
    }

    Battery {
        id: battery

        anchors.top: parent.top
        anchors.right: parent.right
        s: bar.s
    }
}
