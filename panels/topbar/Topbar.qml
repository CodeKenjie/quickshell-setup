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
        bottom: true
    }
    exclusiveZone: 0
    color: Globals.none
    property bool isActive: false
    property bool isHovered: mouse.hovered ? true : leftHover.hovered ? true : midHover.hovered ? true : rightHover.hovered ? true : Globals.openMenu ? true : false
    implicitHeight: Globals.height + Globals.topMargin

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

    mask: Region { 
        regions: [
            Region { item: hoverArea },
            Region { item: left },
            Region { item: mid },
            Region { item: right },
        ]
    }

    function hidden(){
        return mouse.hovered ? false 
               : leftHover.hovered ? false 
               : midHover.hovered ? false 
               : rightHover.hovered ? false 
               : Globals.openMenu ? false
               : true
    }

    function wsShow(){
        if (topBar.isActive) {
            return true
        } else if(topBar.isHovered) {
            return true
        } else {
            return false
        }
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

    RectangularShadow {
        anchors.fill: left
        radius: left.radius
        color: Globals.shadowColor
        blur: 25
        spread: 0.2
        opacity: 0.3
        offset: Qt.vector2d(0, 0)
    }

    Rectangle { 
        id: left
        anchors.left: parent.left
        anchors.top: parent.top
        anchors.leftMargin: Globals.sideMargin
        anchors.topMargin: hidden() ? -100 : Globals.topMargin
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
    }

    RectangularShadow {
        anchors.fill: mid
        radius: mid.radius
        color: Globals.shadowColor
        blur: 25
        spread: 0.2
        opacity: 0.3
        offset: Qt.vector2d(0, 0)
    }

    Rectangle { 
        id: mid
        anchors.top: parent.top
        anchors.topMargin: !wsShow() ? -100 : Globals.topMargin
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
    }

    RectangularShadow {
        anchors.fill: right
        radius: right.radius
        color: Globals.shadowColor
        blur: 25
        spread: 0.2
        opacity: 0.3
        offset: Qt.vector2d(0, 0)
    }

    Rectangle { 
        id: right
        anchors.top: parent.top
        anchors.right: parent.right
        anchors.rightMargin: Globals.sideMargin
        anchors.topMargin: hidden() ? -100 : Globals.topMargin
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
    }

}
