import QtQuick
import '../../..'

Rectangle {
    implicitHeight: Globals.height
    implicitWidth: icon.implicitWidth + 20
    color: mouse.hovered ? Globals.hoverBg : Globals.none

    Text {
        id: icon
        anchors.centerIn: parent
        color: mouse.hovered ? Globals.altfontColor : Globals.fontColor
        font.family: Globals.fontFam
        font.pixelSize: Globals.icon
        rotation: Globals.openMenu ? 180 : 0
        text: '󰍝'

        Behavior on rotation {
            NumberAnimation { duration: 300 }
        }
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked:{
            Globals.openMenu = !Globals.openMenu
            Globals.btManager = false
        }
    }

    HoverHandler {
        id: mouse
    }

}

