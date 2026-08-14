import QtQuick
import Quickshell.Services.Pipewire
import "../../.."

Rectangle {
    id: outputs
    implicitWidth: content.implicitWidth + 10
    implicitHeight: content.implicitHeight + 10
    radius: height / 3
    color: mouse.hovered ? Globals.hoverBg : Globals.btnColor

    property var device: Pipewire.defaultAudioSink
    property var ready: device && device.ready

    Row {
        id: content
        anchors.centerIn: parent
        spacing: 5

        Text {
            id: outputIcon
            width: 20
            horizontalAlignment: Text.AlignHCenter
            color: mouse.hovered ? Globals.altfontColor : Globals.fontColor
            font.pixelSize: Globals.icon
            font.family: Globals.fontFam
            text: outputs.device?.audio?.muted ? '󰓄' : '󰓃'

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: outputs.device.audio.muted = !outputs.device?.audio?.muted
            }
        }

        Text {
            id: text
            width: mouse.hovered ? Math.min(text.implicitWidth, 50) : 0
            height: outputIcon.implicitHeight
            color: mouse.hovered ? Globals.altfontColor : Globals.fontColor
            verticalAlignment: Text.AlignVCenter
            font.pixelSize: Globals.mfontSize
            font.family: Globals.fontFam
            font.bold: true
            clip: true

            text: outputs.device ? outputs.device?.description || outputs.device?.name : ''

            MouseArea {
                anchors.fill: parent
                cursorShape: Qt.PointingHandCursor
                onClicked: {
                    Globals.btManager = false
                    Globals.netManager = false
                    Globals.sourceManager = false
                    Globals.outputManager = !Globals.outputManager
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
                onClicked: outputs.showText = !outputs.showText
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
        objects: [ outputs.device ]
    }
}
