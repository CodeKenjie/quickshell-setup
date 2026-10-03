import QtQuick
import Quickshell.Bluetooth
import '../../..'

Rectangle {
    id: bluetooth
    implicitHeight: contents.implicitHeight + 10
    implicitWidth: contents.implicitWidth + 10
    color: mouse.hovered ? Globals.hoverBg : Globals.btnColor
    radius: height / 3

    property var adapter: Bluetooth.defaultAdapter
    property var device: Bluetooth.defaultAdapter?.devices?.values.find(d => d.connected )

    Row {
        id: contents
        anchors.centerIn: parent
        spacing: 5

        Text {
            id: icon
            color: mouse.hovered ? Globals.altfontColor : Globals.fontColor
            font.pixelSize: Globals.icon
            font.family: Globals.fontFam
            width: 20
            horizontalAlignment: Text.AlignHCenter
            text: bluetooth.adapter?.enabled ? '󰂯' : '󰂲'

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor

                onClicked: {
                    bluetooth.adapter.enabled = !bluetooth.adapter?.enabled
                }
            }
        }

        Text {
            id: text
            color: mouse.hovered ? Globals.altfontColor : Globals.fontColor
            font.pixelSize: Globals.mfontSize
            font.family: Globals.fontFam
            font.bold: true
            width: mouse.hovered ? Math.min(text.implicitWidth, 50) : 0
            height: icon.implicitHeight
            verticalAlignment: Text.AlignVCenter
            clip: true

            text: {
                if(bluetooth.adapter?.enabled){
                    return bluetooth.device !== undefined ? bluetooth.device?.name : 'No device is connected'
                } else {
                    return 'Disabled'
                }
            }

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: {
                    if(!bluetooth.adapter.enabled){
                        Globals.btManager = false
                    } else {
                        Globals.netManager = false
                        Globals.outputManager = false
                        Globals.sourceManager = false
                        Globals.btManager = !Globals.btManager
                    }
                }
            }

            Behavior on width {
                NumberAnimation { duration: 200 }
            }
        }

        Text {
            id: arrow
            color: mouse.hovered ? Globals.altfontColor : Globals.fontColor
            font.pixelSize: Globals.icon
            font.family: Globals.fontFam
            font.bold: true
            width: 20
            horizontalAlignment: Text.AlignHCenter
            rotation: mouse.hovered ? 180 : 0

            text: ''

            MouseArea {
                anchors.fill: parent
                anchors.centerIn: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: {
                    bluetooth.showText = !bluetooth.showText
                } 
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
