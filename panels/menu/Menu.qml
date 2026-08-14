import QtQuick
import QtQuick.Effects
import Quickshell
import Quickshell.Widgets
import "modules"
import '../..'

PanelWindow {
    id: systemInfo
    anchors {
        top: true
        right: true
        bottom: true
    }
    implicitWidth: Globals.sideWidth + Globals.sideWidth
    exclusiveZone: 0
    color: Globals.none

    mask: Region { 
        regions: [
            Region { item: menu },
            Region { item: mixer },
            Region { item: notificationPopup },
            Region { item: notificationPanel },
        ]
    }

    function isOpened(){
        if (mouse.hovered) {
            return false
        } else if (Globals.openMenu) {
            return true
        }
    }

    RectangularShadow {
        anchors.fill: menu
        radius: menu.radius
        color: Globals.shadowColor
        blur: 25
        spread: 0.2
        opacity: 0.3
        offset: Qt.vector2d(0, 0)
    }

    ClippingRectangle {
        id: menu
        anchors.right: parent.right
        anchors.top: parent.top
        anchors.topMargin: Globals.height + (Globals.topMargin * 2)
        anchors.rightMargin: Globals.sideMargin + 15
        implicitHeight: Globals.openMenu ? menuContents.implicitHeight + 20 : 0
        implicitWidth: Globals.openMenu ? menuContents.implicitWidth + 20 : 0
        color: Globals.bgColor
        radius: 15
        topRightRadius: 5
        clip: true
        z: 20

        Column{
            id: menuContents
            anchors.top : parent.top
            anchors.topMargin: 10
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 5

            Row {
                spacing: 10

                Sliders {}

                PowerActions { }
            }

            Row {
                spacing: 10

                Network { }
                
                Bluetooth { }

                Outputs { }

                Source { }
            }

            OutputManager { }

            SourceManager { }

            BluetoothManager { }

        }

        Behavior on implicitWidth {
            NumberAnimation { duration: 200 }
        }

        Behavior on implicitHeight {
            NumberAnimation { duration: 200 }
        }

        HoverHandler {
            id: mouse
        }
    }

    Column {
        spacing: 10
        anchors.bottom: parent.bottom
        anchors.right: parent.right
        anchors.bottomMargin: Globals.topMargin
        anchors.rightMargin: Globals.sideMargin

        NotificationPopup { 
            id: notificationPopup
            anchors.right: parent.right
            anchors.bottom: mixer.top
            z: 20
        }

        RectangularShadow {
            anchors.fill: notificationPanel
            radius: notificationPanel.radius
            color: Globals.shadowColor
            blur: 25
            spread: 0.2
            opacity: 0.3
            offset: Qt.vector2d(0, 0)
        }

        NotificationPanel { 
            id: notificationPanel
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            z: 20
        }

        RectangularShadow {
            anchors.fill: mixer
            radius: mixer.radius
            color: Globals.shadowColor
            blur: 25
            spread: 0.2
            opacity: 0.3
            offset: Qt.vector2d(0, 0)
        }

        Mixer { 
            id: mixer 
            anchors.right: parent.right
            anchors.bottom: parent.bottom
            z: 20
        }
    }

    Timer {
        interval: 3000
        running: isOpened() ? true : false
        repeat: true

        onTriggered: {
            Globals.openMenu = false
            Globals.btManager = false
            Globals.outputManager = false
            Globals.sourceManager = false
        }
    }

}
