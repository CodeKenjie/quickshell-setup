import QtQuick
import Quickshell.Io
import '../../..'

Rectangle{
    implicitHeight: Globals.height
    implicitWidth: logo.implicitWidth + 10
    color: Globals.none
    radius: height / 2

    Text {
        anchors.centerIn: parent
        id: logo
        color: mouse.hovered ? Globals.fontColor : "lightBlue"
        font.pixelSize: Globals.icon
        text: ''
    }

    HoverHandler {
        id: mouse
    }
}
