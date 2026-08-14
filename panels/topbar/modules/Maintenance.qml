import QtQuick
import Quickshell
import Quickshell.Io
import Quickshell.Hyprland
import "../../.."

Rectangle {
    implicitHeight: Globals.height
    implicitWidth: icon.implicitWidth + 20
    color: mouse.hovered ? Globals.hoverBg : Globals.none

    property var updates: []
    property bool loading: runCheck.running

    GlobalShortcut {
        name: "fullSysMaintenance"
        onPressed: {
            runUpdate.running = true
        }
    }

    Process {
        id: runCheck
        command: [ 'checkupdates' ]

        stdout: StdioCollector {
            onStreamFinished: function () {
                let text = this.text ?? ''
                let lines = text.trim().split("\n")

                let newUpdates = []

                for (let line of lines) {
                    if (!line.trim()) continue

                    let match = line.match(/^(\S+)\s+(\S+)\s+->\s+(\S+)$/)
                    if(!match) continue

                    newUpdates.push({ name: match[1], currentVersion: match[2], newVersion: match[3] })
                }

                updates = newUpdates
            }
        }
    }

    Component.onCompleted: runCheck.running = true

    Process {
        id: runUpdate
        command: [ Globals.terminal, '-e', '/home/kenjie/scripts/maintenance-update.sh' ]
        onExited: runCleanups.running = true
    }

    Process {
        id: runCleanups
        command: [ Globals.terminal, '-e', '/home/kenjie/scripts/cleanup-maintenance.sh']
    }

    Timer {
        interval: 10000
        running: true
        repeat: true
        onTriggered: {
            runCheck.running = false

            Qt.callLater(() => {
                runCheck.running = true
            })
        }
    }

    Text {
        id: icon
        anchors.centerIn: parent
        color: mouse.hovered ? Globals.altfontColor : Globals.fontColor
        font.pixelSize: Globals.mIcon
        font.family: Globals.fontFam
        text: loading ? " ..." : " " + updates.length
    }

    MouseArea {
        anchors.fill: parent
        cursorShape: Qt.PointingHandCursor
        onClicked:{
            runUpdate.running = true
        } 
    }

    HoverHandler {
        id: mouse
    }
}
