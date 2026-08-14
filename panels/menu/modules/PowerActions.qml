import QtQuick
import Quickshell
import Quickshell.Io
import "../../.."

Rectangle{
    implicitHeight: sysMenu.implicitHeight
    implicitWidth: Math.max( powerMenu.implicitWidth, sessionMenu.implicitWidth)
    color: Globals.none

    Process {
        id: doShutdown
        command: [ 'systemctl', 'poweroff' ]
        running: false
    }

    Process {
        id: doRestart
        command: [ 'systemctl', 'reboot' ]
        running: false
    }

    Process {
        id: doSleep
        command: [ 'sh', '-c', 'systemctl suspend && hyprlock' ]
        running: false
    }

    Process {
        id: doLock
        command: [ 'hyprlock' ]
        running: false
    }

    Process {
        id: doLogout
        command: [ 'sh', '-c', "hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'" ]
        running: false
    }

    Process {
        id: doHibernate
        command: [ 'sh', '-c', 'systemctl hibernate && hyprlock' ]
        running: false
    }

    Column {
        id: sysMenu
        spacing: 5
        anchors.centerIn: parent

        Row {
            id: powerMenu
            spacing: 10

            Rectangle {
                id: action_a
                implicitHeight: shutdown.implicitHeight
                implicitWidth: shutdown.implicitHeight
                radius: height / 4
                color: hover_a.hovered ? Globals.hoverBg : Globals.btnColor

                Text{
                    id: shutdown
                    anchors.centerIn: parent
                    color: hover_a.hovered ? Globals.altfontColor : Globals.fontColor
                    font.pixelSize: Globals.icon
                    text: ""
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: doShutdown.running = true
                }

                HoverHandler {
                    id: hover_a
                }
            }

            Rectangle {
                id: action_b
                implicitHeight: restart.implicitHeight
                implicitWidth: restart.implicitHeight
                radius: height / 4
                color: hover_b.hovered ? Globals.hoverBg : Globals.btnColor

                Text{
                    id: restart
                    anchors.centerIn: parent
                    color: hover_b.hovered ? Globals.altfontColor : Globals.fontColor
                    font.pixelSize: Globals.icon
                    text: ""
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: doRestart.running = true
                }

                HoverHandler {
                    id: hover_b
                }
            }

            Rectangle {
                id: action_c
                implicitHeight: hibernate.implicitHeight
                implicitWidth: hibernate.implicitHeight
                radius: height / 4
                color: hover_c.hovered ? Globals.hoverBg : Globals.btnColor

                Text{
                    id: hibernate
                    anchors.centerIn: parent
                    color: hover_c.hovered ? Globals.altfontColor : Globals.fontColor
                    font.pixelSize: Globals.icon
                    text: "󰤄"
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: doHibernate.running = true
                }


                HoverHandler {
                    id: hover_c
                }
            }

        }

        Row {
            id: sessionMenu
            spacing: 10

            Rectangle {
                id: action_x
                implicitHeight: logout.implicitHeight
                implicitWidth: logout.implicitHeight
                radius: height / 4
                color: hover_x.hovered ? Globals.hoverBg : Globals.btnColor

                Text{
                    id: logout
                    anchors.centerIn: parent
                    color: hover_x.hovered ? Globals.altfontColor : Globals.fontColor
                    font.pixelSize: Globals.icon
                    text: "󰗽"
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: doLogout.running = true
                }


                HoverHandler {
                    id: hover_x
                }
            }

            Rectangle {
                id: action_y
                implicitHeight: lock.implicitHeight
                implicitWidth: lock.implicitHeight
                radius: height / 4
                color: hover_y.hovered ? Globals.hoverBg : Globals.btnColor

                Text{
                    id: lock
                    anchors.centerIn: parent
                    color: hover_y.hovered ? Globals.altfontColor : Globals.fontColor
                    font.pixelSize: Globals.icon
                    text: ""
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: doLock.running = true
                }


                HoverHandler {
                    id: hover_y
                }
            }

            Rectangle {
                id: action_z
                implicitHeight: suspend.implicitHeight
                implicitWidth: suspend.implicitHeight
                radius: height / 4
                color: hover_z.hovered ? Globals.hoverBg : Globals.btnColor

                Text{
                    id: suspend
                    anchors.centerIn: parent
                    color: hover_z.hovered ? Globals.altfontColor : Globals.fontColor
                    font.pixelSize: Globals.icon
                    text: "󰒲"
                }

                MouseArea {
                    anchors.fill: parent
                    cursorShape: Qt.PointingHandCursor
                    onClicked: doSleep.running = true
                }


                HoverHandler {
                    id: hover_z
                }
            }
    
        }
    }

}
