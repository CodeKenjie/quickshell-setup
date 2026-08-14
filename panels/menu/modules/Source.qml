import QtQuick
import Quickshell.Services.Pipewire
import "../../.."

Rectangle {
    id: source
    implicitWidth: content.implicitWidth + 10
    implicitHeight: content.implicitHeight + 10
    radius: height / 3
    color: mouse.hovered ? Globals.hoverBg : Globals.btnColor

    property var device: Pipewire.defaultAudioSource
    property var ready: device && device.ready

    Row {
        id: content
        anchors.centerIn: parent
        spacing: 5

        Text {
            id: sourceIcon
            width: 20
            horizontalAlignment: Text.AlignHCenter
            color: mouse.hovered ? Globals.altfontColor : Globals.fontColor
            font.pixelSize: Globals.icon
            font.family: Globals.fontFam
            text: source.device?.audio?.muted ? '' : ''

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: source.device.audio.muted = !source.device?.audio?.muted
            }
        }

        Text {
            id: text
            width: mouse.hovered ? Math.min(text.implicitWidth, 50) : 0
            height: sourceIcon.implicitHeight
            color: mouse.hovered ? Globals.altfontColor : Globals.fontColor
            verticalAlignment: Text.AlignVCenter
            font.pixelSize: Globals.mfontSize
            font.family: Globals.fontFam
            font.bold: true
            clip: true

            text: source.device ? source.device?.description || source.device?.name : ''

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: {
                    Globals.btManager = false
                    Globals.netManager = false
                    Globals.outputManager = false
                    Globals.sourceManager = !Globals.sourceManager
                } 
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
                onClicked: source.showText = !source.showText
            }

            Behavior on rotation {
                NumberAnimation { duration: 200 }
            }
        }
    }

    HoverHandler {
        id: mouse
    }

    PwObjectTracker {
        objects: [ source.device ]
    }
}
