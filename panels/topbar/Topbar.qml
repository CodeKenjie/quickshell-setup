import Quickshell
import Quickshell.Hyprland
import QtQuick
import QtQuick.Effects
import "modules"
import "../.."


PanelWindow {
    id: topBar
    anchors{
        top: true
        right: true
        left: true
    }
    exclusiveZone: pinned ? Globals.height + (Globals.topMargin * 2) : 0
    color: Globals.none
    property bool shown: false
    property bool isActive: false
    property bool pinned: Globals.pinTopBar
    readonly property bool isHovered: mouse.hovered ? true : leftHover.hovered ? true : midHover.hovered ? true : rightHover.hovered ? true : Globals.openMenu ? true : false

    onIsHoveredChanged: if (isHovered) shown = true
    onPinnedChanged: if (pinned) shown = true

    Timer {
        id: hideTimer
        running: topBar.shown && !topBar.isHovered && !topBar.pinned
        interval: Globals.topBarHideInterval
        onTriggered: topBar.shown = false
    }

    GlobalShortcut {
        name: "wsShow"
        onPressed: {
            if(topBar.isHovered) {
                topBar.isActive = false
            } else {
                topBar.isActive = true
            }
        }
    }

    GlobalShortcut {
        name: "pinTopBar"
        onPressed: Globals.pinTopBar = !Globals.pinTopBar
    }

    mask: Region { 
        regions: [
            Region { item: hoverArea },
            Region { item: left },
            Region { item: mid },
            Region { item: right },
        ]
    }

    Rectangle {
        id: hoverArea
        anchors { 
            top: parent.top
            left: parent.left
            right: parent.right
        }
        height: Globals.topMargin
        color: Globals.none

        HoverHandler {
            id: mouse
        }
    } 


    Rectangle { 
        id: left
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.leftMargin: Globals.sideMargin
        anchors.topMargin: topBar.shown ? Globals.topMargin : -100
        implicitHeight: leftIsland.height
        implicitWidth: leftIsland.implicitWidth + 30
        color: Globals.bgColor

        radius: Globals.radius

        Row { 
            id: leftIsland
            spacing: 10
            anchors.centerIn: parent

            Logo { }

            Maintenance { }
        }

        HoverHandler {
            id: leftHover
        }

        Behavior on anchors.topMargin {
            NumberAnimation { duration: 200 }
        }

        RectangularShadow {
            anchors.fill: parent
            radius: left.radius
            color: Globals.shadowColor
            blur: 20
            spread: 0
            opacity: 0.1
            offset: Qt.vector2d(0, 0)
            z: -1
        }
    }


    Rectangle { 
        id: mid
        anchors.top: parent.top
        anchors.topMargin: (topBar.shown || topBar.isActive) ? Globals.topMargin : -100
        anchors.horizontalCenter: parent.horizontalCenter
        color: Globals.bgColor
        implicitHeight: Globals.height
        implicitWidth: midIsland.implicitWidth + 30
        radius: Globals.radius

        Row {
            id: midIsland
            spacing: 5
            anchors.centerIn: parent

            Workspaces { }
        }

        HoverHandler {
            id: midHover
        }

        Timer {
            id: wsShowTimer
            interval: 5000
            running: topBar.isActive ? true : false
            repeat: false
            onTriggered: {
                if(wsShowTimer.running == true) {
                    topBar.isActive = false
                }

                topBar.isActive = false
            }
        }

        Behavior on anchors.topMargin {
            NumberAnimation { duration: 200 }
        }

        RectangularShadow {
            anchors.fill: parent
            radius: mid.radius
            color: Globals.shadowColor
            blur: 20
            spread: 0
            opacity: 0.1
            offset: Qt.vector2d(0, 0)
            z: -1
        }
    }

    Rectangle { 
        id: right
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.rightMargin: Globals.sideMargin
        anchors.topMargin: topBar.shown ? Globals.topMargin : -100
        implicitHeight: rightIsland.height
        implicitWidth: rightIsland.implicitWidth + 30
        radius: Globals.radius
        color: Globals.bgColor

        Row {
            id: rightIsland
            spacing: 0
            anchors.centerIn: parent

            Clock { }

            Calendar { }

            MenuButton { }
        }

        HoverHandler {
            id: rightHover
        }

        Behavior on anchors.topMargin {
            NumberAnimation { duration: 200 }
        }

        RectangularShadow {
            anchors.fill: parent
            radius: right.radius
            color: Globals.shadowColor
            blur: 20
            spread: 0
            opacity: 0.1
            offset: Qt.vector2d(0, 0)
            z: -1
        }
    }
}
