import QtQuick
import "../../.."

Rectangle {
    implicitHeight: Globals.height
    implicitWidth: clock.implicitWidth + 20

    color: mouse.hovered ? Globals.hoverBg : Globals.none

    Text {
        id: clock
        anchors.centerIn: parent
        color: mouse.hovered ? Globals.altfontColor : Globals.fontColor
        font.pixelSize: Globals.fontSize
        font.family: Globals.fontFam
        font.letterSpacing: 0

        Component.onCompleted: {
            clock.text = Qt.formatDateTime(new Date(), "hh:mmAP")
        }
    }

    Timer {
        interval: 1000
        running: true
        repeat: true

        onTriggered: {
            clock.text = Qt.formatDateTime(new Date(), "hh:mmAP")
        }
    }

    HoverHandler {
        id: mouse
        cursorShape: Qt.PointingHandCursor
    }
}
