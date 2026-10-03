import QtQuick
import Quickshell.Networking
import "../../.."

Rectangle{
    id: network
    implicitHeight: content.implicitHeight + 10
    implicitWidth: content.implicitWidth + 10
    color: mouse.hovered ? Globals.hoverBg : Globals.btnColor
    radius: height / 3

    property var device: Networking.devices?.values.find(d => d.connected)
    property string deviceType: device?.type === 1 ? 'Wifi' : device?.type === 2 ? 'Wired' : 'None'
    property var hasInternet: Networking.connectivity === NetworkConnectivity.Full

    Component.onCompleted: {
        if(!Networking.connectivityCheckEnabled) {
            Networking.connectivityCheckEnabled = true
        }

        Networking.checkConnectivity();
    }

    Row {
        id: content
        anchors.centerIn: parent
        spacing: 5

        Text {
            id: ethernetIcon
            width: 20
            horizontalAlignment: Text.AlignHCenter
            color: mouse.hovered ? Globals.altfontColor : Globals.fontColor
            font.pixelSize: Globals.icon
            font.family: Globals.fontFam
            font.bold: true
            visible: network.deviceType === 'Wired' ? true : false
            text: network.hasInternet ? String.fromCodePoint(0xF0200) : String.fromCodePoint(0xF0C9B)
        }

        Text {
            id: wifiIcon
            width: 20
            horizontalAlignment: Text.AlignHCenter
            color: mouse.hovered ? Globals.altfontColor : Globals.fontColor
            font.pixelSize: Globals.icon
            font.family: Globals.fontFam
            font.bold: true
            visible: !ethernetIcon.visible
            text: {
                if (!Networking.wifiEnabled){
                    return String.fromCodePoint(0xF0928)
                } else if (!network.hasInternet) {
                    return String.fromCodePoint(0xF0920)
                } else {
                    return String.fromCodePoint(0xF092D)
                }
            }

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: Networking.wifiEnabled = !Networking.wifiEnabled
            }
        }

        Text {
            id: text
            width: mouse.hovered ? Math.min(text.implicitWidth, 50) : 0
            height: wifiIcon.implicitHeight
            color: mouse.hovered ? Globals.altfontColor : Globals.fontColor
            verticalAlignment: Text.AlignVCenter
            font.pixelSize: Globals.mfontSize
            font.family: Globals.fontFam
            font.bold: true
            clip: true

            text: network.device ? network.device?.name : ''

            MouseArea {
                anchors.fill: parent
            }

            Behavior on width {
                NumberAnimation { duration: 200 }
            }
        }

        Text {
            id: arrow
            width: 20
            horizontalAlignment: Text.AlignHCenter
            color: mouse.hovered ? Globals.altfontColor : Globals.fontColor
            font.pixelSize: Globals.icon
            font.family: Globals.icon
            font.bold: true
            rotation: mouse.hovered ? 180 : 0
            text: ''

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: network.showText = !network.showText
            }

            Behavior on rotation {
                NumberAnimation { duration: 200 }
            }
        }
    }

    HoverHandler {
        id: mouse
    }
}
