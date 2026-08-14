import QtQuick
import '../../..'

Rectangle {
    id: calendar
    property date now: new Date()
    property string month: Qt.formatDateTime(now, 'MMM') 
    property string day: Qt.formatDateTime(now, 'dd') 
    property string year: Qt.formatDateTime(now, 'yyyy') 
    property string weekday: Qt.formatDateTime(now, 'ddd') 

    implicitHeight: Globals.height
    implicitWidth: date.implicitWidth + 20

    color: mouse.hovered ? Globals.hoverBg : Globals.none

    Timer {
        interval: 1000
        running: true
        repeat: true
        onTriggered: calendar.now = new Date()
    }

    Column {
        id: date
        spacing: -4
        anchors.centerIn: parent

        Text {
            id: md
            anchors.horizontalCenter: parent.horizontalCenter
            font.pixelSize: Globals.sfontSize
            font.family: Globals.fontFam
            font.letterSpacing: 0
            lineHeight: 0.7
            color: mouse.hovered ? Globals.altfontColor : Globals.fontColor
            text: calendar.month + ' ' + calendar.day
        }

        Text {
            id: yw
            anchors.horizontalCenter: parent.horizontalCenter
            font.pixelSize: Globals.sfontSize
            font.family: Globals.fontFam
            font.letterSpacing: 0
            lineHeight: 0.7
            color: mouse.hovered ? Globals.altfontColor : Globals.fontColor
            text: calendar.year + ' ' + calendar.weekday
        }
    }

    HoverHandler {
        id: mouse
        cursorShape: Qt.PointingHandCursor
    }
}
