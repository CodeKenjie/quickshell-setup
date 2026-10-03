import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Hyprland
import Quickshell.Widgets
import "modules"
import '../..'

PanelWindow {
    id: window
    anchors {
        top: true
        bottom: true
        right: true
    }

    GlobalShortcut {
        name: 'sysInfo'
        onPressed: {
            Globals.openNotifPanel = false
            Globals.openMxr = false
            Globals.sidePanel = !Globals.sidePanel
        }
    }

    exclusiveZone: 0
    implicitWidth: Globals.sideWidth + 50
    color: Globals.none

    mask: Region {
        regions: [
            Region { item: main }
        ]
    }

    RectangularShadow {
        anchors.fill: main
        radius: main.radius
        color: Globals.shadowColor
        blur: 2 
        spread: 0.2
        opacity: 0.5
        offset: Qt.vector2d(0, 3)
    }

    ClippingRectangle {
        id: main
        anchors.right: parent.right
        anchors.verticalCenter: parent.verticalCenter
        implicitHeight: contents.implicitHeight
        implicitWidth: Globals.sidePanel ?  Globals.sideWidth : 0
        color: Globals.bgColor
        radius: Globals.radius
        topRightRadius: 0
        bottomRightRadius: 0
        border.width: 2
        border.color: Globals.borderColor
        z: 5

        Column {
            id: contents
            anchors.centerIn: parent
            spacing: 10

            Item { height: 5; width: parent.width }

            Cpu { }

            Row {

                Ram { }

                Swap { }

            }

            Tray { parentWindow: window }

            Disks { }

            UpdateList { }
        }

        Behavior on implicitWidth {
            NumberAnimation { duration: 200 }
        }

        HoverHandler {
            id: mouse
        }

        Timer {
            interval: 10 * 1000
            running: mouse.hovered ? false : Globals.sidePanel
            onTriggered: Globals.sidePanel = false
        }
    }
}
